-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local CorePackages = game:GetService("CorePackages")

return function()
	-- upvalues: CorePackages (copy)
	local ServerDrivenUiModule = require(CorePackages.Workspace.Packages.ServerDrivenUi)
	ServerDrivenUiModule.registerDiscoveryImpressions()
	ServerDrivenUiModule.registerDiscoveryActionTelemetryHandlers()
end