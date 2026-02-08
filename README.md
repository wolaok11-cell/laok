# laok

## SAM2 环境安装

> 说明：以下为 CPU 安装示例。如需 CUDA，请改用对应的 PyTorch CUDA 轮子。

### 一键安装

```bash
bash scripts/install_sam2.sh
```

### 手动安装

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip wheel
python -m pip install torch torchvision --index-url https://download.pytorch.org/whl/cpu
python -m pip install -r requirements.txt
```

### 验证

```bash
python -c "import torch, sam2; print('torch', torch.__version__)"
```
