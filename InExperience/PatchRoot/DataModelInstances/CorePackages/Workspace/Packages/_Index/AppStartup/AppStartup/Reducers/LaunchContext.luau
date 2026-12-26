-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppStartup = script:FindFirstAncestor("AppStartup")
local Parent = AppStartup.Parent
local SetLaunchContextModule = require(AppStartup.Actions.SetLaunchContext)
local RoduxModule = require(Parent.Rodux)
local _ = require(AppStartup.Enums)

return RoduxModule.createReducer(nil, {
	[SetLaunchContextModule.name] = function(_, p1)
		return p1.launchContext
	end
})