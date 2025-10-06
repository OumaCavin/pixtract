@echo off
call ..\env\Scripts\activate
pixtract "data\video.mp4" -o "output_frames" -s 50 -d 0.98 -v
