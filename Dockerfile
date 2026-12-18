# Single-file web app (data lives in the browser's localStorage): nginx serves index.html.
FROM nginx:1.31-alpine

# Copy ONLY the app file (allow-list), not "COPY ." :
# tests/, docs/ and node_modules/ must not reach the public web root.
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
