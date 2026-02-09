Instruções e exemplos de registros TXT para `cuidadoradanialves.com.br`

Observação: Google Search Console e Bing Webmaster geram tokens únicos. Substitua `SEU_TOKEN_GOOGLE` e `SEU_TOKEN_BING` pelos valores que esses serviços fornecerem.

1) Verificação Google (DNS TXT)
- Host / Name: @
- Type: TXT
- Value: "google-site-verification=SEU_TOKEN_GOOGLE"
- TTL: 3600 (ou padrão)

Exemplo:
@  TXT  "google-site-verification=abc123DEF456ghi789"

---

2) Verificação Bing (DNS TXT)
- Host / Name: @
- Type: TXT
- Value: "ms=SEU_TOKEN_BING"  (ou o valor que o Bing fornecer)

Exemplo:
@  TXT  "ms=987zyx654WVUT"

---

3) Registro SPF (recomendado para e-mails)
- Host / Name: @
- Type: TXT
- Value (exemplo genérico apontando para o servidor e permitindo envio por IP e MX):
  "v=spf1 a mx ip4:SEU_IP_PUBLICO ~all"

Exemplo:
@  TXT  "v=spf1 a mx ip4:203.0.113.45 ~all"

Se você usa um provedor de e-mail (Gmail/Google Workspace, Outlook/Office365), use o registro indicado pelo provedor (ex.: include:_spf.google.com).

---

4) Registro DMARC (opcional, recomendações básicas)
- Host / Name: _dmarc
- Type: TXT
- Value (modo de monitoramento inicial):
  "v=DMARC1; p=none; rua=mailto:postmaster@cuidadoradanialves.com.br; ruf=mailto:postmaster@cuidadoradanialves.com.br; pct=100"

Exemplo:
_dmarc  TXT  "v=DMARC1; p=none; rua=mailto:postmaster@cuidadoradanialves.com.br; pct=100"

Após confirmar que SPF e DMARC funcionam, você pode alterar `p=none` para `p=quarantine` ou `p=reject` conforme confiança.

---

5) TXT para desafio ACME (Let's Encrypt DNS-01)
- Quando usar validação via DNS para obter/renovar certificados, o cliente ACME indicará um record específico do tipo TXT com um nome parecido com `_acme-challenge`.
- Exemplo (placeholder):
  Host / Name: _acme-challenge
  Type: TXT
  Value: "_acme_challenge_token_gerado_pelo_cliente"

---

Como adicionar no registrador (geral):
1. Entre no painel DNS do registrador (registro.br, GoDaddy, etc.).
2. Escolha "Adicionar registro" → Tipo: TXT.
3. Preencha "Host/Name" (use @ para raiz do domínio, _dmarc para DMARC, _acme-challenge quando solicitado).
4. Cole o Value (copie exatamente, sem aspas extras além das mostradas se o painel exigir).
5. Salve e aguarde propagação (normalmente minutos a poucas horas; até 48h em casos raros).

Verificar propagação (PowerShell):
```powershell
Resolve-DnsName cuidadoradanialves.com.br -Type TXT
Resolve-DnsName _dmarc.cuidadoradanialves.com.br -Type TXT
Resolve-DnsName _acme-challenge.cuidadoradanialves.com.br -Type TXT
```
No Linux/macOS:
```bash
dig +short TXT cuidadoradanialves.com.br
dig +short TXT _dmarc.cuidadoradanialves.com.br
dig +short TXT _acme-challenge.cuidadoradanialves.com.br
```

Sugestão prática:
- Se preferir, me envie os tokens gerados pelo Google e pelo Bing (strings exatas) e eu atualizo automaticamente as meta tags e o guia com os valores prontos para colar no DNS.
- Se quiser que eu gere as entradas DNS diretamente em algum provedor, preciso de acesso ao painel DNS (credenciais ou delegação via API), o que você precisa autorizar explicitamente.

Se quiser, agora pode colar os tokens aqui (eu os insiro nas instruções e atualizo `cuidadoradanialves.html` e `DNS_TXT_RECORDS.md`).