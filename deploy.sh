#!/bin/bash
set -euo pipefail

APP_DIR="/home/appuser/go-notes"

echo "1/3 - A atualizar o código..."
runuser -u appuser -- git -C "$APP_DIR" pull --ff-only origin main

echo "2/3 - A compilar a aplicação..."
runuser -u appuser -- bash -c "cd '$APP_DIR' && go build -o go-notes-app ."

echo "3/3 - A reiniciar o serviço..."
systemctl restart go-notes
systemctl is-active --quiet go-notes

echo "Deployment concluído com sucesso."
