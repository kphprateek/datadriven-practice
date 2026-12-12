def rotate_list(consumers, shift):
  ans=[0]*len(consumers)
  if(shift==0):
    return consumers
  else:
    ans=[0]*len(consumers)
    for i in range(len(consumers)):
      
      # print((i+shift)%len(consumers),i)
      ans[(i+shift)%len(consumers)]=consumers[i]
      
    # print(ans)  


  return ans
