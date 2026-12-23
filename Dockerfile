FROM alpine:3.22
ARG USERNAME
RUN apk add --no-cache openssh
RUN adduser -D $USERNAME && sed -i "s/^$USERNAME:!/$USERNAME:*/" /etc/shadow
COPY lab_key.pub /home/$USERNAME/.ssh/authorized_keys
COPY sshd_config /etc/ssh/sshd_config
RUN sed -i 's/\r$//' /etc/ssh/sshd_config /home/$USERNAME/.ssh/authorized_keys \
 && chown -R $USERNAME:$USERNAME /home/$USERNAME/.ssh \
 && chmod 700 /home/$USERNAME/.ssh \
 && chmod 600 /home/$USERNAME/.ssh/authorized_keys
CMD ssh-keygen -A && exec /usr/sbin/sshd -D -e
