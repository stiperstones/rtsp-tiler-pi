#!/bin/bash
export DISPLAY=:0

# RTSP Feeds
URLS=(
  "rtsp://192.168.66.178:49976/ee0ec66df5071130"
  "rtsp://192.168.66.178:56432/1361ac6a05d608a5"
  "rtsp://192.168.66.178:49666/7cadc7420c7e7bea"
  "rtsp://192.168.66.178:50156/e1b69566232a886a"
  "rtsp://192.168.66.178:53849/5f39619843689f3b"
)

INPUTS=""
for url in "${URLS[@]}"; do
  INPUTS+="-rtsp_transport tcp -i $url "
done

# Run ffmpeg with xstack
eval ffmpeg $INPUTS \
-f lavfi -i color=c=black:s=320x180:d=3600:r=25 \
-filter_complex "\
[0:v]scale=320:180[v0]; \
[1:v]scale=320:180[v1]; \
[2:v]scale=320:180[v2]; \
[3:v]scale=320:180[v3]; \
[4:v]scale=320:180[v4]; \
[5:v]scale=320:180[black]; \
[v0][v1][v2][v3][v4][black]xstack=inputs=6:layout=0_0|320_0|640_0|0_180|320_180|640_180[out]" \
-map "[out]" -f nut - | ffplay -window_title "RTSP Grid" -

