FROM jlesage/firefox

# Install tools
RUN apt-get update && apt-get install -y ttyd nginx

# Hide noVNC controls
RUN sed -i 's/<\/head>/<style>#noVNC_control_bar, #noVNC_control_bar_handle, .noVNC_panel { display: none !important; }<\/style><\/head>/' /opt/noVNC/index.html

# Copy nginx config
COPY nginx.conf /etc/nginx/nginx.conf

EXPOSE 8080

CMD service nginx start && ttyd -p 7681 bash & /init
