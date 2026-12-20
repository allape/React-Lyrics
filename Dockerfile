FROM node:26 AS builder

WORKDIR /build/ui

COPY package.json        .
COPY package-lock.json   .

RUN npm install --no-audit

COPY . .

RUN npm run build

FROM sigoden/dufs

WORKDIR /app

COPY --from=builder /build/ui/docs .

EXPOSE 5000

CMD [ "--path-prefix", "/React-Lyrics/", "--render-spa", "/app" ]

### BUILD ###
# export x_docker_http_proxy="http://host.docker.internal:1080"
# export x_docker_image_name="allape/lyrics:latest"
# export x_docker_registry_prefix="docker-registry.lan.allape.cc/"
# export x_docker_registry_image_name="$x_docker_registry_prefix$x_docker_image_name"

# docker build --platform linux/amd64 --build-arg http_proxy=$x_docker_http_proxy --build-arg https_proxy=$x_docker_http_proxy -f Dockerfile -t $x_docker_image_name .
# docker tag $x_docker_image_name $x_docker_registry_image_name && docker push $x_docker_registry_image_name

# sudo docker pull $x_docker_registry_image_name && sudo docker tag $x_docker_registry_image_name $x_docker_image_name
# sudo docker run -d --name lyrics --network goor allape/lyrics
# sudo docker run -d --name lyrics -p 8080:5000 allape/lyrics
