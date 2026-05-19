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
wvesta --del_bond La-O POSCAR
wvesta --del_bond La-O Sr-O POSCAR
```

`--del_bond` temporarily removes matching entries from VESTA's bond style settings while VESTA is running, then restores the original user style file after VESTA exits. Keep the terminal open until VESTA closes so the restore step can run.

WSL files are copied to a Windows temp folder before opening, because Windows VESTA may not reliably open `\\wsl.localhost\...` paths directly.

## Notes

- This edits display rules only. It does not modify the structure file.
- Close existing VESTA windows before using `--del_bond`; an already-running VESTA process can keep old settings in memory.
- If visible connections remain, they may be polyhedra rather than bonds.
