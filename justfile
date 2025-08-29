rebuild:
  FIREBASE_URL=https://false.firebaseio.com/ yarn build
  podman-compose build && podman-compose up --force-recreate
