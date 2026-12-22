local Parent = script:FindFirstAncestor("HttpClient").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local HttpClient = require(Parent.Host.createLogger)("HttpClient")
local HttpClientReachability = HostScopedModule("HttpClient.reachability", function(_)
	local self = setmetatable({}, { __mode = "k" })
	
	return {
		byHost = self,
		dispose = function()
			-- upvalues: self (copy)
			table.clear(self)
		end
	}
end)

return {
	observe = function(Key, Value)
		-- upvalues: HttpClientReachability (copy)
		local ByHost = HttpClientReachability.get().byHost
		local List = ByHost[Key] or {}
		ByHost[Key] = List
		table.insert(List, Value)
		
		return function()
			-- upvalues: List (copy), Value (copy)
			local FoundIndex: number? = table.find(List, Value)
			
			if FoundIndex then
				table.remove(List, FoundIndex)
			end
		end
	end,
	notify = function(p1)
		-- upvalues: HttpClientReachability (copy), HttpClient (copy)
		local ByHostEntry = HttpClientReachability.get().byHost[p1]
		
		if ByHostEntry == nil then return end
		for _, value in table.clone(ByHostEntry) do
			local Success, Result = pcall(value)
			
			if not Success then
				HttpClient.error("a reachability listener failed", { error = tostring(Result) })
			end
		end
	end
}