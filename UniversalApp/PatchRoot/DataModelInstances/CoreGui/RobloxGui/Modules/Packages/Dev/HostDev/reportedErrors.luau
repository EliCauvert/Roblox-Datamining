local List = {}

return {
	register = function(Take)
		-- upvalues: List (copy)
		table.insert(List, { take = Take })
	end,
	takeAll = function()
		-- upvalues: List (copy)
		local List1 = {}
		
		for _, value in List do
			for _, value1 in value.take() do
				table.insert(List1, value1)
			end
		end
		require(script.Parent.telemetrySinkCheck).endTest()
		
		return List1
	end
}