# Use Node.js LTS
FROM node:18-bullseye

WORKDIR /app

# Copy only package.json and package-lock.json
COPY package*.json ./

# Install all dependencies (including devDeps for build)
RUN npm install

# Now copy the rest of the source code (excluding local node_modules)
COPY . .

# Build inside the container (will use container-built lightningcss)
RUN npm run build

EXPOSE 3000
CMD ["npm", "start"]

