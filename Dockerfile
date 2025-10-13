# Dockerfile (recon toolchain)
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt install -y \
    build-essential curl wget git jq nmap python3-pip pandoc ca-certificates sudo \
    ruby-full gnupg2 unzip apt-transport-https lsb-release

# Install Go
RUN apt install -y golang-go

# Ensure go bin in PATH
ENV PATH=$PATH:/root/go/bin

# Install Go-based tools
RUN /bin/bash -lc "go install github.com/owasp/amass/v3/...@latest || true"
RUN /bin/bash -lc "go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest || true"
RUN /bin/bash -lc "go install github.com/projectdiscovery/httpx/cmd/httpx@latest || true"
RUN /bin/bash -lc "go install github.com/lc/gau/v2/cmd/gau@latest || true"
RUN /bin/bash -lc "go install github.com/ffuf/ffuf@latest || true"
RUN /bin/bash -lc "go install github.com/tomnomnom/waybackurls@latest || true"
RUN /bin/bash -lc "go install github.com/projectdiscovery/dnsx/cmd/dnsx@latest || true"

# Install nikto/sqlmap/whatweb (apt)
RUN apt install -y nikto sqlmap whatweb

# Add your scripts (assumes you have GhaziRecon.sh locally)
WORKDIR /opt/recon
COPY GhaziRecon.sh /opt/recon/GhaziRecon.sh
RUN chmod +x /opt/recon/GhaziRecon.sh

ENTRYPOINT ["/bin/bash"]
