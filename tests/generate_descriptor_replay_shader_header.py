#!/usr/bin/env python3
import pathlib
import sys

if len(sys.argv) != 4:
    raise SystemExit("usage: generate_descriptor_replay_shader_header.py <input.dxil> <output.h> <symbol>")

input_path = pathlib.Path(sys.argv[1])
output_path = pathlib.Path(sys.argv[2])
symbol = sys.argv[3]
if not symbol.isidentifier():
    raise SystemExit("symbol must be a valid C identifier")

data = input_path.read_bytes()
if not data:
    raise SystemExit("DXIL input is empty")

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
