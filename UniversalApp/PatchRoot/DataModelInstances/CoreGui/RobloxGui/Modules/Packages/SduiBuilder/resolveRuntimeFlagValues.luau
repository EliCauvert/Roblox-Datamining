local Parent = script:FindFirstAncestor("SduiBuilder").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SduiBuilderRuntimeFlagNames = require(Parent.Host.HostScope).declare("SduiBuilder.runtimeFlagNames", function()
	-- upvalues: HostFlagsModule (copy)
	local List = {}
	local DiscardedCount = 0
	local t = {}
	
	for _, value in string.split(HostFlagsModule().FStringSduiRuntimeFlagNames, ",") do
		local Match: string = string.match(value, "^%s*(.-)%s*$") or ""
		
		if Match ~= "" and not t[Match] then
			if #List >= 16 or #Match > 128 or string.match(Match, "^[A-Za-z0-9_]+$") == nil then
				DiscardedCount += 1
			else
				t[Match] = true
				table.insert(List, Match)
			end
		end
	end
	table.sort(List)
	
	return { names = List, discardedCount = DiscardedCount }
end)

return function(Callback)
	-- upvalues: SduiBuilderRuntimeFlagNames (copy)
	local GetResult = SduiBuilderRuntimeFlagNames.get()
	local Names = GetResult.names
	local DiscardedCount = GetResult.discardedCount
	local t = {}
	local Count = 0
	
	for _, name in Names do
		local CallbackResult, CallbackResult2 = Callback(name)
		
		if CallbackResult and type(CallbackResult2) == "boolean" then
			t[name] = CallbackResult2
		else
			Count += 1
		end
	end
	return t, DiscardedCount, Count
end