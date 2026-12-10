FROM mysql:8.4

# The official MySQL entrypoint runs these files (alphabetical order) only
# when the data directory is empty.
COPY 01-schema.sql /docker-entrypoint-initdb.d/01-schema.sql
COPY 02-seed.sql /docker-entrypoint-initdb.d/02-seed.sql
