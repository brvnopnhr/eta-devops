# Comandos Docker (Aula Introdutória)

1. Informações básicas

    ```
    docker --version          # Verificar versão instalada
    docker info               # Mostrar informações do ambiente Docker
    docker help               # Ajuda geral do Docker
    ```

2. Imagens

    ```
    docker pull <imagem>      # Baixar imagem do Docker Hub (ex: docker pull nginx)
    docker images             # Listar imagens locais
    docker rmi <imagem>       # Remover imagem local
    ```

3. Containers

    ```
    docker run hello-world                          # Rodar primeiro container de teste
    docker run -it ubuntu bash                      # Rodar container interativo com Ubuntu
    docker run --name meu_ubuntu -it ubuntu bash    # Rodar container interativo nomeado
    docker run -d -p 8080:80 nginx                  # Rodar container em segundo plano (detached)

    docker ps                                       # Listar containers em execução
    docker ps -a                                    # Listar todos os containers (inclusive parados)

    docker stop <id|nome>                           # Parar container
    docker start <id|nome>                          # Iniciar container parado
    docker restart <id|nome>                        # Reiniciar container
    docker rm <id|nome>                             # Remover container
    ```

4. Logs e Execução

    ```
    docker logs <id|nome>                   # Mostrar logs de um container
    docker exec -it <id|nome> bash          # Acessar terminal dentro do container
    ```

5. Construção de Imagens

    ```
    docker build -t minha-app:1.0 .         # Criar imagem a partir de um Dockerfile
    docker tag minha-app:1.0 minha-app:latest  # Adicionar nova tag à imagem
    ```

6. Volumes

    ```
    docker volume ls                        # Listar volumes
    docker volume create meu-volume         # Criar volume
    docker run -v meu-volume:/data ubuntu   # Montar volume em um container
    ```

7. Redes

    ```
    docker network ls                       # Listar redes
    docker network create minha-rede        # Criar rede
    docker run -d --network=minha-rede nginx  # Rodar container em uma rede específica
    ```

8. Docker Compose (extra)

    ```
    docker compose up                       # Subir serviços definidos em docker-compose.yml
    docker compose up --build               # Reconstruir imagens antes de subir
    docker compose down                     # Parar e remover serviços
    docker compose ps     
    ```
