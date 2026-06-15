FROM debian:bookworm

# Install Desktop dan RDP Server murni
RUN apt-get update && apt-get install -y \
    xfce4 xfce4-goodies \
    xrdp sudo && \
    apt-get clean

# Buat user & password login aplikasi HP nanti
RUN useradd -m -s /bin/bash rdpuser && echo "rdpuser:123456" | chpasswd
RUN usermod -aG sudo rdpuser

# Jalankan port RDP standar dunia
EXPOSE 3389

CMD service xrdp start && tail -f /dev/null
