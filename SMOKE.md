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
