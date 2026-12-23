#!/bin/bash
VERSION="1.0.0"
docker build -t ydk-osscad-dev:${VERSION} .
docker tag ydk-osscad-dev:${VERSION} ydk-osscad-dev:latest