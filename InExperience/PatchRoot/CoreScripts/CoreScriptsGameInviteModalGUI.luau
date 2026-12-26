-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local PlayerListManagerModule = require(CoreGui:WaitForChild("RobloxGui").Modules.PlayerList.PlayerListManager)
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local FFlagGameInviteModalUnlockMouse = require(CorePackages.Workspace.Packages.SharedFlags).FFlagGameInviteModalUnlockMouse
local GameInviteModule = require(CorePackages.Workspace.Packages.GameInvite)
local RenderCoreScriptGameInviteModalContainerFunction: (any) -> () = GameInviteModule.renderCoreScriptGameInviteModalContainer
local GameInviteModalManager = GameInviteModule.GameInviteModalManager
local ApolloClientModule = require(CoreGui.RobloxGui.Modules.ApolloClient)

local function Callback(p1)
	-- upvalues: PlayerListManagerModule (copy), FFlagGameInviteModalUnlockMouse (copy), UserInputService (copy), VRService (copy), MouseIconOverrideService (copy)
	if p1 then
		PlayerListManagerModule:HideTemp("GameInviteMenu", true)
		
		if FFlagGameInviteModalUnlockMouse and UserInputService.MouseEnabled and not VRService.VREnabled then
			MouseIconOverrideService.push("GameInviteModal", Enum.OverrideMouseIconBehavior.ForceShow)
		end
	else
		PlayerListManagerModule:HideTemp("GameInviteMenu", false)
		
		if FFlagGameInviteModalUnlockMouse then
			MouseIconOverrideService.pop("GameInviteModal")
		end
	end
end

RenderCoreScriptGameInviteModalContainerFunction(ApolloClientModule)
GameInviteModalManager.ToggleGameInviteModalEvent.Event:Connect(Callback)