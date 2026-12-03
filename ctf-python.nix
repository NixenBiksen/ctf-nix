{
  python3,
  gdb,
  pwntoolsGdb ? gdb,
}:

python3.withPackages (
  ps: with ps; [
    # claripy has been merged into angr, and angr fails to build on 26.11
    # (incompatible with pycparser 3). Re-add angr once it builds again.
    # angr
    gmpy2
    ipython
    numpy
    pillow
    (pwntools.override { debugger = pwntoolsGdb; })
    pycryptodome
    requests
    scapy
    scipy
    seccomp
    tqdm
    z3-solver
    sympy
  ]
)
