# HungryHub Restaurant Menu Management API

## Overview

This project is a RESTful API for managing restaurants and their menu items.
It is built as part of a take-home assignment for HungryHub.

The API supports:

* Managing restaurants
* Managing menu items under each restaurant
* Filtering and searching menu items
* Pagination for large datasets
* Simple API key authentication

---

## Tech Stack

* Ruby on Rails (API mode)
* MySQL
* ActiveRecord
* Kaminari (pagination)

---

## Setup Instructions

### 1. Clone Repository

```bash
git clone https://github.com/ponco-triyanto/hungryhub_api.git
cd hungryhub_api
```

---

### 2. Install Dependencies

```bash
bundle install
```

---

### 3. Setup Database

```bash
rails db:create
rails db:migrate
rails db:seed
```

---

### 4. Run Server

```bash
rails s
```

Server runs at:

```
http://localhost:3000
```

---

## Authentication

This API uses a simple API key authentication via request headers.

```
X-API-KEY: hungryhub12345
```

> Note: For simplicity in this assignment, the API key is stored in `.env` and included in the repository.

---

## API Endpoints

### Restaurants

#### Get all restaurants

```
GET /restaurants
```

#### Get restaurant detail (includes menu items)

```
GET /restaurants/:id
```

#### Create restaurant

```
POST /restaurants
```

#### Update restaurant

```
PUT /restaurants/:id
```

#### Delete restaurant

```
DELETE /restaurants/:id
```

---

### Menu Items

#### Get menu items by restaurant

```
GET /restaurants/:id/menu_items
```

#### Filter by category

```
GET /restaurants/:id/menu_items?category=main
```

#### Search by name

```
GET /restaurants/:id/menu_items?search=sushi
```

#### Pagination

```
GET /restaurants/:id/menu_items?page=1
```

#### Create menu item

```
POST /restaurants/:id/menu_items
```

#### Update menu item

```
PUT /menu_items/:id
```

#### Delete menu item

```
DELETE /menu_items/:id
```

---

## Features Implemented

### Core Requirements

* RESTful API design
* Proper HTTP status codes (200, 201, 404, 422)
* Input validation with meaningful error messages
* Database relationships (Restaurant has many MenuItems)
* Seed data (2 restaurants, 5 menu items each)

### Additional Features (Nice-to-Have)

* Pagination using Kaminari
* Search menu items by name
* Filter menu items by category
* Simple API key authentication

---

## Example Request

### Create Restaurant

```bash
curl -X POST http://localhost:3000/restaurants \
-H "Content-Type: application/json" \
-H "X-API-KEY: hungryhub12345" \
-d '{"restaurant":{"name":"Test Restaurant","address":"Jakarta"}}'
```

---

## Design Decisions

* Used nested routes for menu items under restaurants
* Applied ActiveRecord associations for clean relationship handling
* Implemented model-level validations for data integrity
* Added pagination and filtering to improve API usability
* Used simple API key authentication for demonstration purposes

---

## Future Improvements

* Add full authentication system (JWT / OAuth)
* Add test coverage (RSpec)
* Add Docker support
* Deploy to cloud service (Render / Fly.io)

---

## Notes

This project focuses on simplicity, clarity, and maintainability while covering all required features and selected enhancements.
