from collections import Counter
def run_length_encoding(s: str):
  count = 1
  ans = ""

  if not s:
    return ""

  for i in range(0, len(s)-1):

    if s[i+1] == s[i]:
      count = count + 1

    if s[i+1] != s[i]:
      ans = ans + s[i]
      ans = ans + str(count)
      count = 1

  ans = ans + s[-1]
  ans = ans + str(count)

  return ans
      
  
