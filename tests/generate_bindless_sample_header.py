#!/usr/bin/env python3
import pathlib
import sys

if len(sys.argv) != 3:
    raise SystemExit("usage: generate_bindless_sample_header.py <input.dxil> <output.h>")

input_path = pathlib.Path(sys.argv[1])
output_path = pathlib.Path(sys.argv[2])
data = input_path.read_bytes()
if not data:
    raise SystemExit("DXIL input is empty")

lines = [
    "static const BYTE bindless_heap_sm66_sample_code_dxil[] =",
    "{",
]
for offset in range(0, len(data), 16):
    chunk = data[offset:offset + 16]
    lines.append("    " + ", ".join("0x%02x" % value for value in chunk) + ",")
lines.extend([
    "};",
    "static const D3D12_SHADER_BYTECODE bindless_heap_sm66_sample_dxil =",
    "    { bindless_heap_sm66_sample_code_dxil, sizeof(bindless_heap_sm66_sample_code_dxil) };",
    "",
])
output_path.parent.mkdir(parents=True, exist_ok=True)
output_path.write_text("\n".join(lines), encoding="utf-8")
