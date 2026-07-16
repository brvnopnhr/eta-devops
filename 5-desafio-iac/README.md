# Desafio IaC <a name="topo"></a>

## Objetivo

Criar um ambiente de testes local e automatizado, usando Docker e Terraform para provisionamento e gerenciamento da infraestrutura. O ambiente deve permitir que aplicações sejam testadas em containers com execução automatizada.

## Contexto

Imagine que você está trabalhando em uma equipe responsável por manter ambientes de teste consistentes e reproduzíveis para desenvolvedores e testadores. A equipe quer automatizar tudo, desde a definição do ambiente até a execução dos testes.

## Requisitos

Para que sua entrega para esta atividade seja considerada completa (nota = 100%), seu repositório deve:
- Conter os seguintes arquivos (nota: + 20%).
  - Arquivo main.tf – script Terraform para orquestrar os containers Docker.
  - Ao menos um arquivo .tf adicional (exemplo: terraform.tf), para definir providers e versões mínimas.
  - Dockerfile(s) utilizados para construir imagens customizadas (se necessário).
  - Diretórios src/ e test/ com scripts de aplicação e testes unitários provido no repositório do desafio.
  - Arquivo README.md com instruções claras para executar o ambiente de teste.
- Ao executar os comandos de provisionamento do Terraform, a seguinte infraestrutura deve ser criada com sucesso (nota: + 40%):
  - container app: executa a aplicação;
  - container tester: container que executa o teste automatizado contra o app.
- Assim que os containers sejam criados, o container tester deve executar o script de teste contra o container app, passando com sucesso  (nota: + 40%).

## Dicas

- Você pode escolher entre utilizar o script `test.sh` ou `test.py`, do diretório de test/ para criar o container `tester`.
- Siga o [padrão de codificação de scripts Terraform](https://developer.hashicorp.com/terraform/language/style#file-names). 
- Você pode e deve usar as referências e documentação oficiais do Terraform e Docker para realizar o desafio (ver seção seguinte).
- Considere usar `depends_on` no Terraform para controlar ordem de execução.
- Teste os comandos várias vezes, para garantir que os mesmos gerem o resultado consistente e de maneira idempotente.
- Você pode criar variáveis nos seus scripts Terraform para padronizar valores repetidos.
- Uma possível organização de scripts segue abaixo:

    ```
    .
    ├── src/              # Código da aplicação
    │   ├── app.py
    │   └── Dockerfile
    │
    ├── test/             # Código de teste
    │   ├── test.sh
    │   └── Dockerfile
    │
    ├── main.tf           # Recursos (containers, imagens - mandatório)
    ├── terraform.tf      # Versões e providers globais
    ├── provider.tf       # Configuração do provider Docker (opcional)
    ├── variables.tf      # Se quiser parametrizar (opcional)
    └── terraform.tfvars  # Valores das variáveis (opcional)
    ```


## Referências

- [Guia de estilo de codificação Terraform](https://developer.hashicorp.com/terraform/language/style#file-names).
- [Referência da linguagem de configuração do Terraform](https://developer.hashicorp.com/terraform/language).
- [Referência dos comandos (CLI) do Terraform](https://developer.hashicorp.com/terraform/cli).
- [Referência para escrita de Dockerfile](https://docs.docker.com/reference/dockerfile/).
- [Comando de testes do Terraform](https://developer.hashicorp.com/terraform/cli/commands/test).

---

Voltar ao [início](#topo).