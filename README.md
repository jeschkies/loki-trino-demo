# Loki Trino Connector Demo

This is a simpler demo of connecting Trino with Loki and PostgreSQL.

A demo Rails application supports multiple users with todos. The todos can be
created, listed and toggled to mark them as complete or not.

The connector reads logs from the app ingested into Loki and joins them with the
user table.

## Demo Todo App


The app has a simple API. Users are authenticated by their ID passed in the
`X-Scope-OrgID` header.

*list*
```
curl -vG -H "X-Scope-OrgID: 1" "http://localhost:3000/api/v1/todos"
```

*toggle*
```
curl -vG --request PATCH -H "X-Scope-OrgID: 1" "http://localhost:3000/api/v1/todos/1"
```


Run the app, Loki, Trino and Postges.

```
RAILS_MASTER_KEY="$(cat config/master.key)" docker compose up --build
```
