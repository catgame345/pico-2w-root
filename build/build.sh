#!/bin/bash

set -e

cmake ..
make -j$(nproc)

if [ -e "/run/media/catgame345/RP2350/" ]; then
  cp main.uf2 /run/media/catgame345/RP2350/
else
  echo "No existe esta ruta"
fi
