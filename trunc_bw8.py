N=8
def bits(v):
     return [(v >> i) & 1 for i in range(N)]
def correction(T):
     # mean of the discarded bits, rounded to a multiple of 2^T
     mean=sum((c+1)*2**c for c in range(T))/4
     return int(mean / 2**T + 0.5) << T
def multiply(x,y,T=0,correct=True):
     a,b=bits(x & 255), bits(y & 255)
     acc=(1<<N)+(1<<(2*N-1))
     for i in range(N):
          for j in range(N):
               if i+j<T:
                    continue
               p=a[i]&b[j]
               if(i==N-1)!=(j==N-1):
                    p^=1
               acc+=p<<(i+j)
     if correct:
          acc+=correction(T)
     acc&= 0xFFFF
     return acc-0x10000 if acc&0x8000 else acc
if __name__=="__main__":
     R=range(-128,128)
     assert all(multiply(x, y) == x*y for x in R for y in R), "full precision mismatch"
     print(" T  corr    mean_err      MSE   max_abs")
     for T in range(8):
          e=[multiply(x, y, T) - x*y for x in R for y in R]
          n=len(e)
          print(f"{T:2d} {correction(T):5d} {sum(e)/n:10.2f} {sum(v*v for v in e)/n:9.1f} {max(map(abs, e)):8d}")
