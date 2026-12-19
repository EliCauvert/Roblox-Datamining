local SignalsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy)
	local ListItems = p1.listItems
	
	if ListItems == nil then
		local Tbl = {}
		table.freeze(Tbl)
		
		return SignalsModule.createComputed(function()
			-- upvalues: Tbl (copy)
			return Tbl
		end)
	else
		return ListItems
	end
end