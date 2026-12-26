-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local SharedFlagsModule = require(game:GetService("CorePackages").Workspace.Packages.SharedFlags)
local FFlagEnableModerateChatRemoteEvent = SharedFlagsModule.FFlagEnableModerateChatRemoteEvent
local FFlagPlatformLeaderboardRccEnabled = SharedFlagsModule.FFlagPlatformLeaderboardRccEnabled
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlagsModule.FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagEnableGetIsVipServerOwnerRemote = SharedFlagsModule.FFlagEnableGetIsVipServerOwnerRemote
local RemoteAllowListAddExpChatFeatureValueChanged = game:DefineFastFlag("RemoteAllowListAddExpChatFeatureValueChanged", false)

return function()
	-- upvalues: FFlagEnableGetIsVipServerOwnerRemote (copy), FFlagEnableModerateChatRemoteEvent (copy), RemoteAllowListAddExpChatFeatureValueChanged (copy), FFlagLuaAppsEnablePromptVIPServerPurchase (copy), FFlagPlatformLeaderboardRccEnabled (copy)
	assert(game:FindService("NetworkServer") ~= nil)
	local NetworkServer = game:GetService("NetworkServer")
	local List = {}
	table.insert(List, "GetServerVersion")
	table.insert(List, "GetServerChannel")
	table.insert(List, "WhisperChat")
	table.insert(List, "GetServerType")
	
	if FFlagEnableGetIsVipServerOwnerRemote then
		table.insert(List, "GetIsVipServerOwner")
	end
	table.insert(List, "ServerSideBulkPurchaseEvent")
	table.insert(List, "CanChatWith")
	table.insert(List, "SetPlayerBlockList")
	table.insert(List, "UpdatePlayerBlockList")
	table.insert(List, "NewPlayerGroupDetails")
	table.insert(List, "NewPlayerCanManageDetails")
	table.insert(List, "SendPlayerBlockList")
	table.insert(List, "UpdateLocalPlayerBlockList")
	table.insert(List, "SendPlayerProfileSettings")
	table.insert(List, "UpdatePlayerProfileSettings")
	table.insert(List, "ShowPlayerJoinedFriendsToast")
	table.insert(List, "ShowFriendJoinedPlayerToast")
	table.insert(List, "CreateOrJoinParty")
	table.insert(List, "RequestPlayerProfileSettings")
	
	if FFlagEnableModerateChatRemoteEvent then
		table.insert(List, "ModerateChatSettingUpdated")
	end
	if RemoteAllowListAddExpChatFeatureValueChanged then
		table.insert(List, "ExpChatFeatureValueChanged")
	end
	table.insert(List, "SetDialogInUse")
	table.insert(List, "RequestDeviceCameraOrientationCapability")
	table.insert(List, "RequestDeviceCameraCFrame")
	table.insert(List, "ReplicateDeviceCameraCFrame")
	table.insert(List, "ReferredPlayerJoin")
	table.insert(List, "BuildExperiencePlaytestTeleport")
	
	if FFlagLuaAppsEnablePromptVIPServerPurchase then
		table.insert(List, "TeleportToPurchasedVIPServer")
	end
	table.insert(List, "SetUserActive")
	table.insert(List, "AvatarGesturesVRPlayer")
	
	if FFlagPlatformLeaderboardRccEnabled then
		table.insert(List, "PlatformLeaderboardPush")
		table.insert(List, "PlatformLeaderboardTabOpened")
		table.insert(List, "PlatformLeaderboardTabClosed")
	end
	NetworkServer:InitializeRemoteAllowList(List)
end