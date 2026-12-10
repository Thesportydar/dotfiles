#!/bin/bash

branch=$(git rev-parse --abbrev-ref HEAD)

if [ "$branch" = "main" ]; then
  echo "🔒 Requiere autenticación por huella para commitear en main..."
  sudo -v || exit 1
fi
