FROM gcr.io/distroless/java25-debian13:nonroot@sha256:1824306a43ade0e23658a606e8b6bd4422778a5e5d437cfc7c4035dce32396ca AS builder
WORKDIR /home/nonroot
COPY target/uttu-*.jar application.jar
RUN [ "/usr/bin/java", "-Djarmode=tools", "-jar", "application.jar", "extract", "--layers", "--destination", "extracted" ]

FROM gcr.io/distroless/java25-debian13:nonroot@sha256:1824306a43ade0e23658a606e8b6bd4422778a5e5d437cfc7c4035dce32396ca
WORKDIR /deployments
COPY --from=builder --chown=0:0 /home/nonroot/extracted/dependencies/ ./
COPY --from=builder --chown=0:0 /home/nonroot/extracted/spring-boot-loader/ ./
COPY --from=builder --chown=0:0 /home/nonroot/extracted/snapshot-dependencies/ ./
COPY --from=builder --chown=0:0 /home/nonroot/extracted/application/ ./
EXPOSE 8080
ENTRYPOINT [ "/usr/bin/java", "-jar", "application.jar" ]
