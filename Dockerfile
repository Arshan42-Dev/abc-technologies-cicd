# Use official Tomcat image with a JDK base
FROM tomcat:9.0-jdk17

# Remove default ROOT webapp (optional, avoids clutter/conflicts)
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy the WAR file built by Maven/Jenkins into Tomcat's webapps folder
# Renaming to ROOT.war makes the app accessible at http://<host>:8080/ directly
COPY ABCtechnologies-1.0.war /usr/local/tomcat/webapps/ROOT.war

# Expose Tomcat's default port
EXPOSE 8080

# Start Tomcat in the foreground (default CMD in base image already does this,
# but declared explicitly for clarity)
CMD ["catalina.sh", "run"]
