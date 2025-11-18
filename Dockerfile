# Dockerfile (파일명은 그냥 Dockerfile로 저장)
FROM ubuntu:22.04

# 기본 패키지 설치 
RUN apt-get update && apt-get install -y \
    ca-certificates \
    git \
    wget \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# pjreddie 원본 darknet 클론
RUN git clone https://github.com/pjreddie/darknet.git /darknet

WORKDIR /darknet

# CPU-only 빌드 (기본이 GPU=0이므로 그냥 make)
RUN make

# YOLOv3 weights 다운로드 (pjreddie 공식 경로)
RUN wget https://pjreddie.com/media/files/yolov3.weights -O yolov3.weights
RUN wget https://raw.githubusercontent.com/pjreddie/darknet/master/data/scream.jpg
# 엔트리포인트 스크립트 복사
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]