class Solution:
    def longestCommonPrefix(self, strs: List[str]) -> str:
        result = ""
        l = min([len(item) for item in strs])

        for i in range(l):
            ith_ch = [[ch for ch in str][i] for str in strs]
            
            ith_ch = set(ith_ch)

            if len(ith_ch) == 1:
                result += ith_ch.pop()
            else:
                break
        
        return result
