def chunk_list(records, n):
  ans=[]
  fin=[]
  count=0
  for i in range(len(records)):
    ans.append(records[i])
    if(len(ans)==n):
      fin.append(ans)
      ans=[]
      count=count+1
  if(count*n!=len(records)):
    fin.append(records[count*n:])  
      
    
  
  return fin
