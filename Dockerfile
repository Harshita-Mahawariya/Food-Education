# ARG AWS_ACCOUNT_ID
# ARG AWS_ENV
# FROM ${AWS_ACCOUNT_ID}.dkr.ecr.ap-northeast-1.amazonaws.com/vb-preorder-${AWS_ENV}-admin-base-image-ecr:latest
FROM shokuiku_admin_base_image:latest
ENV RAILS_ENV production
CMD ["/sbin/my_init"]

EXPOSE 80

# Using Nginx and Passenger
RUN mkdir -p /var/run/passenger-instreg \
    && chmod 755 /var/run/passenger-instreg
ADD /docker/web/production_webapp.conf /opt/nginx/conf/nginx.conf
ADD /docker/web/mime.types /opt/nginx/mime.types
RUN gem install bundler -v 2.1.4

WORKDIR /home/app/shokuiku_admin
COPY --chown=app:app . .
COPY Gemfile Gemfile.lock ./
RUN bash -lc 'cd .'
RUN bundle config --local without 'development test'
RUN bundle install --jobs 4

RUN bundle exec bootsnap precompile --gemfile app/ lib/

# Set Dummy database configuration at the time of asset precompile
ENV DATABASE_USERNAME=''
ENV DATABASE_PASSWORD=''
ENV DATABASE_HOST=''
ENV DATABASE_NAME=''
ENV PRIMARY_KEY=''
ENV DETERMINISTIC_KEY=''
ENV KEY_DERIVATION_SALT=''
ENV DEVISE_SEC_KEY=''
ENV DEVISE_PEPPER_KEY=''
ENV OTP_SEC_KEY=''

RUN bundle exec rails assets:precompile 'environment=production'

# Clean up APT when done.
RUN chmod -R go+w ./tmp
RUN apt-get clean

# Check Nginx configuration for errors
RUN nginx -t

# Start Nginx when the container starts
CMD ["nginx", "-g", "daemon off;"]

# Docker is handle Log and send it to cloudwatch - START
ENV RAILS_LOG_TO_STDOUT enabled
# ENV RAILS_SERVE_STATIC_FILES enabled
# Docker is handle Log and send it to cloudwatch - END
