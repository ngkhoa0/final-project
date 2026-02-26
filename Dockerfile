FROM payara/server-full:6.2024.1-jdk17

COPY dist/*.ear $DEPLOY_DIR

EXPOSE 8080