# ontop-duckdb

A minimal Docker image based on `ontop/ontop:latest` with the DuckDB JDBC driver added.

## What this image contains

- Ontop (from the upstream `ontop/ontop:latest` image)
- DuckDB JDBC driver copied to:
  - `/opt/ontop/jdbc/duckdb_jdbc-1.4.2.0.jar`

## Build

Build the image from this repository:

```bash
docker build -t ontop-duckdb:latest .
```

## Usage

Run Ontop commands with DuckDB JDBC support available in `/opt/ontop/jdbc`.

Example interactive shell:

```bash
docker run --rm -it ontop-duckdb:latest sh
```

Example (replace paths/args with your own Ontop setup):

```bash
docker run --rm -it \
  -v "$PWD":/workspace \
  -w /workspace \
  ontop-duckdb:latest \
  ontop help
```

## Notes

- This image intentionally keeps scope small: Ontop + DuckDB JDBC only.
- Put your Ontop mapping/properties files and DuckDB database file in a mounted volume when running containers.