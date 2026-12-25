# Build from the repository root:
#   docker build -f backend/Dockerfile -t library-server .
#   docker run -p 8080:8080 library-server
FROM dart:stable AS build
WORKDIR /app
COPY backend/ backend/
COPY lib/util/api/mock/ lib/util/api/mock/
WORKDIR /app/backend
RUN dart pub get && dart compile exe bin/server.dart -o /app/server

FROM scratch
COPY --from=build /runtime/ /
COPY --from=build /app/server /app/server
EXPOSE 8080
CMD ["/app/server"]
