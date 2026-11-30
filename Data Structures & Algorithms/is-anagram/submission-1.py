class Solution:
    def isAnagram(self, s: str, t: str) -> bool:
        s = [ch for ch in s]
        t  = [ch for ch in t]

        if sorted(s) == sorted(t):
            return True
        
        return False