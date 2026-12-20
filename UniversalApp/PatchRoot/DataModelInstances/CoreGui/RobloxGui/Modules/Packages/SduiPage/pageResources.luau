local SduiPagePageResources = require(script:FindFirstAncestor("SduiPage").Parent.Host.HostScope).declare("SduiPage.pageResources", function()
	return {}
end)

local function _(Key)
	-- upvalues: SduiPagePageResources (copy)
	local GetResult = SduiPagePageResources.get()
	local GetResultEntry = GetResult[Key]
	
	if GetResultEntry == nil then
		GetResultEntry = {}
		GetResult[Key] = GetResultEntry
	end
	return GetResultEntry
end

return table.freeze({
	register = function(Key, Value, p1)
		-- upvalues: SduiPagePageResources (copy)
		local GetResult = SduiPagePageResources.get()
		local List = GetResult[Key]
		
		if List == nil then
			List = {}
			GetResult[Key] = List
		end
		table.insert(List, Value)
		
		local function unregister()
			-- upvalues: List (copy), Value (copy)
			local FoundIndex: number? = table.find(List, Value)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
		
		p1.onDispose(unregister)
		
		return unregister
	end,
	find = function(p1)
		-- upvalues: SduiPagePageResources (copy)
		local GetResultEntry = SduiPagePageResources.get()[p1]
		
		return if GetResultEntry then GetResultEntry[#GetResultEntry] else nil
	end
})