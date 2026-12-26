-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Players = game:GetService("Players")
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local T = {}

return function(Key)
	-- upvalues: T (copy), Players (copy), IsUserChatEnabledModule (copy), IXPServiceWrapper (copy)
	if T[Key] then return end
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer ~= nil and IsUserChatEnabledModule(LocalPlayer.ChatAvailabilityStatus) then
		T[Key] = true
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(Key)
	end
end