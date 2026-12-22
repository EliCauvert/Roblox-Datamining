local SearchConfirmStateStoreModule = require(script.Parent.Generated.StateStores.SearchConfirmStateStore)

return function(p1)
	-- upvalues: SearchConfirmStateStoreModule (copy)
	local GetResult = SearchConfirmStateStoreModule.get()
	GetResult.setHosts(function(Tbl)
		-- upvalues: p1 (copy)
		local Copy = table.clone(Tbl)
		table.insert(Copy, p1)
		
		return Copy
	end)
	
	return function()
		-- upvalues: GetResult (copy), p1 (copy)
		GetResult.setHosts(function(List)
			-- upvalues: p1 (upval)
			local List1 = {}
			
			for _, value in List do
				if value ~= p1 then
					table.insert(List1, value)
				end
			end
			return List1
		end)
	end
end