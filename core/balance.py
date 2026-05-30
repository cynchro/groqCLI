from pathlib import Path
from typing import Dict

_REF_FILE = Path.home() / ".config" / "groq" / "balance_ref.json"


def fetch(api_key: str) -> Dict:
    # Groq no expone endpoint de balance — retornamos estructura vacía compatible
    return {"is_available": True, "balance_info": []}


def get_ref() -> Dict:
    return {}


def save_ref(ref: Dict):
    pass
