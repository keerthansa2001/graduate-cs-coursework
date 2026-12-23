# Graduate Computer Science Coursework

Curated academic portfolio by Keerthan Suresh — M.S. Computer Science, Wright State University.

This repository summarizes completed coursework and links to standalone projects. It contains original portfolio adaptations and defensive case-study write-ups rather than assignment answer sheets or instructor material.

## Machine learning

[Machine Learning from Scratch](https://github.com/keerthansa2001/machine-learning-from-scratch) — K-means, fuzzy C-means, centroid-based clustering evaluation, logistic regression, gradient descent, feature selection, and scaling.

[Car Insurance Claim Prediction](https://github.com/keerthansa2001/car-insurance-claim-prediction) — separate supervised-learning project.

## Quantum computing

| Topic | Repository / material |
|---|---|
| Statevectors, Bell states, gate composition and SWAP test | [Quantum foundations](quantum-computing/) |
| CHSH inequality | [Quantum CHSH Experiments](https://github.com/keerthansa2001/quantum-chsh-experiments) |
| Grover's algorithm | [Grover Quantum Search](https://github.com/keerthansa2001/grover-quantum-search) |

## Network security

- [ARP spoofing analysis](network-security/arp-spoofing-analysis.md)
- [Defensive network source-code auditing](network-security/source-code-auditing.md)
- [Botnet traffic analysis](network-security/botnet-traffic-analysis.md)

## Run the quantum foundations checks

```bash
pip install -r requirements.txt
python quantum-computing/quantum_gates.py
python -m unittest discover -s tests -v
```

Raw instructor datasets, assignment prompts, third-party course materials, credentials, student IDs, and graded submission exports are not included. The portfolio editions identify corrections and validation limits in their respective READMEs.

## Cloud computing

- [3D nearest-neighbor Bash exercise](cloud-computing/)
- [Distributed TSP Optimization](https://github.com/keerthansa2001/distributed-tsp-optimization) — historical multi-site cloud/HPC orchestration and tested local batch/merge/checkpoint demo.
