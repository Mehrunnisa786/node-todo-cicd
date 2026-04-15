# Node base image
FROM node:18-alpine

#Working directory
WORKDIR /node

#copy rest of the app
COPY . .

#install dependencies
RUN npm install
RUN npm test

#Expose app port 
EXPOSE 8000

#run the code
CMD ["node", "app.js"]


