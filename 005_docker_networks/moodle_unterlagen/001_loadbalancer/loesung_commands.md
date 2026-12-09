# Beispiellösung - Commands

## eigenes Netzwerk erstellen:

```
docker network create m347_lb
```

## Webserver erstellen mit eigenem html-Folder:

```
docker run --name server1 --network=m347_lb -d -v "$(pwd)/server1:/usr/local/apache2/htdocs/" httpd
docker run --name server2 --network=m347_lb -d -v "$(pwd)/server2:/usr/local/apache2/htdocs/" httpd
docker run --name server3 --network=m347_lb -d -v "$(pwd)/server3:/usr/local/apache2/htdocs/" httpd
```


## Load Balancer erstellen

```
docker run --name loadbalancer -p 8080:80 --network=m347_lb -v "$(pwd)/nginx.conf:/etc/nginx/nginx.conf:ro" -d nginx
```

## Test

Der Loadbalancer ist nun über 

http://127.0.0.1:8080/ erreichbar.