def transpose(grid):
  if(len(grid)>0):
    n=len(grid)
    m=len(grid[0])
    h = [[0] * n for _ in range(m)]    
    for i in range(m):
      for j in range(n):
        # print(i,j,grid[j][i],"ADSSS")        
        h[i][j]=grid[j][i]
    # print(h)
  
  else:
    return []
      









  return h
