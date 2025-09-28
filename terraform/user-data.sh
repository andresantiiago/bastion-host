#!/bin/bash

set -e

# Detect distro and install SSM Agent if missing
if [ -f /etc/os-release ]; then
  . /etc/os-release
  case "$ID" in
    amzn|amazon)
      # Amazon Linux 2 geralmente já tem
      yum install -y amazon-ssm-agent || true
      systemctl enable amazon-ssm-agent || true
      systemctl start amazon-ssm-agent || true
      ;;
    ubuntu)
      snap install amazon-ssm-agent --classic || {
        # fallback apt
        apt-get update
        apt-get install -y snapd
        snap install amazon-ssm-agent --classic
      }
      systemctl enable snap.amazon-ssm-agent.amazon-ssm-agent.service || true
      systemctl start snap.amazon-ssm-agent.amazon-ssm-agent.service || true
      ;;
    *)
      # tentativas genéricas
      yum install -y amazon-ssm-agent || apt-get update && apt-get install -y amazon-ssm-agent || true
      systemctl enable amazon-ssm-agent || true
      systemctl start amazon-ssm-agent || true
      ;;
  esac
fi