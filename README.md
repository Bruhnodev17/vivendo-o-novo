<div align="center">

<img src="logo.png" alt="Ministério Vivendo o Novo" width="260">

# Vivendo o Novo

**App do Ministério de Louvor Vivendo o Novo**
Avisos, músicas, letras e áudios da equipe em um só lugar.

🔒 *Uso restrito aos integrantes do ministério. O endereço do app é compartilhado só com a equipe.*

![Supabase](https://img.shields.io/badge/Supabase-banco%20%2B%20login%20%2B%20arquivos-3ECF8E?logo=supabase&logoColor=white)
![Vercel](https://img.shields.io/badge/Vercel-hospedagem-000000?logo=vercel&logoColor=white)
![PWA](https://img.shields.io/badge/PWA-instal%C3%A1vel-5A0FC8?logo=pwa&logoColor=white)
![HTML/JS](https://img.shields.io/badge/HTML%20%2B%20JavaScript-sem%20frameworks-E8A93A)

<br>

<img src="docs/telas/banner.png" alt="Telas do app Vivendo o Novo" width="100%">

</div>

---

## 📖 Sobre

O **Vivendo o Novo** nasceu para resolver o que o WhatsApp não resolve bem para uma equipe de louvor: avisos que se perdem no meio da conversa, áudios que somem e músicas espalhadas em vários lugares.

No app, cada integrante entra com a própria conta Google e encontra tudo organizado: os **avisos** da equipe, o **repertório** com tom, voz principal, áudio para ensaiar e letra em PDF, e a **comunidade**, onde todos podem mandar sugestões de melhoria. Os administradores publicam e editam, e todo mundo vê as mudanças **na hora**.

> "Cantai ao Senhor um cântico novo." — Salmos 96:1

---

## ✨ Funcionalidades

### Para toda a equipe

| | Funcionalidade | Detalhes |
|---|---|---|
| 🔐 | **Entrada com Google** | Só os e-mails cadastrados entram. Quem não está na lista vê uma tela de *acesso restrito*. |
| 📢 | **Avisos** | Linha do tempo com os mais recentes no topo. Avisos importantes ficam **📌 fixados**. |
| 🎵 | **Repertório** | Cada música mostra o **tom**, a **🎤 voz principal** (integrante que vai cantar) e o que ela tem: áudio, letra e YouTube. |
| 🎧 | **Player de ensaio** | Player próprio com **voltar 10s**, **avançar 10s** e barra para arrastar. A música continua tocando mesmo quando a lista se atualiza. |
| 📄 | **Letra** | Abre a letra da música em PDF com um toque. |
| 🔎 | **Busca inteligente** | Procura por nome, voz principal, tom **e observações**, sem ligar para acentos. Dá para combinar palavras (ex.: `jovens animada`). |
| 🏷️ | **Atalhos de categoria** | Animada, Adoração, Santa Ceia, Jovens, Crianças, Senhoras, Varões, Louvor e Adoração: um toque e a lista filtra. |
| 👥 | **Comunidade** | Lista da equipe com quem é administrador(a) e quem é integrante. |
| 💡 | **Sugestões de melhoria** | Qualquer integrante manda ideias por um formulário. Elas ficam num mural com o andamento (🆕 Nova → 🔎 Em análise → ✅ Feita). Cada um pode apagar a própria sugestão. |
| ⚡ | **Tempo real** | Quando alguém publica, edita ou manda uma sugestão, todos os celulares com o app aberto atualizam sozinhos. |
| 📱 | **Instalável** | No **primeiro acesso**, o app oferece a instalação: no Android, um botão **Instalar agora**; no iPhone, o passo a passo com os ícones do próprio sistema. Depois fica um botão **📲** no topo. O app ganha ícone na tela inicial e abre em tela cheia. |

### Para administradores

| | Funcionalidade | Detalhes |
|---|---|---|
| ➕ | **Publicar avisos** | Criar, editar, fixar no topo e apagar. |
| 🎼 | **Gerenciar músicas** | Cadastrar nome, tom, voz principal, link do YouTube e observações (estilo e ocasião). |
| ⬆️ | **Enviar arquivos** | Áudio (MP3, M4A, WAV, OGG, OPUS e áudios do WhatsApp, até 50 MB) e letra em PDF (até 20 MB). Trocar ou remover um arquivo apaga o antigo automaticamente. |
| 🟢 | **Acompanhar a equipe** | Na Comunidade, só os administradores veem quem está **no app agora** e quem **ainda não entrou**. |
| 📌 | **Gerenciar sugestões** | Mudar o andamento, fixar as mais importantes no topo e apagar. |
| 💬 | **Mensagens claras** | O formulário mostra o andamento (*"Enviando áudio (8,4 MB)…"*) e explica qualquer erro, como arquivo grande demais. |

---

## 📸 Telas

<table>
  <tr>
    <td align="center"><img src="docs/telas/1-entrada.png" width="200"><br><sub><b>Entrada</b></sub></td>
    <td align="center"><img src="docs/telas/2-avisos.png" width="200"><br><sub><b>Avisos</b></sub></td>
    <td align="center"><img src="docs/telas/3-musicas.png" width="200"><br><sub><b>Música aberta com player</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/telas/4-busca.png" width="200"><br><sub><b>Busca por categoria</b></sub></td>
    <td align="center"><img src="docs/telas/6-comunidade.png" width="200"><br><sub><b>Comunidade: equipe (visão admin)</b></sub></td>
    <td align="center"><img src="docs/telas/7-sugestoes.png" width="200"><br><sub><b>Sugestões de melhoria</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/telas/5-nova-musica.png" width="200"><br><sub><b>Cadastro de música (admin)</b></sub></td>
    <td align="center"><img src="docs/telas/8-instalar-iphone.png" width="200"><br><sub><b>Instalação no iPhone</b></sub></td>
    <td align="center"><img src="docs/telas/9-instalar-android.png" width="200"><br><sub><b>Instalação no Android</b></sub></td>
  </tr>
</table>

<sub>Telas com dados de exemplo.</sub>

---

## 🏗️ Como funciona

```mermaid
flowchart LR
    I["📱 Integrante<br/>abre o link"] --> V["▲ Vercel<br/>mostra o app"]
    G["🐙 GitHub<br/>guarda o código"] -- publica a cada atualização --> V
    V --> L["🔐 Supabase Auth<br/>login com Google"]
    V --> D["🗄️ Supabase Database<br/>avisos, músicas, sugestões"]
    V --> A["🎧 Supabase Storage<br/>áudios e PDFs"]
    D -. tempo real .-> V
```

| Peça | Função |
|---|---|
| **`index.html`** | O app inteiro: HTML, CSS e JavaScript puro, sem build. |
| **Supabase** | Login com Google, banco de dados (PostgreSQL) e armazenamento de arquivos. |
| **Vercel** | Hospeda o site e publica sozinha a cada envio para o GitHub. |
| **PWA** | `manifest.json` + `sw.js` deixam o app instalável e com abertura rápida. |

---

## 🔒 Segurança

A segurança fica **no banco de dados**, não no app. Mesmo que alguém tenha o link e a chave pública, não consegue ver nem mudar nada sem estar na lista.

- **Row Level Security (RLS)** em todas as tabelas:
  - **ver** avisos, músicas, equipe e sugestões → só quem está na tabela `membros`
  - **criar, editar e apagar** avisos e músicas → só quem tem papel `admin`
  - **sugestões** → qualquer membro envia e apaga a própria. Andamento, fixar e apagar qualquer uma → só `admin`
  - **horários de acesso** (tabela `acessos`) → **só `admin` consegue ler**. Cada pessoa registra o próprio acesso por uma função protegida (`registrar_acesso`) e não consegue mexer no dos outros.
- **Arquivos privados:** áudios e PDFs ficam em pastas privadas e são abertos por links temporários de 1 hora.
- **Login Google em modo de teste:** só os e-mails autorizados no Google Cloud conseguem entrar.
- A **lista de e-mails da equipe não fica no GitHub**. Ela existe só no Supabase.
- **Nenhum endereço do app ou do servidor fica no repositório.** Eles ficam guardados como variáveis na Vercel.

---

## 📂 Estrutura

```
vivendo-o-novo/
├── index.html            # o app (telas, estilos e lógica)
├── scripts/gerar-config.mjs  # gera o config.js na publicação, a partir das variáveis da Vercel
├── vercel.json           # configuração de publicação
├── manifest.json         # dados do app instalável (nome, cores, ícones)
├── sw.js                 # service worker (abertura rápida)
├── logo.png              # logo completa do ministério
├── logo-simbolo.png      # símbolo usado no topo do app
├── icon-192.png          # ícones da tela inicial
├── icon-512.png
├── supabase/
│   └── schema.sql        # tabelas (membros, avisos, músicas, sugestões, acessos),
│                         # regras de segurança, pastas de arquivos e tempo real
└── docs/telas/           # prints usados neste README
```

---

## 🛠️ Administração

### Adicionar alguém à equipe

1. No **Supabase → SQL Editor**, rode:
   ```sql
   insert into public.membros (email, nome, papel)
   values ('pessoa@gmail.com', 'Nome', 'integrante');  -- ou 'admin'
   ```
2. No **Google Cloud → Google Auth Platform → Público-alvo**, adicione o mesmo e-mail em **Usuários de teste**.

### Tirar alguém da equipe

```sql
delete from public.membros where email = 'pessoa@gmail.com';  -- o histórico de acesso sai junto
```

### Tornar alguém administrador(a)

```sql
update public.membros set papel = 'admin' where email = 'pessoa@gmail.com';
```

### Dicas para áudios com boa qualidade

- Suba o **arquivo original** (gravação do iPhone salva em *Arquivos*, MP3 da plataforma etc.).
- Evite áudios que passaram pelo WhatsApp como mensagem de voz: eles chegam comprimidos (mono, cerca de 65 kbps). Se precisar usar o WhatsApp, envie como **📎 Documento**.
- Referência: uma música de 4 minutos em boa qualidade tem **6 MB ou mais**.

---

## 🚀 Montar do zero

1. Crie um projeto no **Supabase** e rode `supabase/schema.sql` no SQL Editor. Depois cadastre os membros (veja acima).
2. Em **Authentication → Sign In / Providers**, ative o **Google** com um cliente OAuth do Google Cloud, usando o endereço de retorno que o próprio Supabase mostra nessa tela.
3. Em **Authentication → URL Configuration**, cadastre o endereço do site como **Site URL** e nos redirecionamentos.
4. Importe o repositório na **Vercel** e crie as variáveis de ambiente `SUPABASE_URL` e `SUPABASE_KEY` (a chave *publishable*). Os endereços **não ficam no código**: o arquivo `config.js` é gerado na hora da publicação.

---

## 📝 Histórico de novidades

| Data | Novidade |
|---|---|
| 30/11/2026 | 🚀 Primeira versão: entrada com Google, avisos, músicas com áudio e cifra, app instalável |
| 30/11/2026 | 🎨 Identidade visual do ministério (logo e cores) |
| 30/11/2026 | 🎧 Áudios do WhatsApp e do iPhone aceitos; mensagens de erro claras no formulário |
| 30/11/2026 | ⚡ Atualização em tempo real e botão **Atualizar** na edição |
| 30/11/2026 | 🎤 Campo **Voz principal** (integrante que canta) |
| 30/11/2026 | ▶️ Player próprio com voltar e avançar 10 segundos |
| 30/11/2026 | 📐 Layout alinhado igual em todos os celulares (inclusive iPhone SE) |
| 30/11/2026 | 🔎 Busca pelas observações e atalhos de categoria (Animada, Santa Ceia, Jovens…) |
| 30/11/2026 | 👥 Aba **Comunidade** com sugestões de melhoria; status de acesso visível só para administradores |
| 30/11/2026 | 🔒 Endereços do app e do servidor fora do repositório (variáveis de ambiente na Vercel) |
| 30/11/2026 | 📲 Convite para instalar o app no primeiro acesso (Android e iPhone) |
| 01/12/2026 | 📄 O PDF da música passa a se chamar **Letra** (antes: cifra) |
| 30/12/2026 | 👥 Comunidade: sai o "visto por último"; fica só quem está no app agora e quem ainda não entrou |

---

<div align="center">
<sub>Feito com 🙏 para o <b>Ministério de Louvor Vivendo o Novo</b>.</sub>
</div>
