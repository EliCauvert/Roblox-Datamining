-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local PlayerPermissionsModule = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.PlayerPermissionsModule)
local BlockingUtilityModule = require(CorePackages.Workspace.Packages.BlockingUtility)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagBadgeVisibilitySettingEnabled = SharedFlagsModule.FFlagBadgeVisibilitySettingEnabled
local FFlagReplacePlayerIconRoduxWithSignal = SharedFlagsModule.FFlagReplacePlayerIconRoduxWithSignal
local EnableBadgeCheckForUserCreator = game:DefineFastFlag("EnableBadgeCheckForUserCreator", false)
local PlayerIconInfoStore = require(CorePackages.Workspace.Packages.PlayerIconInfoStore).PlayerIconInfoStore
local Images = require(CorePackages.Packages.UIBlox).App.ImageSet.Images
local Parent = script.Parent.Parent
local Data = {
	Admin = Images["icons/status/player/admin"],
	Intern = Images["icons/status/player/intern"],
	Star = Images["icons/status/player/videostar"]
}
local SetPlayerSpecialGroupIconModule = require(Parent.Actions.SetPlayerSpecialGroupIcon)
local SetPlayerIsCreatorModule = require(Parent.Actions.SetPlayerIsCreator)
local SetPlayerIsBlockedModule = require(Parent.Actions.SetPlayerIsBlocked)
local SetPlayerFriendStatusModule = require(Parent.Actions.SetPlayerFriendStatus)

local function dispatchIfPlayerExists(p1, Player, p2)
	local Flag = false
	
	for _, Player1 in ipairs(p1:getState().players) do
		if Player == Player1 then
			Flag = true
			break
		end
	end
	if Flag then
		p1:dispatch(p2)
	end
end

