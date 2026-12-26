-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ServerUtilModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.Server.ServerUtil)

return function()
	-- upvalues: ServerUtilModule (copy)
	if game:GetService("StarterPlayer"):FindFirstChild("PlayerSettings") == nil then
		local PlayerSettings = Instance.new("ModuleScript")
		PlayerSettings.Name = "PlayerSettings"
		PlayerSettings.Source = ServerUtilModule.getSourceForServerScript(script.Parent.DefaultServerPlayerModules:WaitForChild("PlayerSettings"))
		PlayerSettings.Parent = game:GetService("StarterPlayer")
		PlayerSettings.Archivable = false
	end
end