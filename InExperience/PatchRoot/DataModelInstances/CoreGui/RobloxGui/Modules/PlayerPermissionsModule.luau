-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local Module = {}
local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local _ = RobloxGui:WaitForChild("Modules")
local CorePackages = game:GetService("CorePackages")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local _ = UserSettings().GameSettings
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local FFlagBadgeVisibilitySettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBadgeVisibilitySettingEnabled
local FFlagInExperienceRequestProfileSettingsModule = require(RobloxGui.Modules.Common.Flags.FFlagInExperienceRequestProfileSettings)
local VerifiedBadgeDisplayStore = require(CorePackages.Workspace.Packages.UserProfiles).Stores.VerifiedBadgeDisplayStore
local FFlagEnableVerifiedBadgeStore = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableVerifiedBadgeStore
local Module1 = {}
Module1.__index = Module1

function Module1.new(Player)
	-- upvalues: Module1 (copy)
	local Meta = setmetatable({}, Module1)
	Meta.player = Player
	Meta.pendingGroupData = {}
	Meta.pendingCanManage = {}
	Meta.pendingProfileSettings = {}
	Meta.groupData = nil
	Meta.canManage = nil
	Meta.profileSettings = nil
	
	return Meta
end

function Module1:getGroupDataAsync()
	if self.groupData then
		return self.groupData
	else
		table.insert(self.pendingGroupData, (coroutine.running()))
		coroutine.yield()
		
		return self.groupData
	end
end

function Module1:getCanManageAsync()
	if self.canManage == nil then
		table.insert(self.pendingCanManage, (coroutine.running()))
		coroutine.yield()
		
		return self.canManage
	else
		return self.canManage
	end
end

function Module1:getProfileSettingsAsync()
	if self.profileSettings == nil then
		table.insert(self.pendingProfileSettings, (coroutine.running()))
		coroutine.yield()
		
		return self.profileSettings
	else
		return self.profileSettings
	end
end

function Module1:setGroupData(GroupData)
	self.groupData = GroupData
	local PendingGroupData = self.pendingGroupData
	self.pendingGroupData = {}
	
	for _, Value in pairs(PendingGroupData) do
		coroutine.resume(Value)
	end
end

function Module1:setCanManage(p1)
	self.canManage = if p1 then true else false
	local PendingCanManage = self.pendingCanManage
	self.pendingCanManage = {}
	
	for _, Value in pairs(PendingCanManage) do
		coroutine.resume(Value)
	end
end

function Module1:setProfileSettings(ProfileSettings)
	self.profileSettings = ProfileSettings
	local PendingProfileSettings = self.pendingProfileSettings
	self.pendingProfileSettings = {}
	
	for _, PendingProfileSetting in pairs(PendingProfileSettings) do
		coroutine.resume(PendingProfileSetting)
	end
end

function Module1.destroy(p2)
	for _, Value in pairs(p2.pendingGroupData) do
		coroutine.resume(Value)
	end
	for _, Value1 in pairs(p2.pendingCanManage) do
		coroutine.resume(Value1)
	end
	for _, PendingProfileSetting in pairs(p2.pendingProfileSettings) do
		coroutine.resume(PendingProfileSetting)
	end
end

local NewResults = {}

local function getPlayerInfo(Player)
	-- upvalues: NewResults (copy), Module1 (copy)
	local NewResult = NewResults[Player]
	
	if not NewResult and Player.Parent ~= nil then
		NewResult = Module1.new(Player)
		NewResults[Player] = NewResult
	end
	return NewResult
end

