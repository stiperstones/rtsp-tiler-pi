#!/bin/bash

# GStreamer pipeline viewer using 5 RTSP sources, 1920x1080 tiled
gst-launch-1.0 \
compositor name=comp background=black ! videoconvert ! videoscale ! autovideosink \
rtspsrc location=rtsp://192.168.66.178:49976/ee0ec66df5071130 latency=0 ! decodebin ! videoscale ! video/x-raw,width=640,height=360 ! comp. \
rtspsrc location=rtsp://192.168.66.178:56432/1361ac6a05d608a5 latency=0 ! decodebin ! videoscale ! video/x-raw,width=640,height=360 ! comp. \
rtspsrc location=rtsp://192.168.66.178:49666/7cadc7420c7e7bea latency=0 ! decodebin ! videoscale ! video/x-raw,width=640,height=360 ! comp. \
rtspsrc location=rtsp://192.168.66.178:50156/e1b69566232a886a latency=0 ! decodebin ! videoscale ! video/x-raw,width=640,height=360 ! comp. \
rtspsrc location=rtsp://192.168.66.178:53849/5f39619843689f3b latency=0 ! decodebin ! videoscale ! video/x-raw,width=640,height=360 ! comp.

