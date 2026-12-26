-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Players = game:GetService("Players")
local GetPlaytestModeStoreModule = require(game:GetService("CorePackages").Workspace.Packages.CoreScriptsRoactCommon.GetPlaytestModeStore)
local PlayerPermissionsModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.PlayerPermissionsModule)

return function()
	-- upvalues: GetPlaytestModeStoreModule (copy), PlayerPermissionsModule (copy), Players (copy)
	local PlaytestModeStoreModule = GetPlaytestModeStoreModule(false)
	task.spawn(function()
		-- upvalues: PlaytestModeStoreModule (copy), PlayerPermissionsModule (upval), Players (upval)
		PlaytestModeStoreModule.setHasEditAccess(PlayerPermissionsModule.CanPlayerManagePlaceAsync(Players.LocalPlayer))
	end)
end