module.exports = {
  apps: [
    {
      name: "flask-app",
      script: "gunicorn",
      interpreter: "./venv/bin/python",

      // FIX: hardcode production port here
      args: "-w 2 -b 0.0.0.0:8000 app:app",

      env: {
        PORT: 5010,
        ENV: "development"
      },

      env_production: {
        PORT: 8000,
        ENV: "production"
      },

      watch: false,
      autorestart: true,
      max_restarts: 10
    }
  ]
}
