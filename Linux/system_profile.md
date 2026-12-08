# System Profile & Binary Representation

**Student:** Aayush Prasad (Roll No: 2601730344)  
**Program:** B.Tech AIML (Batch 2026, First Year) — KR Mangalam University

## Workstation Specifications

Collected using `lscpu`, `free -h`, `lsblk`, and `uname -a`.

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | Intel(R) Core(TM) i5-1035G1 CPU @ 1.00GHz (4 physical cores, 8 logical CPUs) |
| Total RAM & Available RAM | 3.7Gi total RAM, 3.0Gi available RAM (Swap: 1.0Gi) |
| Primary Storage Size & Type | 1T (`sdd`, WSL2 virtual disk; `lsblk` reports `ROTA=1` / HDD) |
| Operating System & Kernel Version | Ubuntu 26.04.1 LTS (x86_64) — Linux Kernel `6.18.33.2-microsoft-standard-WSL2` |

## Binary Number Representation

### 1. Decimal to Binary Conversion: `75`

Divide `75` repeatedly by `2` and record each quotient and remainder:

- `75 ÷ 2 = 37` remainder `1` (LSB)
- `37 ÷ 2 = 18` remainder `1`
- `18 ÷ 2 = 9` remainder `0`
- `9 ÷ 2 = 4` remainder `1`
- `4 ÷ 2 = 2` remainder `0`
- `2 ÷ 2 = 1` remainder `0`
- `1 ÷ 2 = 0` remainder `1` (MSB)

Reading the remainders from bottom to top gives: **`1001011₂`** (i.e. `75₁₀ = 1001011₂`).

### 2. Binary to Decimal Conversion: `110101`

Using the positional weight method (from right to left, powers of 2 from $2^0$ to $2^5$):

| Bit Position | $2^5$ (32) | $2^4$ (16) | $2^3$ (8) | $2^2$ (4) | $2^1$ (2) | $2^0$ (1) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | 1 | 1 | 0 | 1 | 0 | 1 |
| **Weighted Value** | 32 | 16 | 0 | 4 | 0 | 1 |

$$\text{Decimal} = (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0) = 32 + 16 + 0 + 4 + 0 + 1 = 53$$

Therefore, **`110101₂ = 53₁₀`**.

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware relies on millions of microscopic transistors that act as reliable two-state electronic switches (ON/OFF representing `1` and `0`), making data storage and logic operations fast and resistant to electrical noise.
