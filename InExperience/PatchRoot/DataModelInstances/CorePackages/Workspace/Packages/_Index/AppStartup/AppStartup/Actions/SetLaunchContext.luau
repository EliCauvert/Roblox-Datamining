-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppStartup = script:FindFirstAncestor("AppStartup")
local MakeActionCreatorFunction = require(AppStartup.Parent.Rodux).makeActionCreator
local _ = require(AppStartup.Enums)

return MakeActionCreatorFunction(script.Name, function(LaunchContext)
	return { launchContext = LaunchContext }
end)