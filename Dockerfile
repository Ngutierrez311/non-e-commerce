FROM nginx:alpine

# Copy the static site
COPY app/ /usr/share/nginx/html/

# Expose port 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
