#Base Image
FROM node:22.22.0-alpine3.23

WORKDIR /home/app

COPY package-lock.json package-lock.json
COPY package.json package.json
RUN npm install

#Coping the source code to docker image
COPY index.js index.js

CMD ["npm" , "start"]