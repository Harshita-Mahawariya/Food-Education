# Use the official Ruby base image with a specific version of Ruby
FROM ruby:3.3.6

# Install necessary dependencies in one RUN step to minimize layers and use build cache
RUN apt-get update && apt-get install -y \
    build-essential \
    libpcre3-dev \
    libssl-dev \
    zlib1g-dev \
    curl \
    gnupg2 \
    ca-certificates \
    sudo \
    postgresql-client \
    imagemagick \
    nano \
    tzdata \
    locales \
    locales-all \
    openssh-server \
    libmagickwand-dev \
    cron \
    smbclient \
    --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

# Install Node.js 18.x and Yarn in one step
RUN curl -sL https://deb.nodesource.com/setup_18.x | bash - && \
    curl -sS https://dl.yarnpkg.com/debian/pubkey.gpg | apt-key add - && \
    echo "deb https://dl.yarnpkg.com/debian/ stable main" | tee /etc/apt/sources.list.d/yarn.list && \
    apt-get update && apt-get install -y yarn nodejs --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

# Install Passenger gem and compile Nginx with Passenger
RUN gem install passenger --no-document && \
    passenger-install-nginx-module --auto --languages ruby

# Symlink Nginx binary
RUN ln -s /opt/nginx/sbin/nginx /usr/sbin/nginx

# Verify Nginx installation
RUN nginx -v

# Fix shared mime info issue for mimemagic
RUN curl -sL -o shared-mime-info_1.9-2_amd64.deb http://mirrors.kernel.org/ubuntu/pool/main/s/shared-mime-info/shared-mime-info_1.9-2_amd64.deb && \
    dpkg -P --force-all shared-mime-info && \
    dpkg --install shared-mime-info_1.9-2_amd64.deb && \
    rm shared-mime-info_1.9-2_amd64.deb

# Create app user to avoid running as root
RUN groupadd -r app && useradd -r -g app app

# Set timezone environment variable
ENV TZ=Asia/Tokyo

RUN wget http://archive.ubuntu.com/ubuntu/pool/main/o/openssl/libssl1.1_1.1.0g-2ubuntu4_amd64.deb && \
    dpkg -i libssl1.1_1.1.0g-2ubuntu4_amd64.deb

RUN apt-get update -y && apt-get install -y fontconfig libjpeg-dev libxrender1 xfonts-75dpi xfonts-base libxext6 fonts-ipaexfont

RUN curl -LO https://github.com/wkhtmltopdf/packaging/releases/download/0.12.6.1-2/wkhtmltox_0.12.6.1-2.bullseye_amd64.deb \
&& dpkg -i wkhtmltox_0.12.6.1-2.bullseye_amd64.deb \
&& rm -rf wkhtmltox_0.12.6.1-2.bullseye_amd64.deb

# Install required gems (Ensure Gemfile is copied early to use Docker's cache)
COPY Gemfile Gemfile.lock ./
RUN gem install bundler -v 2.1.4 && \
    bundle config set without 'development test' && \
    bundle install --jobs 4 --retry 3

# Cleanup and finalize
RUN apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
