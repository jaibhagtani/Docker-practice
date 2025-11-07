# # install node.js
# FROM node:22-alpine
# # clone the repo
# # where to copy whole source code.
# WORKDIR /app
# # Copy everything from this to that docker image
# # but here there is a flaw, Node modules also get copied
# # It should not be copied from host m/c
# # so adding .dockerignore file
# # because node modules are built in different way according to OS
# COPY . .

# # run npm i, this is when creates a docker image
# RUN npm install
# # RUN npm run build

# EXPOSE 3000
# # node index.js



# # CMD is what that runs on running docker image, 
# # *********** when container starts, then cmd ***********
# # 1 cmd only
# CMD [ "node", "index.js" ]












# ******* OPTIMISING Dockerfile and doing and playing with catching

# install node.js
FROM node:22-alpine
# clone the repo
# where to copy whole source code.
WORKDIR /app

COPY ./package.json ./package.json
COPY ./package-lock.json ./package-lock.json

# now if this package.json changes then only node_modules again otherwise catched

RUN npm install
# Copy everything from this to that docker image
# but here there is a flaw, Node modules also get copied
# It should not be copied from host m/c
# so adding .dockerignore file
# because node modules are built in different way according to OS
COPY . .

# run npm i, this is when creates a docker image
# RUN npm run build

EXPOSE 3000
# node index.js



# CMD is what that runs on running docker image, 
# *********** when container starts, then cmd ***********
# 1 cmd only
CMD [ "node", "index.js" ]