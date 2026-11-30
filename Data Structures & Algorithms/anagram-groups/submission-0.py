class Solution:
    def groupAnagrams(self, strs: List[str]) -> List[List[str]]:
        grouped_anagrams = {}

        for item in strs:
            sorted_item = "".join(sorted(item))

            if sorted_item in grouped_anagrams.keys():
                grouped_anagrams[sorted_item].append(item)

            else:
                grouped_anagrams[sorted_item] = [item]

        return [val for val in grouped_anagrams.values()]
