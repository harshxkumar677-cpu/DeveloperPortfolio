cat << 'EOF' > Linux/system_profile.md
# Workstation System Profile

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | [FROM lscpu — e.g., Intel Core i5-1240P (12 cores)] |
| Total RAM & Available RAM | [FROM free -h — e.g., 16Gi total / 9.4Gi available] |
| Primary Storage Size & Type | [FROM lsblk — e.g., 512G SSD (ROTA=0)] |
| Operating System & Kernel Version | [FROM uname -a — e.g., Ubuntu 24.04 LTS / Linux 6.8.0-45-generic] |

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

- `75 ÷ 2 = 37` remainder **1**
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1**

Reading the remainders from bottom to top: **`75` in decimal = `1001011` in binary**.

### 2. Binary `110101` to Decimal (Positional Weight Method)

- `1 × 2⁵` = `1 × 32` = **32**
- `1 × 2⁴` = `1 × 16` = **16**
- `0 × 2³` = `0 × 8` = **0**
- `1 × 2²` = `1 × 4` = **4**
- `0 × 2¹` = `0 × 2` = **0**
- `1 × 2⁰` = `1 × 1` = **1**

Sum: `32 + 16 + 0 + 4 + 0 + 1 = 53`. Therefore, **`110101` in binary = `53` in decimal**.

### Why Computers Use Binary Internally

Computers use binary internally because digital hardware is built from millions of transistors that reliably operate as two-state switches (ON/OFF, high/low voltage), making base-2 representation fast, noise-resistant, and simple to implement in logic circuits.
EOF
