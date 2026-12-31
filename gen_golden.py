from trunc_bw8 import multiply, correction

def signed(v):
    return v-256 if v>127 else v

for T in range(8):
    with open(f"golden_t{T}.mem", "w") as f:
        for n in range(65536):
            f.write(f"{multiply(signed(n >> 8), signed(n & 255), T) & 0xFFFF:04x}\n")
    print(f"T={T}  K={correction(T)}")
         
