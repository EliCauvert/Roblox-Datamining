-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local UserInputService = game:GetService("UserInputService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Rodux = require(PurchasePrompt.Parent.PurchasePromptDeps).Rodux
local SetGamepadEnabledModule = require(PurchasePrompt.Actions.SetGamepadEnabled)
local IsPlatformMatch: boolean = UserInputService:GetPlatform() == Enum.Platform.XBoxOne or (UserInputService:GetPlatform() == Enum.Platform.PS4 or UserInputService:GetPlatform() == Enum.Platform.PS5)

return (Rodux.createReducer(IsPlatformMatch, {
	[SetGamepadEnabledModule.name] = function(_, p1)
		return p1.enabled
	end
}))