# 2.2.x patch releases layer on 2.2.1 so its R and Python packages stay as they are.
# requirements.txt is not read here. The next minor or major release rebuilds from
# datascience-r (see the v2.2.1 Dockerfile) on a base whose ca-certificates no longer
# includes emSign ECC Root CA - G3 or AAA Certificate Services.
FROM civisanalytics/civis-services-shiny:2.2.1@sha256:2e24b65ff89894218ede3008b43be6259531cd7d975c6d18b26e8c5af4d95fcc

# Focal's public ca-certificates still includes both roots that chain to the compromised
# eMudhra intermediates (the fixed package is only in Ubuntu Pro), so deselect them in
# /etc/ca-certificates.conf. The build fails unless exactly those two are found and the
# rebuilt bundle has neither.
RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends --only-upgrade ca-certificates && \
    dpkg --compare-versions "$(dpkg-query -W -f='${Version}' ca-certificates)" ge 20240203~20.04.1 && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    bad='CN = (emSign ECC Root CA - G3|AAA Certificate Services)$' && \
    n=0 && \
    for crt in /usr/share/ca-certificates/mozilla/*.crt; do \
      if openssl x509 -noout -subject -in "$crt" | grep -qE "$bad"; then \
        sed -i "s|^${crt#/usr/share/ca-certificates/}\$|!&|" /etc/ca-certificates.conf && \
        n=$((n + 1)); \
      fi; \
    done && \
    [ "$n" -eq 2 ] && \
    update-ca-certificates && \
    subjects=$(awk -v c='openssl x509 -noout -subject' '/BEGIN CERT/{close(c); p=1} p{print | c} /END CERT/{p=0}' \
      /etc/ssl/certs/ca-certificates.crt) && \
    [ -n "$subjects" ] && \
    ! printf '%s\n' "$subjects" | grep -qE "$bad"

RUN pip3 install 'certifi>=2026.10.19' && \
    rm -rf ~/.cache/pip
