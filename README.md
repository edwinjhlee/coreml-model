# Core ML Models for macOS

> macOS/iOS 本地运行的 Core ML 模型集合。

## 快速开始

```python
import coremltools as ct

# 下载模型
model = ct.models.MLModel('yolov8n-detection.mlpackage')

# 推理
result = model.predict({'image': image})
```

## 模型列表

### 1. 物体检测

| 模型 | 用途 | 大小 | 精度 |
|---|---|---|---|
| **yolov8n-detection** | 实时物体检测（COCO 80类） | 5.5MB | 37.3 mAP |

**使用场景**：
- 发票关键区域检测
- 商品识别
- 文档扫描

```python
from ultralytics import YOLO
model = YOLO('yolov8n-detection.mlpackage')
results = model.predict(image)
```

### 2. 图像分类

| 模型 | 用途 | 大小 | Top-1 精度 |
|---|---|---|---|
| **efficientnet-b0** | 轻量分类 | 9.1MB | 77.1% |
| **efficientnet-b1** | 平衡 | 14MB | 79.2% |
| **efficientnet-v2-s** | 高精度 | 38MB | 82.1% |
| **efficientnet-v2-m** | 最高精度 | 94MB | 85.3% |
| **mobilenet-v3-small** | 超轻量 | 4.3MB | 67.7% |
| **mobilenet-v3-large** | 轻量 | 9.4MB | 75.2% |
| **resnet18** | 基础 | 20MB | 69.8% |
| **resnet50** | 标准 | 44MB | 76.2% |
| **resnet101** | 高精度 | 77MB | 77.4% |
| **squeezenet1-1** | 超轻量 | 2.1MB | 58.2% |
| **shufflenet-v2-x0_5** | 超轻量 | 2.4MB | 60.4% |
| **shufflenet-v2-x1_0** | 轻量 | 4.0MB | 68.5% |
| **googlenet** | 标准 | 11MB | 69.8% |
| **inception-v3** | 高精度 | 42MB | 77.9% |
| **vgg16** | 高精度 | 236MB | 73.0% |
| **vgg19** | 最高精度 | 252MB | 74.5% |
| **alexnet** | 历史 | 107MB | 57.2% |
| **densenet121** | 高精度 | 14MB | 74.6% |
| **densenet201** | 最高精度 | 36MB | 76.9% |

**使用场景**：
- 图像分类
- 特征提取
- 图像相似度搜索

```python
import coremltools as ct
model = ct.models.MLModel('resnet50-classification.mlpackage')
result = model.predict({'input': image})
```

### 模型选择指南

| 场景 | 推荐模型 |
|---|---|
| 实时检测 | yolov8n-detection |
| 轻量分类（<10MB） | mobilenet-v3-small, squeezenet1-1 |
| 平衡（10-50MB） | efficientnet-b0, resnet50 |
| 高精度（>50MB） | efficientnet-v2-m, vgg19 |

### 硬件要求

| 模型 | Mac | iPhone |
|---|---|---|
| yolov8n | M1+ | iPhone 11+ |
| efficientnet-b0 | M1+ | iPhone 11+ |
| vgg19 | M1 Pro+ | iPad Pro+ |

## 索引文件

所有模型的元数据见 `index.tsv`：

```
name	capability	original_model	original_size_mb	compressed_size_mb	precision	license	dataset	classes	input_shape
```

## License

- torchvision models: Apache-2.0
- yolov8n: AGPL-3.0

详见各模型 LICENSE 文件。

## 更新日志

- 2026-06-27: 初始版本，21 个模型