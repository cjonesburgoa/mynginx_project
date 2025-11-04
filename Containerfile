FROM fedora:latest 
#modification for  version 4 ..v4
RUN dnf install -y nginx hostname tuxpaint \
    && dnf clean all
#RUN dnf install -y tuxpaint this was for version 2..V2 line
RUN echo "Hello, from container $(hostname)" > /usr/share/nginx/html/index.html \
    && sed -i '/::*80/s/^/#/' /etc/nginx/nginx.conf \
    && mkdir /data
EXPOSE 80
#RUN mkdir /data this line was for version 3 .. v3
CMD nginx -g 'daemon off;'
