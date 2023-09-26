envsubst '$DOMAIN_NAME, $CERTS, $CERTS_KEY' </etc/nginx/temp.http.d/default.conf >/etc/nginx/http.d/default.conf
nginx -g "daemon off;"