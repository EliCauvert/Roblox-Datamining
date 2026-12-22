local _ = script:FindFirstAncestor("MockSortDetailList")

return {
	dataKey = function(p1): string
		return `ChartsSortDetail-{p1.sortId or "top-playing-now"}`
	end
}