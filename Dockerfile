FROM nginx:alpine

# Render web services use a PORT environment variable.
# Defaulting to 10000 makes this image Render-friendly.
ENV PORT=10000

# Copy only the public static files into nginx html directory.
COPY index.html add-task.html task-list.html task-detail.html about.html style.css /usr/share/nginx/html/

# Configure nginx to listen on the runtime PORT value.
RUN rm -f /etc/nginx/conf.d/default.conf && \
    mkdir -p /etc/nginx/templates && \
    printf 'server {\n  listen ${PORT};\n  server_name _;\n  root /usr/share/nginx/html;\n  index index.html;\n\n  location / {\n    try_files $uri $uri/ /index.html;\n  }\n}\n' > /etc/nginx/templates/default.conf.template

EXPOSE 10000