spawn(function()
	-- upvalues: Players (copy), NewResults (copy), Module1 (copy)
	game:GetService("RobloxReplicatedStorage"):WaitForChild("NewPlayerGroupDetails", math.huge).OnClientEvent:Connect(function(...)
		-- upvalues: Players (upval), NewResults (upval), Module1 (upval)
		local List = { ... }
		
		if #List == 1 then
			for i, Value in pairs(List[1]) do
				local Player1 = Players:GetPlayerByUserId((tonumber(i)))
				
				if Player1 then
					local NewResult = NewResults[Player1]
					
					if not NewResult and Player1.Parent ~= nil then
						NewResult = Module1.new(Player1)
						NewResults[Player1] = NewResult
					end
					if NewResult then
						NewResult:setGroupData(Value)
					end
				end
			end
		else
			local Item = List[2]
			local Player = Players:GetPlayerByUserId((tonumber(List[1])))
			
			if Player then
				local NewResult = NewResults[Player]
				
				if not NewResult and Player.Parent ~= nil then
					NewResult = Module1.new(Player)
					NewResults[Player] = NewResult
				end
				if NewResult then
					NewResult:setGroupData(Item)
				end
			end
		end
	end)
end)
coroutine.wrap(function()
	-- upvalues: Players (copy), NewResults (copy), Module1 (copy)
	game:GetService("RobloxReplicatedStorage"):WaitForChild("NewPlayerCanManageDetails", math.huge).OnClientEvent:Connect(function(p3, p4)
		-- upvalues: Players (upval), NewResults (upval), Module1 (upval)
		local Player = Players:GetPlayerByUserId((tonumber(p3)))
		
		if Player then
			local NewResult = NewResults[Player]
			
			if not NewResult and Player.Parent ~= nil then
				NewResult = Module1.new(Player)
				NewResults[Player] = NewResult
			end
			if NewResult then
				NewResult:setCanManage(p4)
			end
		end
	end)
end)()
coroutine.wrap(function()
	-- upvalues: Players (copy), NewResults (copy), Module1 (copy), FFlagEnableVerifiedBadgeStore (copy), VerifiedBadgeDisplayStore (copy), FFlagInExperienceRequestProfileSettingsModule (copy)
	local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
	RobloxReplicatedStorage:WaitForChild("SendPlayerProfileSettings", math.huge).OnClientEvent:Connect(function(p3, ProfileSettings)
		-- upvalues: Players (upval), NewResults (upval), Module1 (upval), FFlagEnableVerifiedBadgeStore (upval), VerifiedBadgeDisplayStore (upval)
		local Player = Players:GetPlayerByUserId((tonumber(p3)))
		
		if Player then
			local NewResult = NewResults[Player]
			
			if not NewResult and Player.Parent ~= nil then
				NewResult = Module1.new(Player)
				NewResults[Player] = NewResult
			end
			if NewResult then
				NewResult:setProfileSettings(ProfileSettings)
			end
			if FFlagEnableVerifiedBadgeStore and ProfileSettings.isInExperienceNameEnabled ~= nil then
				VerifiedBadgeDisplayStore.get().setBadgeVisibility(Player.UserId, not ProfileSettings.isInExperienceNameEnabled)
			end
		end
	end)
	
	if FFlagInExperienceRequestProfileSettingsModule then
		RobloxReplicatedStorage:WaitForChild("RequestPlayerProfileSettings", math.huge):FireServer()
	end
end)()
Players.PlayerRemoving:Connect(function(Player)
	-- upvalues: NewResults (copy)
	if NewResults[Player] then
		local NewResult = NewResults[Player]
		NewResults[Player] = nil
		NewResult:destroy()
	end
end)

local function NewInGroupFunctionFactory(p3)
	-- upvalues: NewResults (copy), Module1 (copy)
	return function(Player): boolean
		-- upvalues: NewResults (upval), Module1 (upval), p3 (copy)
		local NewResult = NewResults[Player]
		
		if not NewResult and Player.Parent ~= nil then
			NewResult = Module1.new(Player)
			NewResults[Player] = NewResult
		end
		if NewResult then
			local GroupDataAsync = NewResult:getGroupDataAsync()
			
			if GroupDataAsync and GroupDataAsync[p3] then
				return true
			end
		end
		return false
	end
