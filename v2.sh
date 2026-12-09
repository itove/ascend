#!/bin/bash
#
# vim:ft=bash

############### Variables ###############

############### Functions ###############

############### Main Part ###############

curl -X POST http://ai:3000/api/v1/videos/generations \
  -H "Authorization: Bearer sk-33f4c7b7d73f4c479ecc4bfa71e3202e" \
  -H "Content-Type: application/json" \
  --max-time 600 \
  -d '{
    "prompt": "A cinematic drone shot over misty mountains at sunrise",
    "seconds": 5
  }'
