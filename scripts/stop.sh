#!/bin/bash
echo "Tentative d'arrêt du service Spring Boot..."
# Cherche le PID du processus Java de ton application
PID=$(jps -l | grep 'SpringbashApplication' | awk '{print $1}')

if [ -z "$PID" ]; then
  echo "Aucun service Spring Boot en cours d'exécution."
else
  kill -9 $PID
  echo "Service arrêté (PID : $PID)."
fi