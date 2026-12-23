"""Statevectors, gate composition and SWAP test from graduate quantum coursework."""
import numpy as np

ZERO = np.array([1, 0], dtype=complex)
ONE = np.array([0, 1], dtype=complex)
PLUS = (ZERO + ONE) / np.sqrt(2)
MINUS = (ZERO - ONE) / np.sqrt(2)
H = np.array([[1, 1], [1, -1]], dtype=complex) / np.sqrt(2)
X = np.array([[0, 1], [1, 0]], dtype=complex)
Z = np.diag([1, -1]).astype(complex)
S = np.diag([1, 1j])
T = np.diag([1, np.exp(1j * np.pi / 4)])


def compose(*gates):
    """Compose single-qubit gates in application order."""
    matrix = np.eye(2, dtype=complex)
    for gate in gates:
        matrix = np.asarray(gate) @ matrix
    return matrix


def bell_states():
    return {
        "phi_plus": (np.kron(ZERO, ZERO) + np.kron(ONE, ONE)) / np.sqrt(2),
        "phi_minus": (np.kron(ZERO, ZERO) - np.kron(ONE, ONE)) / np.sqrt(2),
        "psi_plus": (np.kron(ZERO, ONE) + np.kron(ONE, ZERO)) / np.sqrt(2),
        "psi_minus": (np.kron(ZERO, ONE) - np.kron(ONE, ZERO)) / np.sqrt(2),
    }


def overlap_squared(a, b):
    return float(abs(np.vdot(a, b)) ** 2)


def swap_test_probability(a, b):
    """Ideal ancilla zero probability for two normalized pure states."""
    return (1 + overlap_squared(a, b)) / 2


def swap_test_circuit(a, b):
    from qiskit import QuantumCircuit
    qc = QuantumCircuit(3, 1)
    qc.initialize(a, 1)
    qc.initialize(b, 2)
    qc.h(0)
    qc.cswap(0, 1, 2)
    qc.h(0)
    qc.measure(0, 0)
    return qc


if __name__ == "__main__":
    print("H Z H equals X:", np.allclose(compose(H, Z, H), X))
    for name, a, b in [("orthogonal", ZERO, ONE), ("partial overlap", ZERO, PLUS), ("identical", MINUS, MINUS)]:
        print(name, "fidelity", overlap_squared(a, b), "P(ancilla=0)", swap_test_probability(a, b))
