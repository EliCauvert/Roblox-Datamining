-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent
local _ = require(Parent.Parent.Parent.Navigation)
local GetPageNameFromRouteModule = require(Parent.getPageNameFromRoute)

return function(p1)
	-- upvalues: GetPageNameFromRouteModule (copy)
	if p1 and p1.routes and p1.index then
		return GetPageNameFromRouteModule(p1.routes[p1.index])
	else
		return nil
	end
end