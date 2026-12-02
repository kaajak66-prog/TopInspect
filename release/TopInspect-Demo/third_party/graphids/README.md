# GraphIDS upstream materials

This directory preserves the provenance and license of the original GraphIDS
model integrated into TopInspect.

- Upstream repository: https://github.com/lorenzo9uerra/GraphIDS
- Source branch: `dgl`
- Source commit: `bd874661ead55a320b91c0151b2eb496e4a2ee9b`
- Pretrained model: `pretrained/GraphIDS_NF-UNSW-NB15-v3.ckpt`
- Local checkpoint: `checkpoints/GraphIDS_NF-UNSW-NB15-v3_original.ckpt`
- Checkpoint SHA-256: `4404c9d764fe5c862c5c2847d01648f6554e8b862a254644994e508323253e2f`
- License: Apache License 2.0

`GraphIDS_dgl.py` is the unmodified upstream DGL model definition kept for
reference. The running application uses `models/graphids.py`, a PyTorch
Geometric compatibility loader. It maps the single-hop DGL state key prefix
`encoder.layers.0.*` to the equivalent PyG prefix `encoder.*`; weights and the
saved anomaly threshold remain unchanged.

The upstream scaler is stored as
`data/pyg_graph_data/NF-UNSW-NB15-v3/scaler_graphids_original.pkl`. Its learned
49-feature scaling arrays are numerically identical to the scaler already used
by TopInspect.
