-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Players = game:GetService("Players")
local IXPServiceWrapper = require(Parent.IxpServiceWrapper).IXPServiceWrapper
local IsUserChatEnabledModule = require(ExpChat.isUserChatEnabled)
local ExpChatStickyTabsIxpLayer = game:DefineFastString("ExpChatStickyTabsIxpLayer", "User.Communication.SwitchChatTab.HasChatAccess.UserId")
local Flag = false

return function(p1, p2)
	-- upvalues: Flag (ref), Players (copy), IsUserChatEnabledModule (copy), IXPServiceWrapper (copy), ExpChatStickyTabsIxpLayer (copy)
	if Flag then return end
	if p1 == p2 then return end
	local LocalPlayer = Players.LocalPlayer
	
	if LocalPlayer ~= nil and IsUserChatEnabledModule(LocalPlayer.ChatAvailabilityStatus) then
		Flag = true
		IXPServiceWrapper:LogFlagLinkedUserLayerExposure(ExpChatStickyTabsIxpLayer)
	end
end