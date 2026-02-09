Passos para registrar `cuidadoradanialves.com.br` e concluir verificação / SSL

1) Registrar domínio
- Use uma registradora brasileira (registro.br, GoDaddy, LocaWeb, etc.).
- No painel do registrador, aponte os DNS para o servidor/host onde o site ficará: adicione um registro `A` apontando para o IP do servidor (ex: `A @ 203.0.113.45`) e um `CNAME` para `www` apontando para `@` (ou outro host conforme o provedor).

2) Verificações do Google Search Console e Bing Webmaster
- No GSC, adicione propriedade "Dominio" ou "URL prefix". Para "URL prefix" escolha `https://cuidadoradanialves.com.br`.
- Ao solicitar verificação por meta tag, copie o token (ex.: `google-site-verification=ABC123...`) e cole dentro do meta tag no arquivo `cuidadoradanialves.html` no head:  
  `<meta name="google-site-verification" content="COLE_AQUI_SEU_TOKEN">`
- Para o Bing, copie o token e cole no meta tag:  
  `<meta name="msvalidate.01" content="COLE_AQUI_SEU_TOKEN">`
- Alternativa: verificação via DNS TXT (recomendada se preferir não alterar HTML). Copie o valor TXT que o provedor fornece e crie um registro `TXT` no painel do registrador.

Comandos para checar propagação DNS (no Windows PowerShell):
```powershell
Resolve-DnsName cuidadoradanialves.com.br -Type A
Resolve-DnsName cuidadoradanialves.com.br -Type TXT
```
No Linux/macOS:
```bash
dig +short A cuidadoradanialves.com.br
dig TXT cuidadoradanialves.com.br
```

3) Instalar SSL (Let's Encrypt)
- Se o servidor for Linux com Apache/Nginx, usar `certbot` é a maneira mais simples. Exemplo (nginx):
```bash
sudo apt update
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d cuidadoradanialves.com.br -d www.cuidadoradanialves.com.br
```
- Para Apache:
```bash
sudo apt install certbot python3-certbot-apache -y
sudo certbot --apache -d cuidadoradanialves.com.br -d www.cuidadoradanialves.com.br
```
- No Windows/IIS, use `win-acme` (https://www.win-acme.com/). Baixe, execute e siga o assistente para criar e instalar o certificado.
- Se preferir `acme.sh`, também é compatível com provedores de DNS para verificação via API.

Renovação automática
- `certbot` já cria cronjob/systemd timer para renovação. Verifique com:
```bash
sudo systemctl status certbot.timer
sudo certbot renew --dry-run
```

4) Verificar nos consoles
- Após DNS propagar e meta tags (ou TXT) adicionados, finalize a verificação em Google Search Console e Bing Webmaster.
- No GSC, também envie `sitemap.xml` (`https://cuidadoradanialves.com.br/sitemap.xml`).

O que eu preciso de você para concluir efetivamente as 4 tarefas:
- Código de verificação gerado pelo Google Search Console (meta tag) ou permissão para adicionar o TXT no DNS.
- Código de verificação do Bing Webmaster (meta tag) ou permissão para adicionar o TXT no DNS.
- IP público do servidor/hosting para criar o registro `A` (ou credenciais de DNS se quiser que eu crie automaticamente, o que exige acesso ao registrador).
- Acesso SSH ao servidor (ou painel de hospedagem) para executar `certbot`/instalar SSL (ou permitir que eu gere os arquivos e te oriente a executar).

Se você me fornecer os tokens de verificação e/ou o IP do servidor, eu mesmo os adiciono nos arquivos do projeto e preparo os comandos finais prontos para execução.