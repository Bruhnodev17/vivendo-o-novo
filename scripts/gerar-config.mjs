// Gera o config.js na hora da publicação (Vercel), a partir das variáveis de ambiente.
// Assim nenhum endereço de servidor ou chave fica guardado no repositório.
import { writeFileSync } from 'node:fs';

const url = process.env.SUPABASE_URL;
const key = process.env.SUPABASE_KEY;
if (!url || !key) {
  console.error('Faltam as variáveis SUPABASE_URL e/ou SUPABASE_KEY na Vercel.');
  process.exit(1);
}
writeFileSync('config.js', `window.APP_CONFIG = ${JSON.stringify({ url, key })};\n`);
console.log('config.js gerado.');
