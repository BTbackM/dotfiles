FROM archlinux:latest

RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm sudo

RUN useradd -m -s /bin/bash archlinux && \
    echo "archlinux ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER archlinux
WORKDIR /home/archlinux

CMD ["/bin/bash"]
