# CoreML 模型转换结果

> 日期: 2026-06-27
> 转换工具: coremltools 9.0 + ultralytics 8.4.79
> 硬件: Apple M3 Max 128GB

## 转换汇总

| # | 模型 | 能力 | 原始 | ZIP | XZ |
|---|---|---|---|---|
| 1 | yolov8n | 物体检测 (COCO 80类) | 6.2M | 5.6M | 5.5M |
| 2 | mobilenet-v3-small | 图像分类 | 9.8M | 4.5M | 4.3M |
| 3 | mobilenet-v3-large | 图像分类 | 21M | 9.7M | 9.4M |
| 4 | resnet18 | 图像分类 | 45M | 21M | 20M |
| 5 | resnet34 | 图像分类 | 83M | 38M | 37M |
| 6 | resnet50 | 图像分类 | 98M | 45M | 44M |
| 7 | resnet101 | 图像分类 | 170M | 79M | 77M |
| 8 | efficientnet-b0 | 图像分类 | 20M | 9.3M | 9.1M |
| 9 | efficientnet-b1 | 图像分类 | 30M | 14M | - |
| 10 | efficientnet-v2-s | 图像分类 | 83M | 38M | - |
| 11 | efficientnet-v2-m | 图像分类 | 208M | 94M | - |
| 12 | squeezenet1-1 | 图像分类 | 4.7M | 2.2M | 2.1M |
| 13 | shufflenet-v2-x0_5 | 图像分类 | 5.4M | 2.4M | - |
| 14 | shufflenet-v2-x1_0 | 图像分类 | 8.9M | 4.0M | - |
| 15 | googlenet | 图像分类 | 25M | 12M | - |
| 16 | inception-v3 | 图像分类 | 104M | 42M | - |
| 17 | vgg16 | 图像分类 | 528M | 243M | 236M |
| 18 | vgg19 | 图像分类 | 548M | 252M | - |
| 19 | alexnet | 图像分类 | 233M | 107M | - |
| 20 | densenet121 | 图像分类 | 31M | 14M | - |
| 21 | densenet201 | 图像分类 | 78M | 36M | - |

**总计：21 个模型，原始 1.9 GB → ZIP 879 MB**

## XZ vs ZIP 对比

| 模型 | ZIP | XZ | 节省 |
|---|---|---|---|
| yolov8n | 5.6M | 5.5M | ~2% |
| mobilenet-v3-small | 4.5M | 4.3M | ~4% |
| resnet18 | 21M | 20M | ~5% |
| resnet50 | 45M | 44M | ~2% |

**结论**：XZ 节省很少（2-5%），因为 CoreML 模型本身已经是压缩格式。建议继续用 ZIP。

## 文件列表

```
yolov8n.mlpackage.zip
mobilenet-v3-small.mlpackage.zip
mobilenet-v3-large.mlpackage.zip
resnet18.mlpackage.zip
resnet34.mlpackage.zip
resnet50.mlpackage.zip
resnet101.mlpackage.zip
efficientnet-b0.mlpackage.zip
efficientnet-b1.mlpackage.zip
efficientnet-v2-s.mlpackage.zip
efficientnet-v2-m.mlpackage.zip
squeezenet1-1.mlpackage.zip
shufflenet-v2-x0_5.mlpackage.zip
shufflenet-v2-x1_0.mlpackage.zip
googlenet.mlpackage.zip
inception-v3.mlpackage.zip
vgg16.mlpackage.zip
vgg19.mlpackage.zip
alexnet.mlpackage.zip
densenet121.mlpackage.zip
densenet201.mlpackage.zip
```

## 转换脚本

转换脚本示例见 `yolov8n-convert.py`。

## 待转换模型

- YAMNet（音频分类）
- ECAPA-TDNN（说话人嵌入）
- FaceNet（人脸嵌入）