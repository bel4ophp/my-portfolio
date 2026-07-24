FROM node:22-alpine

WORKDIR /app

# node:alpine already ships a `node` user with uid 1000
USER node

ENTRYPOINT [ "/usr/bin/env" ]
CMD [ "npm" ]