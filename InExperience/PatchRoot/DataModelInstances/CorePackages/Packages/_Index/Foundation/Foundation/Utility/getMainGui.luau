-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local WrappersModule = require(Foundation.Utility.Wrappers)
local CoreGui = WrappersModule.Services.CoreGui
local RunService = WrappersModule.Services.RunService
local Players = WrappersModule.Services.Players
local IsPluginSecurityModule = require(Foundation.Utility.isPluginSecurity)
local PlayerGui = nil

local function getPlayerGui()
	-- upvalues: RunService (copy), Players (copy)
	if RunService:IsClient() and Players.LocalPlayer and RunService:IsRunning() then
		return Players.LocalPlayer:WaitForChild("PlayerGui", 3)
	else
		return nil
	end
end

return function()
	-- upvalues: IsPluginSecurityModule (copy), CoreGui (copy), PlayerGui (ref), RunService (copy), Players (copy)
	if IsPluginSecurityModule() then
		return CoreGui
	end
	if PlayerGui == nil then
		PlayerGui = if RunService:IsClient() and Players.LocalPlayer and RunService:IsRunning() then Players.LocalPlayer:WaitForChild("PlayerGui", 3) else nil
	end
	return PlayerGui
end