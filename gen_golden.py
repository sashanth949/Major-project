from trunc_bw8 import multiply
def signed(v):
    return v-256 if v>127 else v
with open("golden_t4.mem", "w") as f:
    for n in range(65536):
         f.write(f"{multiply(signed(n >> 8), signed(n & 255), 4) & 0xFFFF:04x}\n")
         
