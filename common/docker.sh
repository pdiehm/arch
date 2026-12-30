package docker docker-{compose,buildx}
copy res/docker.json /etc/docker/daemon.json

persist /var/lib/{docker,containerd}
timer docker-gc monthly /usr/bin/docker system prune --all --force --volumes

if [[ $HOST_KIND == desktop ]]; then
  systemd -e docker.socket
  write /etc/systemd/system/docker.service.d/prune.conf "[Service]" 'ExecStop=/bin/sh -c "docker container ls --all --quiet | xargs -r docker container rm --force"'
elif [[ $HOST_KIND == server ]]; then
  run usermod --append --groups docker pascal
  symlink -u "res/docker/$HOST_NAME" .local/share/docker
  systemd -e docker.service

  BACKUP+=("/home/pascal/.local/share/docker/**/.env" "/var/lib/docker/volumes/*/")
  write -ax /usr/local/lib/backup/pre.sh "systemctl stop docker.{service,socket}"
  write -ax /usr/local/lib/backup/post.sh "systemctl start docker.{service,socket}"
else
  error "Illegal host kind: $HOST_KIND"
fi
