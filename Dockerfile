FROM ubuntu:22.04

RUN apt update && apt install -y openssh-server sudo curl wget git unzip

RUN mkdir /var/run/sshd

RUN echo 'root:railway123' | chpasswd

RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD ["/usr/sbin/sshd","-D"]
