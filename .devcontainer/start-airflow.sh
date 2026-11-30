#!/usr/bin/env bash
set -euo pipefail

# Arranca Airflow en segundo plano para no bloquear el inicio del devcontainer
# (postStartCommand). La bitácora queda en $AIRFLOW_HOME/standalone.log.
if [[ "${START_AIRFLOW:-false}" == "true" ]]; then
  AIRFLOW_HOME="${AIRFLOW_HOME:-$HOME/airflow}"
  export AIRFLOW_HOME
  mkdir -p "$AIRFLOW_HOME"
  if pgrep -f "airflow standalone" >/dev/null 2>&1; then
    echo "Airflow standalone ya está en ejecución."
    exit 0
  fi
  nohup airflow standalone > "$AIRFLOW_HOME/standalone.log" 2>&1 &
  echo "Airflow standalone en segundo plano (PID $!). Bitácora: $AIRFLOW_HOME/standalone.log"
else
  echo "Airflow no se inició. Define START_AIRFLOW=true para arrancarlo automáticamente."
fi
