FROM golang:1.22@sha256:1cf6c45ba39db9fd6db16922041d074a63c935556a05c5ccb62d181034df7f02

RUN apt-get -y update && \
    apt-get -y upgrade && \
    apt-get -y install rpm tar gzip wget zip && \
    apt-get clean all

RUN mkdir /session-manager-plugin
WORKDIR /session-manager-plugin
