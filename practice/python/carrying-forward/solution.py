def running_total(deposits):
  arr=[]
  count=0
  for i in range(len(deposits)):
    count=count+deposits[i]
    arr.append(count)   


  return arr
