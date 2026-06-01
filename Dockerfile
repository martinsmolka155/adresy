# syntax=docker/dockerfile:1
# check=error=true

# Production Dockerfile for Adresy 2 (Rails 8, Ruby 3.3.5, MySQL)
# Build: docker build -t adresy2 .
# Run via Kamal: kamal deploy

ARG RUBY_VERSION=3.3.5
FROM docker.io/library/ruby:$RUBY_VERSION-slim AS base

# Rails app lives here
WORKDIR /rails

# Install base packages needed at runtime
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      curl \
      default-mysql-client \
      libvips \
      && rm -rf /var/lib/apt/lists /var/cache/apt/archives

# Set production environment
ENV RAILS_ENV="production" \
    BUNDLE_DEPLOYMENT="1" \
    BUNDLE_PATH="/usr/local/bundle" \
    BUNDLE_WITHOUT="development:test"

# Build stage — throw-away, reduces final image size
FROM base AS build

# Packages needed to compile native gems (mysql2, nokogiri, etc.)
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      build-essential \
      default-libmysqlclient-dev \
      git \
      libyaml-dev \
      pkg-config \
      nodejs \
      && rm -rf /var/lib/apt/lists /var/cache/apt/archives

# Install bundler matching Gemfile.lock BUNDLED WITH
RUN gem install bundler -v '4.0.10'

COPY Gemfile Gemfile.lock ./
RUN bundle install && \
    rm -rf ~/.bundle/ "${BUNDLE_PATH}"/ruby/*/cache "${BUNDLE_PATH}"/ruby/*/bundler/gems/*/.git && \
    bundle exec bootsnap precompile --gemfile

# Copy application code
COPY . .

# Precompile bootsnap code for faster boot
RUN bundle exec bootsnap precompile app/ lib/

# Precompile assets without requiring runtime secrets
RUN SECRET_KEY_BASE_DUMMY=1 ./bin/rails assets:precompile

# Final production image
FROM base

# Install bundler in final stage as well
RUN gem install bundler -v '4.0.10'

# Copy built gems and application from build stage
COPY --from=build "${BUNDLE_PATH}" "${BUNDLE_PATH}"
COPY --from=build /rails /rails

# Run as non-root rails user
RUN groupadd --system --gid 1000 rails && \
    useradd rails --uid 1000 --gid 1000 --create-home --shell /bin/bash && \
    mkdir -p db log storage tmp data/aktualizace/historie && \
    chown -R rails:rails db log storage tmp data
USER 1000:1000

# Entrypoint runs db:prepare before server start
ENTRYPOINT ["/rails/bin/docker-entrypoint"]

# Health check — Rails 8 provides /up via ActiveRecord by default
HEALTHCHECK --interval=10s --timeout=5s --start-period=30s --retries=5 \
  CMD curl -f http://localhost:3000/up || exit 1

EXPOSE 3000
CMD ["./bin/rails", "server"]
