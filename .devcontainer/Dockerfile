# Make sure RUBY_VERSION matches the Ruby version in .ruby-version
ARG RUBY_VERSION=4.0.2
FROM ruby:$RUBY_VERSION

# Ensure binding is always 0.0.0.0
# Binds the server to all IP addresses of the container, so it can be accessed from outside the container.
ENV BINDING="0.0.0.0"
WORKDIR /worspaces/inacio_online

RUN gem install bundle

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY ./ .
