# Qwen-Image-Edit-2509 RunPod Serverless

This repository contains the configuration for deploying **Qwen-Image-Edit-2509** as a serverless worker on RunPod using ComfyUI.

## Features
- **Model:** Qwen-Image-Edit-2509 (20B parameters)
- **Optimization:** FP8 quantization for efficient VRAM usage.
- **Speed:** Lightning LoRA (4-step) integration for sub-5 second generations.
- **Workflow:** Supports Multi-Image editing (up to 3 input images).

## Structure
- `Dockerfile`: Based on `runpod/worker-comfyui`, installs all Qwen dependencies and auto-downloads models.
- `test-request.json`: Example API payload for testing the worker.
- `image_qwen_image_edit_2509-api.json`: The native ComfyUI API workflow.

## Deployment
1. Build and push the Docker image to your registry.
2. Create a RunPod Serverless Endpoint using the image.
3. Recommended GPU: RTX 4090 or A6000.

## Disclaimer
Model weights are downloaded from Hugging Face during build. Ensure you have enough disk space.