end

local Str = "SpanishLocalizationExpert"
local Str1 = "BrazilianLocalizationExpert"
local Str2 = "FrenchLocalizationExpert"
local Str3 = "GermanLocalizationExpert"
local List = {
	function(Player): boolean
		-- upvalues: NewResults (copy), Module1 (copy), Str (copy)
		local NewResult = NewResults[Player]
		
		if not NewResult and Player.Parent ~= nil then
			NewResult = Module1.new(Player)
			NewResults[Player] = NewResult
		end
		if NewResult then
			local GroupDataAsync = NewResult:getGroupDataAsync()
			
			if GroupDataAsync and GroupDataAsync[Str] then
				return true
			end
		end
		return false
	end,
	function(Player): boolean
		-- upvalues: NewResults (copy), Module1 (copy), Str1 (copy)
		local NewResult = NewResults[Player]
		
		if not NewResult and Player.Parent ~= nil then
			NewResult = Module1.new(Player)
			NewResults[Player] = NewResult
		end
		if NewResult then
			local GroupDataAsync = NewResult:getGroupDataAsync()
			
			if GroupDataAsync and GroupDataAsync[Str1] then
				return true
			end
		end
		return false
	end,
	function(Player): boolean
		-- upvalues: NewResults (copy), Module1 (copy), Str2 (copy)
		local NewResult = NewResults[Player]
		
		if not NewResult and Player.Parent ~= nil then
			NewResult = Module1.new(Player)
			NewResults[Player] = NewResult
		end
		if NewResult then
			local GroupDataAsync = NewResult:getGroupDataAsync()
			
			if GroupDataAsync and GroupDataAsync[Str2] then
				return true
			end
		end
		return false
	end,
	function(Player): boolean
		-- upvalues: NewResults (copy), Module1 (copy), Str3 (copy)
		local NewResult = NewResults[Player]
		
		if not NewResult and Player.Parent ~= nil then
			NewResult = Module1.new(Player)
			NewResults[Player] = NewResult
		end
		if NewResult then
			local GroupDataAsync = NewResult:getGroupDataAsync()
			
			if GroupDataAsync and GroupDataAsync[Str3] then
				return true
			end
		end
		return false
	end
}

local function NewIsLocalizationExpertFunctionFactory()
	-- upvalues: List (copy)
	return function(p3): boolean
		-- upvalues: List (upval)
		for i = 1, #List do
			if List[i](p3) then
				return true
			end
		end
		return false
	end
end

