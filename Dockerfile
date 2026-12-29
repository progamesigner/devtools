ARG ALPINE_VERSION=3.24.0

FROM alpine:${ALPINE_VERSION}

RUN apk update \
 && apk upgrade \
 && apk add --no-cache \
        apache2-utils \
        bash \
        bind-tools \
        bind-tools \
        bird \
        bridge-utils \
        busybox-extras \
        conntrack-tools \
        coreutils \
        cpio \
        ctop \
        curl \
        dhcping \
        diffutils \
        drill \
        ethtool \
        ethtool \
        file\
        findutils \
        fping \
        git \
        htop \
        httpie \
        iftop \
        inetutils-ftp \
        inetutils-telnet \
        iperf \
        iperf3 \
        iproute2 \
        ipset \
        iptables \
        iptraf-ng \
        iptstate \
        iputils \
        ipvsadm \
        jq \
        libc6-compat \
        liboping \
        lsof \
        lsof-doc \
        ltrace \
        lynx \
        mtr \
        ncdu \
        net-snmp-tools \
        net-tools \
        netcat-openbsd \
        nftables \
        nghttp2 \
        ngrep \
        ngrep-doc \
        nmap \
        nmap-nping \
        nmap-scripts \
        openssh \
        openssl \
        perl-crypt-ssleay \
        perl-net-ssleay \
        psmisc \
        py3-pip \
        py3-setuptools \
        rsync \
        scapy \
        socat \
        spdx-licenses-text \
        speedtest-cli \
        strace \
        sysstat \
        tcpdump \
        tcptraceroute \
        termshark \
        tree \
        tshark \
        unzip \
        unzip-doc \
        util-linux \
        vim \
        websocat \
        wget \
        zsh

COPY LICENSE /licenses/LICENSE

RUN curl -fsSL https://svn.nmap.org/nmap-releases/nmap-7.99/LICENSE -o /usr/share/licenses/nmap-LICENSE
RUN curl -fsSL https://raw.githubusercontent.com/net-snmp/net-snmp/v5.9.5.2/COPYING -o /usr/share/licenses/net-snmp-COPYING

USER root

WORKDIR /root

RUN chmod -R g=u /root

CMD ["zsh"]
