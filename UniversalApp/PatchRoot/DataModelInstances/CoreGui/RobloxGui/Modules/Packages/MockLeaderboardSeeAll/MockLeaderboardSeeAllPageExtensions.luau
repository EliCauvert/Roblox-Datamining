local _ = script:FindFirstAncestor("MockLeaderboardSeeAll")

return {
	dataKey = function(p1): string
		local Id = p1.id
		
		return if Id == nil then "MockLeaderboardSeeAll" else `MockLeaderboardSeeAll-{Id}`
	end
}