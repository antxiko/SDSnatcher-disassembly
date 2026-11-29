import re,sys
m,desde,n=sys.argv[1],int(sys.argv[2],16),int(sys.argv[3])
L=open("src/sds_%s.asm"%m,encoding="utf-8").read().splitlines()
ini=None
for i,l in enumerate(L):
    mm=re.search(r";([0-9a-f]{4})",l)
    if mm and int(mm.group(1),16)>=desde and (l.startswith("\t") ):
        ini=i;break
k=ini
while k>0 and not L[k-1].startswith("\t") and L[k-1].strip(): k-=1
out=0
for l in L[k:]:
    if not l.strip(): continue
    l=re.sub(r"\t+"," ",l)
    print(l[:66]); out+=1
    if out>=n: break
