#Base Image
FROM node:22.22.0-alpine3.23

WORKDIR /home/app

COPY package*.json .
RUN npm install

#Coping the source code to docker image
COPY index.js index.js

EXPOSE 3005

CMD ["npm" , "start"]