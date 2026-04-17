# Python Flask App

A simple Flask web application.

## Features

- Basic Flask app with a home route
- Development server setup with debug mode
- Production deployment using PM2 and Gunicorn

## Installation

1. Clone the repository.
2. Create a virtual environment:
   ```bash
   python -m venv venv
   ```
3. Activate the virtual environment:
   ```bash
   source venv/bin/activate
   ```
4. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```

## Running in Development

Use the provided script:
```bash
./scripts/run-dev.sh
```

This will start the Flask development server on port 5010 with debug mode enabled.

## Production Deployment

Use the deployment script:
```bash
./scripts/deploy-prod.sh
```

This will:
- Install dependencies
- Start the app using PM2 and Gunicorn on port 8000

## Requirements

- Python 3.x
- Flask
- Gunicorn (for production)
- PM2 (for process management)

Make sure `requirements.txt` includes all necessary dependencies.