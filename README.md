# 「BELC」食育案件 Admin Setup Guide

## Prerequisites
Ensure you have the following installed:
- **Ruby 3.3.6** (Using RVM)
- **Rails 8**
- **PostgreSQL (Version 17.4 and up)**

## RVM & Ruby Setup
- Refer for detailed RVM setup instructions, [click here](https://rvm.io/rvm/install) or [click here](https://www.digitalocean.com/community/tutorials/how-to-install-ruby-on-rails-with-rvm-on-ubuntu-20-04).

## Configure Database for Rails
Refer Sample: `config/database.yml`:
```yaml
default: &default
  adapter: postgresql
  encoding: utf8
  username: "<%= ENV.fetch('DATABASE_USERNAME') %>"
  password: "<%= ENV.fetch('DATABASE_PASSWORD') %>"
  host: "<%= ENV.fetch('DATABASE_HOST') %>"
  port: 5432

development:
  primary:
    <<: *default
    database: "<%= ENV.fetch('DATABASE_NAME') %>"
    migrations_paths: db/migrate
  admin:
    <<: *default
    database: "<%= ENV.fetch('ADMIN_DATABASE_NAME') %>"
    migrations_paths: db/admin_migrate

test:
  primary:
    <<: *default
    database: "<%= ENV.fetch('DATABASE_NAME') + '_test' %>"
    migrations_paths: db/migrate
  admin:
    <<: *default
    database: "<%= ENV.fetch('ADMIN_DATABASE_NAME') + '_test' %>"
    migrations_paths: db/admin_migrate

production:
  primary: &primary_production
    <<: *default
    database: "<%= ENV.fetch('DATABASE_NAME') %>"
    username: "<%= ENV.fetch('DATABASE_USERNAME') %>"
    password: "<%= ENV.fetch('DATABASE_PASSWORD') %>"
    migrations_paths: db/migrate
  admin: &admin_production
    <<: *default
    database: "<%= ENV.fetch('ADMIN_DATABASE_NAME') %>"
    username: "<%= ENV.fetch('DATABASE_USERNAME') %>"
    password: "<%= ENV.fetch('DATABASE_PASSWORD') %>"
    migrations_paths: db/admin_migrate
  cache:
    <<: *primary_production
    database: shokuiku_admin_production_cache
    migrations_paths: db/cache_migrate
  queue:
    <<: *primary_production
    database: shokuiku_admin_production_queue
    migrations_paths: db/queue_migrate
  cable:
    <<: *primary_production
    database: shokuiku_admin_production_cable
    migrations_paths: db/cable_migrate
```

## Environment Configuration
Create a config file: `shokuiku-admin/config/config_env.yml`
```yaml
SECRET_KEY_BASE: 'your_key'
DEVISE_PEPPER_KEY: 'your_key'
OTP_SEC_KEY: 'your_key'
DATABASE_USERNAME: 'your_pg_username'
DATABASE_PASSWORD: 'your_pg_password'
DATABASE_HOST: 'your_db_host'
DATABASE_NAME: 'your_shokuiku_admin_db'
ADMIN_DATABASE_NAME: 'your_belc_master_db'
LOCAL_HOST: 'http://localhost:3000'
TEST_DATABASE_NAME: 'your_test_shokuiku_admin_db'
TEST_ADMIN_DATABASE_NAME: 'your_test_belc_master_db'
```

## Rails Setup
1. Install dependencies:
   ```sh
   bundle install
   ```
2. Setup the database:
   ```sh
   rails db:setup
   ```
3. Run migrations:
   ```sh
   rails db:migrate
   ```
4. Precompile assets:
   ```sh
   rails assets:precompile
   ```
5. Seed the database:
   ```sh
   rails db:seed
   ```
6. Start the Rails server:
   ```sh
   rails s
   ```

## Verify Setup
- Visit: `http://localhost:3000`

### Done! 🎉 Your admin panel is ready to go!