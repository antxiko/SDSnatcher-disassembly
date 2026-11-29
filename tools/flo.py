import subprocess,sys,re
m,n,desde=sys.argv[1],sys.argv[2],sys.argv[3]
out=subprocess.run([sys.executable,"tools/flojas.py",m,n,desde],capture_output=True,text=True).stdout
cur=None
for l in out.splitlines():
    if l.startswith("=="):
        if cur: print(cur)
        cur=l[3:].strip()+":"
    else:
        l=re.sub(r"\s*; -> \S+ (\S+).*",r" [\1]",l)
        l=re.sub(r"\s+"," ",l.strip())
        cur+=" "+l[0:4]+" "+l[5:]+" |"
if cur: print(cur)
