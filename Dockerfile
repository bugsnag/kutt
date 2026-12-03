FROM node:22-alpine

RUN apk add --no-cache bash

# Setting working directory.
WORKDIR /usr/src/app


# Installing dependencies
COPY package*.json yarn.lock .yarnrc.yml ./
COPY .yarn/releases ./.yarn/releases
# Build tools let native modules (re2) compile from source when their
# prebuilt binary can't be downloaded; removed again to keep the image small.
RUN apk add --no-cache --virtual .build-deps python3 make g++ linux-headers \
    && yarn install --immutable \
    && yarn cache clean \
    && apk del .build-deps

# Copying source files
COPY . .

# Give permission to run script
RUN chmod +x ./wait-for-it.sh

# Build files
RUN yarn build

EXPOSE 3000

# Running the app
CMD [ "yarn", "start" ]
