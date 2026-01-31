#Use official nginx image
FROM nginx:latest

#Remove default page from nginx
RUN rm -rf /usr/share/nginx/html/*

#Copy index file on nginx deployment path
COPY *.html /usr/share/nginx/html

#Expose port 90
EXPOSE 80

#Start Nginx
CMD ["nginx","-g","daemon off;"]
