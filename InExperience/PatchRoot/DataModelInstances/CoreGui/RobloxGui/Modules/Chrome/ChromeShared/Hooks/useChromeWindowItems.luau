-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local ServiceModule = require(ChromeShared.Service)
local _ = require(game:GetService("CorePackages").Workspace.Packages.Chrome)
local UseObservableValueModule = require(ChromeShared.Hooks.useObservableValue)

return function()
	-- upvalues: UseObservableValueModule (copy), ServiceModule (copy)
	return UseObservableValueModule(ServiceModule:windowList()) or {}
end