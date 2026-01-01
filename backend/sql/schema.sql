-- PostgreSQL schema for SheConnect (MVP)
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  email TEXT UNIQUE NOT NULL,
  full_name TEXT,
  hashed_password TEXT NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  role TEXT DEFAULT 'user'
);

CREATE TABLE experts (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
  bio TEXT,
  skills TEXT,
  hourly_rate NUMERIC,
  verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE services (
  id SERIAL PRIMARY KEY,
  expert_id INTEGER REFERENCES experts(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  duration_minutes INTEGER DEFAULT 60
);

CREATE TABLE sessions (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),
  expert_id INTEGER REFERENCES experts(id),
  service_id INTEGER REFERENCES services(id),
  start_time TIMESTAMP NOT NULL,
  end_time TIMESTAMP,
  mode TEXT DEFAULT 'online',
  status TEXT DEFAULT 'requested'
);

CREATE TABLE payments (
  id SERIAL PRIMARY KEY,
  session_id INTEGER REFERENCES sessions(id),
  amount NUMERIC NOT NULL,
  currency TEXT DEFAULT 'INR',
  status TEXT DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE reviews (
  id SERIAL PRIMARY KEY,
  session_id INTEGER REFERENCES sessions(id),
  reviewer_id INTEGER REFERENCES users(id),
  rating INTEGER NOT NULL,
  comment TEXT,
  created_at TIMESTAMP DEFAULT now()
);
