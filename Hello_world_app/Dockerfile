############################
# Stage 1 — Build Stage
############################
FROM node:18 AS build

# Set working directory
WORKDIR /usr/src/app

# Copy only package files for dependency caching
COPY Hello_world_app/package*.json ./

# Install dependencies
RUN npm install

# Copy the full app source
COPY Hello_world_app/ ./

############################
# Stage 2 — Production Stage
############################
FROM node:18-alpine

# Set working directory
WORKDIR /usr/src/app

# Copy only what’s needed for runtime from build stage
COPY --from=build /usr/src/app ./

# Expose app port
EXPOSE 8000

# Start the app
CMD ["npm", "start"]
