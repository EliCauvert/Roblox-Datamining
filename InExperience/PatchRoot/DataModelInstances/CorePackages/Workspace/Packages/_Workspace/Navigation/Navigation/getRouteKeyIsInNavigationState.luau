-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script.Parent.types)

local function getRouteKeyIsInNavigationState(Key, p1): boolean
	-- upvalues: getRouteKeyIsInNavigationState (copy)
	if p1.key == Key then
		return true
	end
	if p1.routes then
		for _, Route in pairs(p1.routes) do
			if getRouteKeyIsInNavigationState(Key, Route) then
				return true
			end
		end
	end
	return false
end

return getRouteKeyIsInNavigationState