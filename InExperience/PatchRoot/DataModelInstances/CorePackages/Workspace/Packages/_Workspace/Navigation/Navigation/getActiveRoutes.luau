-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script.Parent.types)
local Array = require(script:FindFirstAncestor("Navigation").Parent.LuauPolyfill).Array

local function isStackRoute(p1): boolean --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	return p1.index ~= nil and (p1.routes ~= nil and p1.isTransitioning ~= nil)
end

local function getActiveRoutes(p1)
	-- upvalues: Array (copy), getActiveRoutes (copy), isStackRoute (copy)
	local ConcatResult = {}
	
	if p1 == nil then
		return ConcatResult
	end
	if p1.key or p1.routeName then
		table.insert(ConcatResult, p1)
	end
	if p1.routes and p1.index ~= nil then
		local Routes = p1.routes
		local Index: number = p1.index
		
		if isStackRoute(p1) then
			for i = 1, Index - 1 do
				ConcatResult = Array.concat(ConcatResult, getActiveRoutes(Routes[i]))
			end
		end
		ConcatResult = Array.concat(ConcatResult, getActiveRoutes(Routes[Index]))
	end
	return ConcatResult
end

return getActiveRoutes