local function IsPlaceOwnerFunctionFactory() --[[ Line: 246 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewResults (copy), Module1 (copy)
	if game.CreatorType == Enum.CreatorType.Group then
		local Str = "PlaceCreator"
		
		return function(Player): boolean
			-- upvalues: NewResults (upval), Module1 (upval), Str (copy)
			local NewResult = NewResults[Player]
			
			if not NewResult and Player.Parent ~= nil then
				NewResult = Module1.new(Player)
				NewResults[Player] = NewResult
			end
			if NewResult then
				local GroupDataAsync = NewResult:getGroupDataAsync()
				
				if GroupDataAsync and GroupDataAsync[Str] then
					return true
				end
			end
			return false
		end
	else
		return function(Player): boolean
			return Player.UserId == game.CreatorId
		end
	end
end

local function CanPlayerManagePlace(Player)
	-- upvalues: NewResults (copy), Module1 (copy)
	local NewResult = NewResults[Player]
	
	if not NewResult and Player.Parent ~= nil then
		NewResult = Module1.new(Player)
		NewResults[Player] = NewResult
	end
	return NewResult and NewResult:getCanManageAsync() or false
end

local function IsPlayerInExperienceNameEnabled(Player)
	-- upvalues: NewResults (copy), Module1 (copy)
	local NewResult = NewResults[Player]
	
	if not NewResult and Player.Parent ~= nil then
		NewResult = Module1.new(Player)
		NewResults[Player] = NewResult
	end
	if NewResult then
		local ProfileSettingsAsync = NewResult:getProfileSettingsAsync()
		
		if ProfileSettingsAsync then
			return ProfileSettingsAsync.isInExperienceNameEnabled
		end
	end
	return false
end

local function SetPlayerInExperienceNameEnabled(_, IsInExperienceNameEnabled)
	-- upvalues: Url (copy), HttpService (copy), HttpRbxApiService (copy)
	pcall(function()
		-- upvalues: Url (upval), HttpService (upval), IsInExperienceNameEnabled (copy), HttpRbxApiService (upval)
		local UpdatePlayerProfileSettings = game:GetService("RobloxReplicatedStorage"):WaitForChild("UpdatePlayerProfileSettings", math.huge)
		HttpRbxApiService:PostAsyncFullUrl(Url.APIS_URL .. "user-profile-api/v1/user/profiles/settings", HttpService:JSONEncode({
			userProfileSettings = { isInExperienceNameEnabled = IsInExperienceNameEnabled }
		}), Enum.ThrottlingPriority.Default, Enum.HttpContentType.ApplicationJson, Enum.HttpRequestType.Players)
		UpdatePlayerProfileSettings:FireServer({ isInExperienceNameEnabled = IsInExperienceNameEnabled })
	end)
end

local Str4 = "Admin"

function Module.IsPlayerAdminAsync(Player): boolean
	-- upvalues: NewResults (copy), Module1 (copy), Str4 (copy)
	local NewResult = NewResults[Player]
	
	if not NewResult and Player.Parent ~= nil then
		NewResult = Module1.new(Player)
		NewResults[Player] = NewResult
	end
	if NewResult then
		local GroupDataAsync = NewResult:getGroupDataAsync()
		
		if GroupDataAsync and GroupDataAsync[Str4] then
			return true
		end
	end
	return false
end

local Str5 = "Intern"

function Module.IsPlayerInternAsync(Player): boolean
	-- upvalues: NewResults (copy), Module1 (copy), Str5 (copy)
	local NewResult = NewResults[Player]
	
	if not NewResult and Player.Parent ~= nil then
		NewResult = Module1.new(Player)
		NewResults[Player] = NewResult
	end
	if NewResult then
		local GroupDataAsync = NewResult:getGroupDataAsync()
		
		if GroupDataAsync and GroupDataAsync[Str5] then
			return true
		end
	end
	return false
end

local Str6 = "Star"

function Module.IsPlayerStarAsync(Player): boolean
	-- upvalues: NewResults (copy), Module1 (copy), Str6 (copy)
	local NewResult = NewResults[Player]
	
	if not NewResult and Player.Parent ~= nil then
		NewResult = Module1.new(Player)
		NewResults[Player] = NewResult
	end
	if NewResult then
		local GroupDataAsync = NewResult:getGroupDataAsync()
		
		if GroupDataAsync and GroupDataAsync[Str6] then
			return true
		end
	end
	return false
end

function Module.IsPlayerLocalizationExpertAsync(p3): boolean
	-- upvalues: List (copy)
	for i = 1, #List do
		if List[i](p3) then
			return true
		end
	end
	return false
end


local IsPlaceOwnerFunctionFactory1: (any) -> boolean = IsPlaceOwnerFunctionFactory()
Module.IsPlayerPlaceOwnerAsync = IsPlaceOwnerFunctionFactory1
Module.CanPlayerManagePlaceAsync = CanPlayerManagePlace
Module.IsPlayerInExperienceNameEnabledAsync = IsPlayerInExperienceNameEnabled

if FFlagBadgeVisibilitySettingEnabled then
	Module.SetPlayerInExperienceNameEnabled = SetPlayerInExperienceNameEnabled
end
return Module