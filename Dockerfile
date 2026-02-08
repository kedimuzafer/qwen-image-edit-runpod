# RunPod Serverless Worker - Qwen-Image-Edit-2509
# Base image: ComfyUI + comfy-cli + comfyui-manager + handler
FROM runpod/worker-comfyui:5.5.1-base

# Step 1: Update ComfyUI core and install Qwen dependencies
RUN cd /comfyui && \
    git fetch origin && \
    git reset --hard origin/master && \
    pip install --upgrade pip && \
    pip install -r requirements.txt && \
    pip install transformers accelerate einops sentencepiece

# Step 2: Download Model 1 - Qwen Image VAE
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/split_files/vae/qwen_image_vae.safetensors \
    --relative-path models/vae \
    --filename qwen_image_vae.safetensors

# Step 3: Download Model 2 - Qwen 2.5 VL 7B Text Encoder (FP8 Scaled)
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/Qwen-Image_ComfyUI/resolve/main/split_files/text_encoders/qwen_2.5_vl_7b_fp8_scaled.safetensors \
    --relative-path models/text_encoders \
    --filename qwen_2.5_vl_7b_fp8_scaled.safetensors

# Step 4: Download Model 3 - Qwen Image Edit 2509 Diffusion Model (FP8)
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/Qwen-Image-Edit_ComfyUI/resolve/main/split_files/diffusion_models/qwen_image_edit_2509_fp8_e4m3fn.safetensors \
    --relative-path models/diffusion_models \
    --filename qwen_image_edit_2509_fp8_e4m3fn.safetensors

# Step 5: Download Model 4 - Qwen-Image-Edit-2509 Lightning LoRA (4-Step)
RUN comfy model download \
    --url https://huggingface.co/lightx2v/Qwen-Image-Lightning/resolve/main/Qwen-Image-Edit-2509/Qwen-Image-Edit-2509-Lightning-4steps-V1.0-bf16.safetensors \
    --relative-path models/loras \
    --filename Qwen-Image-Edit-2509-Lightning-4steps-V1.0-bf16.safetensors

# (Optional) Copy your API workflow as default
# COPY qwen-edit-api.json /comfyui/workflows/default.json

# The handler is included in the base image and will auto-process API requests
