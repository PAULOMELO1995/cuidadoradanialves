Instalação de SSL no Windows (IIS) com win-acme

1) Baixe win-acme (https://www.win-acme.com/)
2) Extraia e execute `wacs.exe` como Administrador
3) Escolha a opção para criar novo certificado (full options) e selecione o site IIS correspondente a `cuidadoradanialves.com.br`.
4) Configure para instalar automaticamente no IIS e para renovar automaticamente.

Se você não usa IIS, use `acme.sh` ou um cliente ACME compatível com seu servidor web. Para ambientes Windows com Docker, prefira obter o certificado em um contêiner/serviço e montar os arquivos no host.

Nota: Após gerar o certificado, atualize qualquer configuração do servidor (nginx/apache/IIS) para apontar para os arquivos `.pem`/`.crt` e `.key` gerados.
