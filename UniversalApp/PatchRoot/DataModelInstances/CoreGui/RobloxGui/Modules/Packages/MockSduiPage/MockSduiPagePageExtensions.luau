local _ = script:FindFirstAncestor("MockSduiPage")

return {
	dataKey = function(p1): string
		local Id = p1.id
		
		return if Id == nil then "MockSduiPage" else `MockSduiPage-{Id}`
	end
}