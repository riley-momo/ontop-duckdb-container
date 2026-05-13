FROM ontop/ontop:latest

# Copy the DuckDB JDBC driver into the image
COPY jdbc/*.jar /opt/ontop/jdbc/

WORKDIR /opt/ontop

