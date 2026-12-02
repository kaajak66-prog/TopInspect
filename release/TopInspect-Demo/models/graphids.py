"""GraphIDS 原版 checkpoint 的 PyG 兼容加载器。

上游 DGL 分支的单跳 E-GraphSAGE 与本项目的 PyG baseline 编码器在参数
形状和计算语义上等价，但 state_dict 键名多一层 ``layers.0``。这里仅做
键名映射，模型参数、阈值和 Transformer 权重均来自作者发布的 checkpoint。

Upstream: https://github.com/lorenzo9uerra/GraphIDS/tree/dgl
License: Apache-2.0（见 third_party/graphids/LICENSE）
"""

import torch

from models.topinspect import TopInspect


class GraphIDS(TopInspect):
    """可直接加载 GraphIDS DGL 分支单跳预训练权重的 PyG 实现。"""

    def __init__(
        self,
        ndim_in,
        edim_in,
        edim_out,
        embed_dim,
        num_heads,
        num_layers,
        window_size=512,
        dropout=0.0,
        ae_dropout=0.0,
        positional_encoding="None",
        agg_type="mean",
        mask_ratio=0.0,
    ):
        super().__init__(
            ndim_in=ndim_in,
            edim_in=edim_in,
            edim_out=edim_out,
            embed_dim=embed_dim,
            num_heads=num_heads,
            num_layers=num_layers,
            window_size=window_size,
            dropout=dropout,
            ae_dropout=ae_dropout,
            positional_encoding=positional_encoding,
            agg_type=agg_type,
            mask_ratio=mask_ratio,
            encoder_type="baseline",
        )

    @staticmethod
    def _convert_dgl_state_dict(state_dict):
        prefix = "encoder.layers.0."
        converted = {}
        for key, value in state_dict.items():
            if key.startswith(prefix):
                key = "encoder." + key[len(prefix) :]
            converted[key] = value
        return converted

    def load_checkpoint(self, path, optimizer=None):
        checkpoint = torch.load(path, map_location="cpu", weights_only=True)
        state_dict = self._convert_dgl_state_dict(checkpoint["model_state_dict"])
        self.load_state_dict(state_dict, strict=True)
        if optimizer and "optimizer_state_dict" in checkpoint:
            optimizer.load_state_dict(checkpoint["optimizer_state_dict"])
        return checkpoint["epoch"], checkpoint["threshold"]
