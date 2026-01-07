FROM node:25.2.1

WORKDIR /app

COPY package.json /app/
RUN npm install


COPY . /app/

ENV EVIDENCE_PORT=3000

ENTRYPOINT npm run sources & npm run dev -- --host 0.0.0.0 --port $EVIDENCE_PORT
