class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        i = 0
        l = len(nums)

        while i < l:
            add2 = target - nums[i]

            for j in range(i+1, l):
                if nums[j] == add2:
                    return [i, j]
                    
            i += 1
