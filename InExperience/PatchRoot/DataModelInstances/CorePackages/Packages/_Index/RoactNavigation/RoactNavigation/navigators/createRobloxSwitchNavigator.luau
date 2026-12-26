-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Parent = script.Parent.Parent
local CreateNavigatorModule = require(script.Parent.createNavigator)
local SwitchRouterModule = require(Parent.routers.SwitchRouter)
local RobloxSwitchViewModule = require(Parent.views.RobloxSwitchView)

return function(p1, p2)
	-- upvalues: SwitchRouterModule (copy), CreateNavigatorModule (copy), RobloxSwitchViewModule (copy)
	return CreateNavigatorModule(RobloxSwitchViewModule, SwitchRouterModule(p1, p2), p2 or {})
end