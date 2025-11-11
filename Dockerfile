# Dockerfile
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# actualiza e instala openssh-server y sudo
RUN apt-get update && \
    apt-get install -y openssh-server sudo passwd && \
    mkdir /var/run/sshd

# crear usuario ansible con password 'ansible' y darle sudo sin password
RUN useradd -m -s /bin/bash ansible && \
    echo "ansible:ansible" | chpasswd && \
    usermod -aG sudo ansible && \
    echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible && \
    chmod 0440 /etc/sudoers.d/ansible

# permitir autenticación por contraseña en ssh
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config || true && \
    sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config || true

EXPOSE 22

# mantener ssh en primer plano
CMD ["/usr/sbin/sshd","-D"]
