class Solution:
    def majorityElement(self, nums: List[int]) -> int:
        counter = {}
        majority = len(nums) // 2

        for item in nums:
            if item in counter.keys():
                counter[item] += 1
            else:
                counter[item] = 1

        for key, value in counter.items():
            if value > majority:
                return key