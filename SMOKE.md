# Toolchain smoke test

Tool: da65 V2.18 (cc65, Termux aarch64) -- same as z2-disasm.

Fixed-bank vectors, both variants (end of prg7):
- NMI   F91A
- RESET FFDA
- IRQ   FA1F

First rebuilds 2026-11-30 (unseeded pipeline, no tentries):
- base: 8/8 PARITY-OK + ROM-PARITY-OK (262160B, sha1 ca513f84...9c)
- redux: 8/8 PARITY-OK + ROM-PARITY-OK (262160B, sha1 c39b7239...64)
- discovery: b0 0.0% b1 0.0% b2 0.0% (data banks, no harvest entries)
  b3 2.9% b4 13.8% b5 4.2% b6 4.3% b7 54.9%; redux identical shape.
- vectors identical across variants; PRG differs 4 bytes (b0 1 + b7 3),
  CHR identical (no gfx change).
- static survey: ind-jmp=0 in all banks both variants (computed
  dispatch lives in undiscovered code or uses RTS trampolines --
  fixed-bank helpers + RTS discipline expected).
- mapper writes: b7=10 static (STA BFFF/DFxx serial idiom); tracer
  confirms MMC1 (1749 switches in 300f boot, banks 1/3/4/5/6).

Conclusion: dumps genuine, da65+ca65/ld65 chain usable (full ROM
rebuilds byte-identical via make for both variants). MMC1, no SRAM.

## Seeded rebuilds 2026-11-30 (tentries landed)

Base: b0-2 0.0 pct, b3 5.7 pct (931B), b4 13.8 pct (2254B), b5 4.2 pct (695B), b6 4.3 pct (703B), b7 56.5 pct (9253B); 9/9 PARITY-OK + ROM-PARITY-OK (sha1 ca513f84...9c). Redux: same tentries (tentries-ng-redux/ mirrors tentries/, addresses identical since the 4-byte diff moves no code), seeded b7 56.5 pct identical to base; 9/9 PARITY-OK + ROM-PARITY-OK (sha1 c39b7239...64). Tentries: prg3 80F4 8137 8161 8217 822B 82B9 837A 8000 83CB 83E6 84C3 84D7; prg5 8000 800F 8025 80BE 8126 8139 8176 8193 81D4 81FD 8210 8396 83A3 83B4 BFB3 8003 8006; prg6 8006 805C 807F 812A 8157 8166 8171 81A4 8222 82BE BFB3 8000; prg7 F91A FFDA.
