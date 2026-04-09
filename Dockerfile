FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive     LANG=en_GB.UTF-8     LC_ALL=C.UTF-8

RUN apt-get update && apt-get install -y --no-install-recommends         ca-certificates curl wget git gnupg sudo locales         build-essential python3 python3-pip python3-venv         bats jq vim less procps iputils-ping dnsutils w3m         nodejs npm         kali-tools-top10 &&     npm install -g @anthropic-ai/claude-code &&     pip3 install --no-cache-dir --break-system-packages pytest &&     echo "en_GB.UTF-8 UTF-8" > /etc/locale.gen && locale-gen &&     rm -rf /var/lib/apt/lists/*

RUN useradd -ms /bin/bash -g operator operator &&     echo "operator ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/operator

WORKDIR /work
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

USER operator
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["bash"]
