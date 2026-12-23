import sys
from pathlib import Path
import unittest
import numpy as np
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "quantum-computing"))
from quantum_gates import *


class QuantumTests(unittest.TestCase):
    def test_composition(self):
        self.assertTrue(np.allclose(compose(H, Z, H), X))
        self.assertTrue(np.allclose(compose(S, T, Z), T.conj().T))

    def test_bell_orthonormal(self):
        b = np.array(list(bell_states().values()))
        self.assertTrue(np.allclose(b @ b.conj().T, np.eye(4)))

    def test_swap(self):
        for a, b, expected in [(ZERO, ONE, 0.5), (ZERO, PLUS, 0.75), (MINUS, MINUS, 1)]:
            self.assertAlmostEqual(swap_test_probability(a, b), expected)
