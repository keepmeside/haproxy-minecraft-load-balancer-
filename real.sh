set -e

if [[ ! -e /etc/haproxy/haproxy.cfg.bak ]]; then
  sudo /bin/cp /etc/haproxy/haproxy.cfg /etc/haproxy/haproxy.cfg.bak
fi

sudo /bin/cp /etc/haproxy/haproxy.cfg.bak /etc/haproxy/haproxy.cfg

cat <<END | sudo tee -a /etc/haproxy/haproxy.cfg

listen minecraft
	bind :${EXPOSED_PORT}
	mode tcp
	balance leastconn
	option tcp-check
	server minecraft1 ${BACKEND_HOST} send-proxy
END

sudo systemctl enable haproxy
sudo systemctl restart haproxy
