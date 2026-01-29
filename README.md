# APOD NASA Website For Love Data Week 2026

A simple Ruby on Rails website for viewing NASA's Astronomy Picture of the Day (APOD) given a date.
Fetches the NASA image, sends it to the Stanford AI Playground API to fetch a description.
Fetches the NASA image description, sends it to the Stanford AI Playground API to generate an image.

## Features

- Clean, modern home page with date input
- Integration with NASA's APOD API
- Display of APOD images and videos with descriptions
- Responsive design
- Integration with Stanford AI Playground API

## Setup

### Prerequisites

- Ruby 3.2+
- Rails 8.0+
- Bundler

### Installation

1. Navigate to the project directory:
```bash
cd love-data-week-apod-2026
```

2. Install dependencies:
```bash
bundle install
```

### API Key Setup

To use the NASA APOD API and the Stanford AI Playground API, you need API keys.
These have been created already, but are not checked into the project code.
You will need to get these API keys, then copy the settings.yml file and add the actual keys instead of the placeholders in the settings.local.yml file.   Do this before running the application.

```
cp config/settings.yml config/settings.local.yml
```

### Running the Server

1. Start the Rails development server:
```bash
bin/rails server
```

2. Open your browser and navigate to:
```
http://localhost:3000
```

3. Enter a date (or use today's date) and click "Get APOD" to fetch the astronomy picture and description.
