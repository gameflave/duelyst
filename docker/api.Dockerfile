FROM docker.io/library/node:24-bookworm-slim

RUN apt update && apt -y install python3 make gcc g++

WORKDIR /duelyst
COPY package.json /duelyst/
COPY .yarnrc.yml /duelyst/
COPY yarn.lock /duelyst/
COPY packages /duelyst/packages
COPY .yarn/releases/ /duelyst/.yarn/releases
RUN node .yarn/releases/yarn-4.9.4.cjs install

COPY version.json /duelyst/
COPY app/*.coffee /duelyst/app/
COPY app/common /duelyst/app/common
COPY app/data /duelyst/app/data
COPY app/localization /duelyst/app/localization
COPY app/sdk /duelyst/app/sdk
COPY bin /duelyst/bin
COPY config /duelyst/config
COPY server /duelyst/server
COPY worker /duelyst/worker

EXPOSE 3000
ENTRYPOINT ["yarn", "api"]
