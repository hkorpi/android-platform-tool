FROM debian:stable-slim
ARG uid
ARG gid

# create container user
# replace uid/gid with your user / group id
RUN groupadd -g ${gid} developer && \
    useradd developer -u ${uid} -g ${gid} -m -s /bin/bash

RUN apt-get update && apt-get install -y curl unzip && \
    cd /home/developer && \
    curl "https://dl.google.com/android/repository/platform-tools-latest-linux.zip" -o "platform-tools.zip" && \
    unzip platform-tools.zip && \
    curl "https://developer.samsung.com/remotetestlab/webclient/assets/linux/rdb.zip" -o "rdb.zip" && \
    unzip rdb.zip

WORKDIR /home/developer
USER developer
ENV PATH="$PATH:/home/developer/platform-tools"