# Perfumer's Workshop

A Rails web application designed to assist perfumers in creating safe, compliant, and well-balanced fragrance formulas.

## Features

### Core Functionality

- **Scent Note Matching**: Intelligent suggestions for matching scent notes according to perfumery guidelines and best practices
- **Formula Calculations**: Convert formulas between different metrics (ml, drops, grams, percentages) with precision
- **IFRA Compliance**: Built-in IFRA (International Fragrance Association) guidance to ensure formulas are safe for skin contact and environmentally responsible
- **Scent Composition Database**: Store and manage scent compositions from producer documentation
- **Inventory Management**: Track your raw materials and ingredients inventory
- **Formula Tracking**: Save, version, and manage your perfume formulas

## Technology Stack

- **Ruby on Rails 8.0**
- **MySQL** database
- **Hotwire** (Turbo + Stimulus) for modern, interactive UI
- **Solid Queue** for background jobs
- **Solid Cache** for caching

## Getting Started

### Prerequisites

- Ruby 3.2.3 (see `.ruby-version`)
- MySQL 5.7+ or 8.0+
- Bundler gem

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd perfumers_workshop
```

2. Install dependencies:
```bash
bundle install
```

3. Set up the database:
```bash
# Configure database credentials in config/database.yml
rails db:create
rails db:migrate
```

4. Start the Rails server:
```bash
bin/dev
```

Visit `http://localhost:3000` to see the application.

## Project Structure

The application will be organized around the following core domains:

- **Scent Notes**: Classification and matching of fragrance notes
- **Formulas**: Perfume formula management and calculations
- **IFRA Guidelines**: Safety limits and compliance checking
- **Compositions**: Raw material and ingredient compositions
- **Inventory**: Stock tracking and management

## Development

### Running Tests

```bash
# Add your test framework commands here
```

### Code Style

This project uses RuboCop for code style enforcement. Run:
```bash
bin/rubocop
```

## License

[Add your license here]

## Contributing

[Add contribution guidelines here]
