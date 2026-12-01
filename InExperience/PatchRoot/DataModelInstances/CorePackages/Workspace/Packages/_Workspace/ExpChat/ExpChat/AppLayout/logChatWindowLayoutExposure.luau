local ExpChat = script:FindFirstAncestor("ExpChat")
local Players = game:GetService("Players")
local IXPServiceWrapper = require(ExpChat.Parent.IxpServiceWrapper).IXPServiceWrapper
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local t = {}

return function(Key)
	-- upvalues: t (copy), Players (copy), IsUserChatEnabledModule (copy), IXPServiceWrapper (copy)
	if t[Key] then return end
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer ~= nil and IsUserChatEnabledModule(LocalPlayer.ChatAvailabilityStatus) then
		t[Key] = true
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(Key)
		
		return
	end
end