local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local List = if p1.content == "list" then "list" else p1.contentDefault
	
	return SignalsModule.createComputed(function()
		-- upvalues: List (copy)
		return List
	end)
end