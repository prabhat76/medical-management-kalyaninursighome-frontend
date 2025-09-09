#!/bin/bash
echo "🎨 Setting up React Micro-frontend..."

# Create package.json for the main workspace
cat > package.json << 'JSON'
{
  "name": "medical-frontend",
  "version": "1.0.0",
  "private": true,
  "workspaces": [
    "packages/*"
  ],
  "scripts": {
    "dev": "concurrently \"npm run dev:patient\" \"npm run dev:admin\" \"npm run dev:doctor\"",
    "dev:patient": "cd packages/patient-portal && npm start",
    "dev:admin": "cd packages/admin-dashboard && npm start", 
    "dev:doctor": "cd packages/doctor-interface && npm start",
    "build": "npm run build --workspaces",
    "test": "npm run test --workspaces"
  },
  "devDependencies": {
    "concurrently": "^8.2.0",
    "@module-federation/webpack": "^2.0.0"
  }
}
JSON

# Create webpack config for module federation
cat > webpack.config.js << 'JS'
const ModuleFederationPlugin = require('@module-federation/webpack');

module.exports = {
  mode: 'development',
  devServer: {
    port: 3000,
  },
  plugins: [
    new ModuleFederationPlugin({
      name: 'shell',
      remotes: {
        patient: 'patient@http://localhost:3001/remoteEntry.js',
        admin: 'admin@http://localhost:3002/remoteEntry.js',
        doctor: 'doctor@http://localhost:3003/remoteEntry.js',
      },
    }),
  ],
};
JS

echo "✅ React workspace configured with module federation"
echo "📦 Run 'npm install' to install dependencies"
echo "🚀 Run 'npm run dev' to start all micro-frontends"
