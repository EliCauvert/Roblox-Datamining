-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local TutilsModule = require(script:FindFirstAncestor("SduiCoreSystem").Parent.tutils)

local function hasCycle(List, p1): boolean
	-- upvalues: hasCycle (copy)
	if p1 == nil then
		p1 = {}
	end
	assert(p1, "seenNodes must exist")
	
	for _, Value in List do
		if typeof(Value) == "table" then
			if p1[Value] then
				return true
			end
			p1[Value] = true
			
			if hasCycle(Value, p1) then
				return true
			end
		end
	end
	return false
end

return {
	hasCycle = hasCycle,
	stringifyValue = function(p2)
		-- upvalues: hasCycle (copy), TutilsModule (copy)
		if typeof(p2) ~= "table" then
			return TutilsModule.toString(p2)
		elseif hasCycle(p2) then
			return "table-with-cycle"
		else
			return TutilsModule.toString(p2)
		end
	end
}