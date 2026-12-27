#!/usr/bin/env python3
"""Run every exact/random control used in the m5 report."""
import verify_linear_models
import verify_gadget_control


def main():
    print("=== linear finite-field controls ===")
    verify_linear_models.main()
    print("=== rational fixed-gadget controls ===")
    verify_gadget_control.main()


if __name__ == "__main__":
    main()
