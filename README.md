# 📋 Notice Board — Rails Full-Stack Assessment

A lightweight public notice board where anyone can post and read short announcements. No authentication required.

## Prerequisites

- Ruby 3.2+
- PostgreSQL 16+
- Bundler

## Setup

```bash
git clone <your-repo-url>
cd notice_board
bundle install
rails db:create db:migrate db:seed
rails server
```

Visit `http://127.0.0.1:3000`

## Run Tests

```bash
rails test
```

## Features

- List all notices (pinned first, then newest)
- Filter notices by category using dropdown
- Post a new notice (title, body, author, category)
- View a single notice
- Delete a notice
- Character counter on the body field
- Flash messages for success and error

## Business Rules

- Title is required, max 100 characters
- Body is required, max 500 characters
- Author name is required
- Category must be one of: General, Event, Job, Other
- Pinned notices always appear before unpinned ones

## AI Usage Log

- Used Claude to scaffold the Notice model, migration, and validations
- Used Claude to generate the Bootstrap card layout for the notice index view
- Used Claude to write the model validation and scope tests
- Used Claude to structure the seeds file with realistic sample data
- Used Claude to set up the README template and overall project structure