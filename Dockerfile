FROM node:22-alpine

RUN apk add --no-cache bash

# Setting working directory.
WORKDIR /usr/src/app


# Installing dependencies
COPY package*.json yarn.lock .yarnrc.yml ./
COPY .yarn/releases ./.yarn/releases
RUN yarn install --immutable && yarn cache clean

# Copying source files
COPY . .

# Give permission to run script
RUN chmod +x ./wait-for-it.sh

# Build files
RUN yarn build

EXPOSE 3000

# Running the app
CMD [ "yarn", "start" ]
