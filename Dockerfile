FROM nginx:alpine

# Copy the dashboard HTML to nginx
COPY top-200-liquor-dashboard.html /usr/share/nginx/html/index.html

# Fix permissions
RUN chmod 644 /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
