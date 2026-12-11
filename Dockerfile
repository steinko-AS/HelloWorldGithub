FROM eclipse-temurin:27-jdk AS build
WORKDIR /workspace
COPY . .
RUN ./gradlew --no-daemon :app:installDist

FROM eclipse-temurin:27-jre
COPY --from=build /workspace/app/build/install/app /app
ENTRYPOINT ["/app/bin/app"]