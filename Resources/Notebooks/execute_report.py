# Copyright © 2026 Model Based Innovation LLC. All rights reserved.
"""Executes the three notebooks of the credibility report in place (needs nbclient, ipykernel, pandas and credible-process-tools)."""
import pathlib

import nbclient
import nbformat

HERE = pathlib.Path(__file__).resolve().parent
for p in sorted(HERE.glob("Requirements_Credibility_Part*.ipynb")):
    nb = nbformat.read(p, 4)
    nbclient.NotebookClient(nb, timeout=600, kernel_name="python3", resources={"metadata": {"path": str(HERE)}}).execute()
    for c in nb.cells:
        c.metadata.pop("execution", None)
    nbformat.write(nb, p)
    text = "".join(str(o) for c in nb.cells if c.cell_type == "code" for o in c.outputs)
    n = text.count("rd-fail")
    print(p.name, "executed;", n, "marks VIOLATED")
