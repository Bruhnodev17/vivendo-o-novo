# Instruções do projeto Vivendo o Novo

- **Sempre que uma funcionalidade nova for implementada ou alterada, atualize o `README.md`** no mesmo envio:
  funcionalidades, telas (`docs/telas/`), segurança, administração e a tabela **Histórico de novidades**.
- Mudanças no banco também vão para `supabase/schema.sql`.
- Nunca coloque os e-mails reais da equipe no repositório (ele é público). A lista fica só no Supabase.
- Ao mudar arquivos do app, troque a versão do cache em `sw.js` (`vivendo-o-novo-vN`).
- Textos do app e do README em português do Brasil.
- Nunca coloque endereços do app ou do servidor (Vercel, Supabase) nem chaves no repositório. Use as variáveis de ambiente da Vercel (`config.js` é gerado na publicação).
