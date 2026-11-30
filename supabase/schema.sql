-- =====================================================================
-- Vivendo o Novo — back-end (Supabase)
-- Tabelas, regras de segurança (RLS) e pastas de arquivos.
-- Pode ser executado mais de uma vez sem quebrar nada.
-- =====================================================================

-- ---------- 1. MEMBROS (lista de acesso) ----------
create table if not exists public.membros (
  email  text primary key,
  nome   text,
  papel  text not null default 'integrante' check (papel in ('admin', 'integrante'))
);

-- A lista real de e-mails da equipe NÃO fica no GitHub (repositório público).
-- Ela é cadastrada direto no Supabase. Para adicionar alguém:
--   insert into public.membros (email, nome, papel) values ('pessoa@gmail.com', 'Nome', 'integrante');
-- Para tornar alguém administrador(a): papel = 'admin'.

-- Funções de apoio: quem está logado é membro? é admin?
create or replace function public.eh_membro()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.membros where email = lower(auth.jwt() ->> 'email'));
$$;

create or replace function public.eh_admin()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.membros where email = lower(auth.jwt() ->> 'email') and papel = 'admin');
$$;

-- ---------- 2. AVISOS (timeline) ----------
create table if not exists public.avisos (
  id          uuid primary key default gen_random_uuid(),
  titulo      text not null,
  conteudo    text,
  fixado      boolean not null default false,
  autor_email text default lower(auth.jwt() ->> 'email'),
  criado_em   timestamptz not null default now()
);

-- ---------- 3. MÚSICAS ----------
create table if not exists public.musicas (
  id            uuid primary key default gen_random_uuid(),
  nome          text not null,
  cantor        text,   -- integrante que vai cantar (voz principal)
  tom           text,
  youtube_url   text,
  audio_path    text,   -- caminho do arquivo na pasta "audios"
  pdf_path      text,   -- caminho do arquivo na pasta "pdfs"
  observacoes   text,
  criado_em     timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);

-- ---------- 4. SEGURANÇA (RLS) ----------
alter table public.membros enable row level security;
alter table public.avisos  enable row level security;
alter table public.musicas enable row level security;

drop policy if exists "membros: ver"    on public.membros;
drop policy if exists "membros: admin"  on public.membros;
create policy "membros: ver"   on public.membros for select to authenticated using (public.eh_membro());
create policy "membros: admin" on public.membros for all    to authenticated using (public.eh_admin()) with check (public.eh_admin());

drop policy if exists "avisos: ver"    on public.avisos;
drop policy if exists "avisos: admin"  on public.avisos;
create policy "avisos: ver"   on public.avisos for select to authenticated using (public.eh_membro());
create policy "avisos: admin" on public.avisos for all    to authenticated using (public.eh_admin()) with check (public.eh_admin());

drop policy if exists "musicas: ver"   on public.musicas;
drop policy if exists "musicas: admin" on public.musicas;
create policy "musicas: ver"   on public.musicas for select to authenticated using (public.eh_membro());
create policy "musicas: admin" on public.musicas for all    to authenticated using (public.eh_admin()) with check (public.eh_admin());

-- ---------- 5. PASTAS DE ARQUIVOS (Storage) ----------
-- Privadas: só abre quem está logado e é membro. Limite do plano grátis: 50 MB por arquivo.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types) values
  ('audios', 'audios', false, 52428800, array['audio/*']),
  ('pdfs',   'pdfs',   false, 20971520, array['application/pdf'])
on conflict (id) do update set
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "arquivos: ver"     on storage.objects;
drop policy if exists "arquivos: enviar"  on storage.objects;
drop policy if exists "arquivos: alterar" on storage.objects;
drop policy if exists "arquivos: apagar"  on storage.objects;
create policy "arquivos: ver"     on storage.objects for select to authenticated
  using (bucket_id in ('audios','pdfs') and public.eh_membro());
create policy "arquivos: enviar"  on storage.objects for insert to authenticated
  with check (bucket_id in ('audios','pdfs') and public.eh_admin());
create policy "arquivos: alterar" on storage.objects for update to authenticated
  using (bucket_id in ('audios','pdfs') and public.eh_admin());
create policy "arquivos: apagar"  on storage.objects for delete to authenticated
  using (bucket_id in ('audios','pdfs') and public.eh_admin());

-- ---------- 6. TEMPO REAL ----------
-- Avisa os celulares quando avisos ou músicas mudam (as regras de segurança continuam valendo).
alter publication supabase_realtime add table public.avisos, public.musicas;

-- ---------- 7. COMUNIDADE ----------
-- Registro de acesso. Os horários ficam numa tabela à parte que SÓ administradores leem.
alter table public.membros add column if not exists foto_url text;

create table if not exists public.acessos (
  email           text primary key references public.membros(email) on delete cascade,
  primeiro_acesso timestamptz,
  ultimo_acesso   timestamptz
);
alter table public.acessos enable row level security;
drop policy if exists "acessos: admin ve" on public.acessos;
create policy "acessos: admin ve" on public.acessos for select to authenticated using (public.eh_admin());

create or replace function public.registrar_acesso(foto text default null)
returns void language plpgsql security definer set search_path = public as $$
declare e text := lower(auth.jwt() ->> 'email');
begin
  if not exists (select 1 from public.membros where email = e) then return; end if;
  update public.membros set foto_url = coalesce(foto, foto_url) where email = e;
  insert into public.acessos (email, primeiro_acesso, ultimo_acesso) values (e, now(), now())
  on conflict (email) do update set ultimo_acesso = now();
end $$;
revoke execute on function public.registrar_acesso(text) from public, anon;
grant  execute on function public.registrar_acesso(text) to authenticated;

-- Sugestões de melhoria
create table if not exists public.sugestoes (
  id          uuid primary key default gen_random_uuid(),
  texto       text not null check (char_length(texto) between 3 and 1000),
  autor_email text not null default lower(auth.jwt() ->> 'email'),
  status      text not null default 'nova' check (status in ('nova', 'analise', 'feita')),
  fixada      boolean not null default false,
  criado_em   timestamptz not null default now()
);
alter table public.sugestoes enable row level security;

drop policy if exists "sugestoes: ver"           on public.sugestoes;
drop policy if exists "sugestoes: enviar"        on public.sugestoes;
drop policy if exists "sugestoes: apagar propria" on public.sugestoes;
drop policy if exists "sugestoes: admin"         on public.sugestoes;
create policy "sugestoes: ver"    on public.sugestoes for select to authenticated using (public.eh_membro());
create policy "sugestoes: enviar" on public.sugestoes for insert to authenticated
  with check (public.eh_membro() and autor_email = lower(auth.jwt() ->> 'email') and status = 'nova' and fixada = false);
create policy "sugestoes: apagar propria" on public.sugestoes for delete to authenticated
  using (autor_email = lower(auth.jwt() ->> 'email'));
create policy "sugestoes: admin"  on public.sugestoes for all to authenticated using (public.eh_admin()) with check (public.eh_admin());

alter publication supabase_realtime add table public.sugestoes, public.membros, public.acessos;
