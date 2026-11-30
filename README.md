# NG (USA) -- disassembly repo

Device-local 6502 disassembly of NG (USA)
(NES, mapper 1/MMC1, no battery). Target: a ca65/ld65-reassemblable
disassembly that rebuilds byte-identical ROM.

ROMs (never committed; live at ../work/roms-new/):
- ng-usa.nes: 262160B, sha1 ca513f841d75efeb33bb8099fb02beeb39f6bb9c
  (verified dump, matches 0xe1f/NinjaGaidenNES NinjaGaiden.sha1)
- ng-redux-v1.nes: 262160B, sha1 c39b7239d43679211e53696801c1ccd9bafef464
  (Redux v1.0, 4-byte tuning hack -- see below; stays ground truth
  for A/B parity only, NOT a ROM variant)
Both: PRG 8x16KB = 131072B, CHR 16x8KB = 131072B, mapper 1 (MMC1),
no battery, vectors NMI F91A RESET FFDA IRQ FA1F (both identical).

Redux diff (4 bytes total, all named via 0xe1f/NinjaGaidenNES ref):
- b0 B56B enemy_damage[bird] 3->1
- b7 E1A3 hurt knockback speed_x 1->0
- b7 EEF5 drift_speed 00.80->01.80
- b7 E3D8 area wrap-back LDX 10->12
Single lift + 4 tweak flags covers both; Redux ROM is A/B ground truth.

Pipeline (tools/rebuild.sh, reproducible from either ROM alone): same
mechanism as z2-disasm -- split_rom.py -> harvest.py -> analyze.py ->
da65 -> ca65 -> ld65 -> per-bank cmp -> full ROM cmp. No game-specific
entry seeds yet; bank 7 starts from harvest entries + fixed-bank refs +
iNES vectors. Variant support: SUFFIX/ROM env select the work dir +
source ROM (default SUFFIX=ng base; SUFFIX=ng-redux runs Redux
into banks-ng-redux + info-ng-redux).
