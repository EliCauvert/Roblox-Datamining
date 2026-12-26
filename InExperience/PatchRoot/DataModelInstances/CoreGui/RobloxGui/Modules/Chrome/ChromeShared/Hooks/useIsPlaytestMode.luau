-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local CorePackages = game:GetService("CorePackages")
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local GetPlaytestModeStoreModule = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon.GetPlaytestModeStore)

return function()
	-- upvalues: GetPlaytestModeStoreModule (copy), SignalsReactModule (copy)
	return SignalsReactModule.useSignalState(GetPlaytestModeStoreModule(false).getIsPlaytestMode)
end