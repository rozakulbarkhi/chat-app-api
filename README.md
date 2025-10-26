# Real-Time Chat API

A simple real-time chat API built with Ruby on Rails, featuring room-based messaging with optional usernames that are not stored in the database for privacy.

## Features

- **Room-based chat**: Create different chat rooms for different topics
- **Real-time messaging**: Messages appear instantly to all connected users
- **Anonymous usernames**: Users can choose a username per message (not stored in database)
- **API-only**: Designed to be consumed by front-end applications or mobile apps
- **RESTful API**: Clean and intuitive API endpoints
- **Redis caching**: Optional caching for improved performance

## Prerequisites

- Ruby 3.4+
- Rails 8.1+
- PostgreSQL
- Redis (for caching)

## Installation

### 1. Clone the repository

```bash
git clone <repository-url>
cd chat-app
```

### 2. Install dependencies

```bash
bundle install
```

### 3. Set up the database

Create the database and run migrations:

```bash
rails db:create
rails db:migrate
```

### 4. Environment Configuration

Copy the example environment file:

```bash
cp env-example .env
```

Update the `.env` file with your database credentials and other configuration as needed.

### 5. Install and start Redis

If using Redis for caching, install Redis and start the server:

```bash
# On macOS
brew install redis
brew services start redis

# On Ubuntu/Debian
sudo apt-get install redis-server
sudo systemctl start redis-server
```

### 6. Start the server

```bash
rails server
```

Your API will be running at `http://localhost:3000`

## API Endpoints

### Rooms

- `GET /api/v1/rooms` - List all rooms
- `POST /api/v1/rooms` - Create a new room
- `GET /api/v1/rooms/:id` - Get a specific room
- `DELETE /api/v1/rooms/:id` - Delete a room

### Messages

- `POST /api/v1/rooms/:room_id/messages` - Send a message to a room

**Message payload example:**
```json
{
  "content": "Hello, world!",
  "username": "JohnDoe"
}
```

If no username is provided, "Anonymous" will be used.

## Response Format

All API responses follow this structure:

```json
{
  "success": true,
  "message": "Success message",
  "data": { ... }
}
```

For errors:
```json
{
  "success": false,
  "message": "Error message",
  "data": { ... }
}
```

## Database Schema

### Rooms

- `id` - Primary key
- `name` - Room name (1-50 characters)
- `created_at` - Timestamp
- `updated_at` - Timestamp

### Messages

- `id` - Primary key
- `room_id` - Foreign key to rooms table
- `content` - Message content (1-500 characters)
- `created_at` - Timestamp
- `updated_at` - Timestamp

## Running Tests

Run the complete test suite:

```bash
bundle exec rspec
```

## Development

### API-only Architecture

This application is built as an API-only Rails application:
- No views or front-end templates
- All responses are in JSON format
- Designed to be consumed by client applications

### Architecture

The application follows a service-oriented architecture:
- Controllers handle HTTP requests and responses
- Services handle business logic
- DTOs (Data Transfer Objects) handle request validation
- Models handle data persistence
- Channels handle real-time communication

## Deployment

### Environment Variables

Make sure to set the following environment variables in production:

- `DATABASE_URL` - Database connection string
- `REDIS_URL` - Redis connection string (if using Redis)
- `RAILS_ENV` - Set to `production`
- `SECRET_KEY_BASE` - Rails secret key

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

[MIT License](LICENSE)

## Support

If you encounter any issues or have questions, please open an issue on the GitHub repository.