local TypedTutilsModule = require(script:FindFirstAncestor("SduiBuilder").Parent.TypedTutils.TypedTutils)

local function hasCycle(List, p1): boolean
	-- upvalues: hasCycle (copy)
	if p1 == nil then
		p1 = {}
	end
	assert(p1, "seenNodes must exist")
	
	for _, value in List do
		if typeof(value) == "table" then
			if p1[value] then
				return true
			end
			p1[value] = true
			
			if hasCycle(value, p1) then
				return true
			end
		end
	end
	return false
end

return {
	stringifyValue = function(p2)
		-- upvalues: hasCycle (copy), TypedTutilsModule (copy)
		return if typeof(p2) == "table" and hasCycle(p2) then "table-with-cycle" else TypedTutilsModule.toString(p2)
	end
}