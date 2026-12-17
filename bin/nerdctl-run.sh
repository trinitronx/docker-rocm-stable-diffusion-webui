#!/bin/sh
nerdctl run -t --net=host -p 7860:7860/tcp --cap-add=sys_ptrace --security-opt seccomp=unconfined \
           -d --device=/dev/kfd --device=/dev/dri --group-add video \
           -v $(pwd)/data:/data:rw -e HF_TOKEN \
           --mount 'type=volume,src=hf-model-cache,dst=/var/lib/jenkins/.cache/huggingface/hub' \
           --stop-signal SIGKILL \
           --ipc=host --shm-size 8g trinitronx/rocm-stable-diffusion-webui:latest
