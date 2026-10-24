"""Export production wire schemas using FastAPI/Pydantic; no test/checker runner."""

import argparse
import json
from pathlib import Path

from pydantic.json_schema import models_json_schema

from .models import ApiError, UploadCommand, UploadResponse


def contract_schemas() -> dict:
    _, schema = models_json_schema(
        [(model, "validation") for model in (UploadCommand, UploadResponse, ApiError)],
        ref_template="#/components/schemas/{model}",
    )
    return schema["$defs"]


def write_exports(root: Path) -> None:
    from pickle_referee.main import app

    def write(relative: str, value: dict) -> None:
        path = root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes((json.dumps(value, ensure_ascii=False, sort_keys=True,
                                    indent=2) + "\n").encode("utf-8"))

    write("contracts/api/openapi.json", app.openapi())
    schemas = contract_schemas()
    write("contracts/events/v1.schema.json", {
        "$schema": "https://json-schema.org/draft/2020-12/schema",
        "$id": "urn:pick-referee:contracts:upload:v1",
        "$ref": "#/components/schemas/UploadCommand",
        "components": {"schemas": schemas},
    })


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output-root", type=Path, required=True)
    write_exports(parser.parse_args().output_root)