local function isInExperienceNameEnabled(Player): boolean --[[ Line: 54 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: PlayerPermissionsModule (copy)
	return if PlayerPermissionsModule.IsPlayerInExperienceNameEnabledAsync(Player) then true else false
end

local function getGroupsPermissionsInfo(p3, Player: Player)
	-- upvalues: FFlagBadgeVisibilitySettingEnabled (copy), PlayerPermissionsModule (copy), Data (copy), FFlagReplacePlayerIconRoduxWithSignal (copy), PlayerIconInfoStore (copy), dispatchIfPlayerExists (copy), SetPlayerSpecialGroupIconModule (copy), isInExperienceNameEnabled (copy)
	if FFlagBadgeVisibilitySettingEnabled then
		local Admin = nil
		
		if PlayerPermissionsModule.IsPlayerAdminAsync(Player) then
			Admin = Data.Admin
		elseif PlayerPermissionsModule.IsPlayerStarAsync(Player) then
			Admin = Data.Star
		elseif PlayerPermissionsModule.IsPlayerInternAsync(Player) then
			Admin = Data.Intern
		end
		if Admin then
			if FFlagReplacePlayerIconRoduxWithSignal then
				local v1 = PlayerIconInfoStore.getPlayerIconInfoReactive(Player.UserId)(false)
				PlayerIconInfoStore.setPlayerIconInfo(Player.UserId, {
					isPlaceOwner = v1.isPlaceOwner,
					avatarIcon = v1.avatarIcon,
					specialGroupIcon = Admin
				})
			else
				dispatchIfPlayerExists(p3, Player, SetPlayerSpecialGroupIconModule(Player, not isInExperienceNameEnabled(Player) and Admin or nil))
			end
		end
	elseif PlayerPermissionsModule.IsPlayerAdminAsync(Player) then
		if FFlagReplacePlayerIconRoduxWithSignal then
			local v2 = PlayerIconInfoStore.getPlayerIconInfoReactive(Player.UserId)(false)
			PlayerIconInfoStore.setPlayerIconInfo(Player.UserId, {
				isPlaceOwner = v2.isPlaceOwner,
				avatarIcon = v2.avatarIcon,
				specialGroupIcon = Data.Admin
			})
			
			return
		end
		if not isInExperienceNameEnabled(Player) then
			dispatchIfPlayerExists(p3, Player, SetPlayerSpecialGroupIconModule(Player, Data.Admin))
		end
	elseif PlayerPermissionsModule.IsPlayerStarAsync(Player) then
		if FFlagReplacePlayerIconRoduxWithSignal then
			local v3 = PlayerIconInfoStore.getPlayerIconInfoReactive(Player.UserId)(false)
			PlayerIconInfoStore.setPlayerIconInfo(Player.UserId, {
				isPlaceOwner = v3.isPlaceOwner,
				avatarIcon = v3.avatarIcon,
				specialGroupIcon = Data.Star
			})
			
			return
		end
		if not isInExperienceNameEnabled(Player) then
			dispatchIfPlayerExists(p3, Player, SetPlayerSpecialGroupIconModule(Player, Data.Star))
		end
	elseif PlayerPermissionsModule.IsPlayerInternAsync(Player) then
		if FFlagReplacePlayerIconRoduxWithSignal then
			local v4 = PlayerIconInfoStore.getPlayerIconInfoReactive(Player.UserId)(false)
			PlayerIconInfoStore.setPlayerIconInfo(Player.UserId, {
				isPlaceOwner = v4.isPlaceOwner,
				avatarIcon = v4.avatarIcon,
				specialGroupIcon = Data.Intern
			})
			
			return
		end
		if not isInExperienceNameEnabled(Player) then
			dispatchIfPlayerExists(p3, Player, SetPlayerSpecialGroupIconModule(Player, Data.Intern))
		end
	end
end

local function getGameCreator(p3, Player: Player)
	-- upvalues: EnableBadgeCheckForUserCreator (copy), PlayerPermissionsModule (copy), FFlagReplacePlayerIconRoduxWithSignal (copy), PlayerIconInfoStore (copy), dispatchIfPlayerExists (copy), SetPlayerIsCreatorModule (copy), isInExperienceNameEnabled (copy)
	if not EnableBadgeCheckForUserCreator and game.CreatorType ~= Enum.CreatorType.Group then return end
	if PlayerPermissionsModule.CanPlayerManagePlaceAsync(Player) then
		if FFlagReplacePlayerIconRoduxWithSignal then
			local v1 = PlayerIconInfoStore.getPlayerIconInfoReactive(Player.UserId)(false)
			PlayerIconInfoStore.setPlayerIconInfo(Player.UserId, {
				isPlaceOwner = true,
				avatarIcon = v1.avatarIcon,
				specialGroupIcon = v1.specialGroupIcon
			})
			
			return
		end
		if not isInExperienceNameEnabled(Player) then
			dispatchIfPlayerExists(p3, Player, SetPlayerIsCreatorModule(Player, true))
		end
	end
end

local function getPlayerIsBlocked(p3, Player)
	-- upvalues: BlockingUtilityModule (copy), dispatchIfPlayerExists (copy), SetPlayerIsBlockedModule (copy)
	if BlockingUtilityModule:IsPlayerBlockedByUserId(Player.UserId) then
		dispatchIfPlayerExists(p3, Player, SetPlayerIsBlockedModule(Player, true))
	end
end

local function getPlayerFriendStatus(p3, LocalPlayer)
	-- upvalues: Players (copy), dispatchIfPlayerExists (copy), SetPlayerFriendStatusModule (copy)
	if LocalPlayer ~= Players.LocalPlayer and LocalPlayer.Parent == Players and Players.LocalPlayer.Parent == Players then
		dispatchIfPlayerExists(p3, LocalPlayer, SetPlayerFriendStatusModule(LocalPlayer, Players.LocalPlayer:GetFriendStatus(LocalPlayer)))
	end
end

return function(Player)
	-- upvalues: FFlagReplacePlayerIconRoduxWithSignal (copy), PlayerPermissionsModule (copy), PlayerIconInfoStore (copy), getGroupsPermissionsInfo (copy), getGameCreator (copy), getPlayerIsBlocked (copy), getPlayerFriendStatus (copy), isInExperienceNameEnabled (copy)
	return function(p3)
		-- upvalues: FFlagReplacePlayerIconRoduxWithSignal (upval), Player (copy), PlayerPermissionsModule (upval), PlayerIconInfoStore (upval), getGroupsPermissionsInfo (upval), getGameCreator (upval), getPlayerIsBlocked (upval), getPlayerFriendStatus (upval), isInExperienceNameEnabled (upval)
		if FFlagReplacePlayerIconRoduxWithSignal then
			coroutine.wrap(function()
				-- upvalues: Player (upval), PlayerPermissionsModule (upval), PlayerIconInfoStore (upval), getGroupsPermissionsInfo (upval), p3 (copy), getGameCreator (upval), isInExperienceNameEnabled (upval)
				if isInExperienceNameEnabled(Player) then
					PlayerIconInfoStore.setPlayerIconInfo(Player.UserId, {
						isPlaceOwner = false,
						avatarIcon = nil,
						specialGroupIcon = nil
					})
				else
					coroutine.wrap(getGroupsPermissionsInfo)(p3, Player)
					coroutine.wrap(getGameCreator)(p3, Player)
				end
			end)()
		else
			coroutine.wrap(getGroupsPermissionsInfo)(p3, Player)
			coroutine.wrap(getGameCreator)(p3, Player)
		end
		coroutine.wrap(getPlayerIsBlocked)(p3, Player)
		coroutine.wrap(getPlayerFriendStatus)(p3, Player)
	end
end