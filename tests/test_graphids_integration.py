from pathlib import Path

import pandas as pd

from server import config, inference


def test_original_graphids_checkpoint_loads_strictly():
    checkpoint = Path(config.GRAPHIDS_ORIGINAL_CHECKPOINT)
    assert checkpoint.exists()
    assert checkpoint.stat().st_size == 7_135_200

    model, threshold = inference.load_graphids_model()
    assert model.training is False
    assert threshold == 0.001148045645095408


def test_original_graphids_scores_uploaded_netflow_rows():
    df = pd.read_csv(
        Path(config.DATA_DIR) / "NF-UNSW-NB15-v3-test-split.csv",
        nrows=1024,
    )
    model, threshold = inference.load_graphids_model()
    result = inference.run_inference(df, model, threshold)

    assert len(result["scores"]) == len(df)
    assert len(result["preds"]) == len(df)
    assert result["threshold"] == threshold
