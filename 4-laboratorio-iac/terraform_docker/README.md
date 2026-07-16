# Laboratório IaC 1 <a name="topo"></a>

## Terraform com Docker

Este laboratório demonstra como interagir com o Terraform para provisionar um container Docker localmente, com o NGINX exposto na porta 8080.

#### Sumário:
1. [Pré-requisitos](#pre-req)
2. [Como executar](#como-exe)
3. [Referências](#refs)

## Pré-requisitos <a name="pre-req"></a>

- Docker instalado: https://docs.docker.com/get-docker/
    > Se necessário, configure o comando `docker` para rodar sem elevação no Linux (`sudo`):
    >
    > [Step 2 — Executing the Docker Command Without Sudo (DigitalOcean)](https://www.digitalocean.com/community/tutorials/how-to-install-and-use-docker-on-ubuntu-22-04#step-2-executing-the-docker-command-without-sudo-optional)
- Terraform instalado: https://developer.hashicorp.com/terraform/downloads


## Como executar <a name="como-exe"></a>

#### 1. Clone ou baixe este repositório:

```bash
git clone git@gitlab.com:eta-2025.1-devops/laboratorio-iac.git
cd laboratorio-iac/terraform_docker
```

#### 2. Inicialize o Terraform:

```bash
terraform init
```

#### 3. Aplique a configuração:

```bash
terraform apply
```

> Confirme com "yes" quando solicitado.

#### 4. Verifique a infraestrutura funcionando:

- Acesse no seu navegador (ou clique no link direto):
  > http://localhost:8080

- Rode o seguinte comando para verificar que o container foi criado e está rodando:
  ```bash
  docker ps
  ```
  > Exemplo de saída esperada:
    ```
    CONTAINER ID   IMAGE          COMMAND                  CREATED         STATUS         PORTS                  NAMES
    91a86d95f66f   nginx:latest   "/docker-entrypoint.…"   2 seconds ago   Up 2 seconds   0.0.0.0:8080->80/tcp   nginx_server
    ```

#### 5. Altere as configurações:

Edite o arquivo main.tf, substituindo o valor de ports.external, de "8080" por "8000", como indicado abaixo:

```hcl
# ...
  ports {
    internal = 80
    external = 8000
  }
# ...
```

#### 6. Aplique a alteração:

```bash
terraform apply
```

> Confirme com "yes" quando solicitado.


#### 7. Acesse novamente no navegador:

> http://localhost:8080 (deve falhar)
>
> http://localhost:8000 (deve funcionar)


#### 8. Destrua a infraestrutura criada:

```bash
terraform destroy
```

> Confirme com "yes" quando solicitado.

#### 9. Verifique que a infraestrutura foi desprovisionada:

- Acesse no navegador:
    > http://localhost:8000 (deve falhar)

- Rode o comando para verificar que o container foi removido:
  ```bash
  docker ps
    ```
  > Saída esperada:
    ```
    CONTAINER ID   IMAGE          COMMAND                  CREATED         STATUS         PORTS                  NAMES
    ```

## Referências <a name="refs"></a>

- [Linguagem de configuração Terraform](https://developer.hashicorp.com/terraform/tutorials/configuration-language/resource)
- [Tutoriais do Terraform](https://developer.hashicorp.com/terraform/tutorials)
- [Exemplos de Terraform no GitHub](https://github.com/orgs/hashicorp-education/repositories?q=learn-terraform)
- [Documentação Docker](https://docs.docker.com/reference/)
- [Documentação nginx](https://nginx.org/en/docs/)
- [Tutorial de instalação do Docker no Ubuntu](https://www.digitalocean.com/community/tutorials/how-to-install-and-use-docker-on-ubuntu-22-04)
- [Tutorial de instalação do Terraform (vários SO's)](https://docs.digitalocean.com/reference/terraform/getting-started/#install-terraform)

---
Voltar ao [início](#topo).
