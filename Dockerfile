# 1. Choose a lightweight Node.js version.
FROM node:18-alpine

# 2. Set the working folder.
WORKDIR /app

# 3. Copy the package.json file.
COPY package*.json ./

# 4. Install dependencies.
RUN npm install

# 5. Copy all other files.
COPY . .

# 6. Specify the port used by the application.
EXPOSE 3000

# 7. Start the app.
CMD ["npm", "start"]
