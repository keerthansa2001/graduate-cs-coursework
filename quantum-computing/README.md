# Quantum foundations

The original graduate exercise explored single-qubit statevectors, Bloch visualizations, Bell states, unitary gate construction, gate composition and the SWAP test. The curated script retains the core concepts and provides independently testable NumPy calculations.

Run `python quantum-computing/quantum_gates.py` from the repository root.

The portfolio adaptation corrects the original SWAP-test circuit's uncontrolled SWAP into an ancilla-controlled SWAP (Fredkin gate). It measures the ancilla rather than interpreting a different qubit's Pauli observable. The ideal ancilla-zero probability is (1 + |⟨a|b⟩|²)/2. The optional Qiskit circuit builder is not executed in this environment. The course-provided template and submission screenshots are not published.

See [Quantum CHSH Experiments](https://github.com/keerthansa2001/quantum-chsh-experiments) and [Grover Quantum Search](https://github.com/keerthansa2001/grover-quantum-search) for standalone projects.
