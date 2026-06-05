# wvesta

Launch Windows VESTA from WSL and optionally suppress selected bond types before opening a structure.

## Install

```bash
git clone https://github.com/hexagonrose/wvesta.git
cd wvesta
./install.sh
```

If VESTA is installed somewhere else, set these variables in your shell rc:

```bash
export WVESTA_EXE='/mnt/c/path/to/VESTA.exe'
export WVESTA_USER_STYLE='/mnt/c/Users/<name>/AppData/Roaming/VESTA/style/default.ini'
export WVESTA_CACHE_DIR='/mnt/c/Users/<name>/AppData/Local/Temp/wvesta'
```

## Usage

```bash
wvesta POSCAR
wvesta --view a POSCAR
wvesta --supercell 2x2x1 POSCAR
wvesta --del_bond La-O POSCAR
wvesta --view b --supercell 2 2 1 --del_bond La-O Sr-O POSCAR
```

`--del_bond` temporarily removes matching entries from VESTA's bond style settings while VESTA is running, then restores the original user style file after VESTA exits. Keep the terminal open until VESTA closes so the restore step can run.

`--view` accepts `a`, `b`, `c`, and signed variants such as `-a`. It opens the file with a preset VESTA rotation command, assuming VESTA's default orientation is along `c`.

`--supercell` accepts `NxMxK` or three positive integers. It writes a temporary `.vesta` file in the cache directory with the drawing boundary set to `0..N`, `0..M`, and `0..K`; the original structure is not changed.

WSL files are copied to a Windows temp folder before opening, because Windows VESTA may not reliably open `\\wsl.localhost\...` paths directly.

## Notes

- This edits display rules only. It does not modify the structure file.
- Close existing VESTA windows before using `--del_bond`; an already-running VESTA process can keep old settings in memory.
- If visible connections remain, they may be polyhedra rather than bonds.
