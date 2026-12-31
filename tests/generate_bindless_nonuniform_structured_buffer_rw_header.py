#!/usr/bin/env python3
import pathlib
import sys

if len(sys.argv) != 3:
    raise SystemExit("usage: generate_bindless_nonuniform_structured_buffer_rw_header.py <input.dxil> <output.h>")

input_path = pathlib.Path(sys.argv[1])
output_path = pathlib.Path(sys.argv[2])
data = input_path.read_bytes()
if not data:
    raise SystemExit("DXIL input is empty")

symbol = "bindless_heap_sm66_nonuniform_structured_buffer_rw"
lines = [
    "static const BYTE %s_code_dxil[] =" % symbol,
    "{",
]
for offset in range(0, len(data), 16):
    chunk = data[offset:offset + 16]
    lines.append("    " + ", ".join("0x%02x" % value for value in chunk) + ",")
lines.extend([
    "};",
    "static const D3D12_SHADER_BYTECODE %s_dxil =" % symbol,
    "    { %s_code_dxil, sizeof(%s_code_dxil) };" % (symbol, symbol),
    "",
])
output_path.parent.mkdir(parents=True, exist_ok=True)
output_path.write_text("\n".join(lines), encoding="utf-8")
