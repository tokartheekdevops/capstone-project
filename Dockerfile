FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

ENV appstatus=Running

RUN apt update && \
    apt install apache2 -y

COPY myproject/ /var/www/html/

EXPOSE 90

CMD ["apachectl","-D","FOREGROUND"]
