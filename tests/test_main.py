import sys
import os

# Add src to path
sys.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(__file__), '../src')))

from src.main import main

def test_main():
    # Simple check if main runs without error
    # Since it just prints, we can check if it returns None (success)
    assert main() is None
