# -------- BUILD STAGE --------
FROM node:16 AS build

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy all source code
COPY . .

# Create dist folder and move server.js into it
RUN mkdir -p dist && cp server.js dist/server.js


# -------- PRODUCTION STAGE --------
FROM node:16

# Create non-root user
RUN useradd -ms /bin/bash appuser

WORKDIR /app

# Copy only required files from build stage
COPY --from=build /app/dist /app/dist
COPY --from=build /app/package*.json /app/
COPY --from=build /app/node_modules /app/node_modules

USER appuser

EXPOSE 3000

CMD ["node","dist/server.js"]