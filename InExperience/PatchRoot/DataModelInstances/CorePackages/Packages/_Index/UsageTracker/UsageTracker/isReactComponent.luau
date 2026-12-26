-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ReactIsModule = require(script:FindFirstAncestor("UsageTracker").Parent.ReactIs)

return function(p1): boolean
	-- upvalues: ReactIsModule (copy)
	local Success, Result = pcall(ReactIsModule.isValidElementType, p1)
	
	if Success and Result then
		if typeof(p1) == "function" then
			local DebugInfo, DebugInfo2 = debug.info(p1, "a")
			local IsUse = string.sub(debug.info(p1, "n"), 1, 3) == "use"
			
			if DebugInfo == 1 and not DebugInfo2 and not IsUse then
				return true
			end
		elseif typeof(p1) == "table" then
			return true
		end
	end
	return false
end