FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    wget \
    sed

WORKDIR /app

RUN git clone https://github.com/pjreddie/darknet

WORKDIR /app/darknet

RUN sed -i 's/GPU=1/GPU=0/' Makefile
RUN sed -i 's/CUDNN=1/CUDNN=0/' Makefile
RUN sed -i 's/OPENCV=1/OPENCV=0/' Makefile

RUN make

RUN wget https://data.pjreddie.com/files/yolov3.weights

ENTRYPOINT ["/bin/sh", "-c", "wget -q -O input.jpg $1 && ./darknet detector test cfg/coco.data cfg/yolov3.cfg yolov3.weights input.jpg", "yolo-script"]