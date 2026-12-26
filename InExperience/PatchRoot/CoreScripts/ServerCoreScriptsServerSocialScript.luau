-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.8ms ]]

local HttpService = game:GetService("HttpService")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local _ = game:GetService("RunService")
local Chat = game:GetService("Chat")
local TextChatService = game:GetService("TextChatService")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
game:DefineFastFlag("EnableSetUserBlocklistInitialized", false)
local FFlagInExperienceRequestProfileSettingsModule = require(RobloxGui.Modules.Common.Flags.FFlagInExperienceRequestProfileSettings)
local FStringRccInExperienceNameEnabledAllowListModule = require(RobloxGui.Modules.Common.Flags.FStringRccInExperienceNameEnabledAllowList)
local UseNewDirectChatAPI = game:DefineFastFlag("UseNewDirectChatAPI", false)
local EnableCreatePartyNudge = game:DefineFastFlag("EnableCreatePartyNudge", false)
local EnableCreatePartyNudgeWithVersion = game:DefineFastFlag("EnableCreatePartyNudgeWithVersion", false)
local EnablePartyMemberInviteNudge = game:DefineFastFlag("EnablePartyMemberInviteNudge", false)
local FFlagEnablePartyNudgeAfterJoin = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnablePartyNudgeAfterJoin
local FFlagShowFriendJoinedYouToastForNonReferredJoins = require(CorePackages.Workspace.Packages.SharedFlags).FFlagShowFriendJoinedYouToastForNonReferredJoins
local FFlagBadgeVisibilitySettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBadgeVisibilitySettingEnabled
local FFlagEnableModerateChatRemoteEvent = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableModerateChatRemoteEvent
local FFlagEnableSummarySystemMessageOnLua = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableSummarySystemMessageOnLua
local FFlagAIRephraseSettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagAIRephraseSettingEnabled
local FFlagChatSummariesSettingEnabled = require(CorePackages.Workspace.Packages.SharedFlags).FFlagChatSummariesSettingEnabled
local ProfileSettingsSlidingWindowRateLimit = game:DefineFastFlag("ProfileSettingsSlidingWindowRateLimit", false)
local ProfileSettingsRateLimitSeconds = game:DefineFastInt("ProfileSettingsRateLimitSeconds", 5)
local ProfileSettingsMaxRequestsPerWindow = game:DefineFastInt("ProfileSettingsMaxRequestsPerWindow", 3)
local ProfileSettingsRateLimitWindowSeconds = game:DefineFastInt("ProfileSettingsRateLimitWindowSeconds", 60)
local DisableRCCAntiHarrasmentAllowList = game:DefineFastFlag("DisableRCCAntiHarrasmentAllowList", false)
local ShouldShowFriendJoinedPlayerToastModule = require(RobloxGui.Modules.Server.shouldShowFriendJoinedPlayerToast)
local PartyInviteNudgeModule = require(RobloxGui.Modules.Server.PartyInviteNudge)
local GatePrivateServerNudge = game:DefineFastFlag("GatePrivateServerNudge", false)
local T = {}
local Config = {
	Admin = { GroupId = 1200769 },
	Intern = { GroupId = 2868472, GroupRank = 100 },
	Star = { GroupId = 4199740 },
	SpanishLocalizationExpert = { GroupId = 4265462, GroupRank = 252 },
	BrazilianLocalizationExpert = { GroupId = 4265456, GroupRank = 252 },
	FrenchLocalizationExpert = { GroupId = 4265443, GroupRank = 252 },
	GermanLocalizationExpert = { GroupId = 4265449, GroupRank = 252 }
}

if game.CreatorType == Enum.CreatorType.Group then
	Config.PlaceCreator = { GroupRank = 255, GroupId = game.CreatorId }
end
local T1 = {}
local T2 = {}
local T3 = {}
local CurrentTimes = {}
local T4 = {}
game:DefineFastInt("MaxBlockListSize", 500)
local CanChatWith = Instance.new("RemoteEvent")
CanChatWith.Name = "CanChatWith"
CanChatWith.Parent = RobloxReplicatedStorage
local SetPlayerBlockList = Instance.new("RemoteEvent")
SetPlayerBlockList.Name = "SetPlayerBlockList"
SetPlayerBlockList.Parent = RobloxReplicatedStorage
local UpdatePlayerBlockList = Instance.new("RemoteEvent")
UpdatePlayerBlockList.Name = "UpdatePlayerBlockList"
UpdatePlayerBlockList.Parent = RobloxReplicatedStorage
local NewPlayerGroupDetails = Instance.new("RemoteEvent")
NewPlayerGroupDetails.Name = "NewPlayerGroupDetails"
NewPlayerGroupDetails.Parent = RobloxReplicatedStorage
local NewPlayerCanManageDetails = Instance.new("RemoteEvent")
NewPlayerCanManageDetails.Name = "NewPlayerCanManageDetails"
NewPlayerCanManageDetails.Parent = RobloxReplicatedStorage
local SendPlayerBlockList = Instance.new("RemoteEvent")
SendPlayerBlockList.Name = "SendPlayerBlockList"
SendPlayerBlockList.Parent = RobloxReplicatedStorage
local UpdateLocalPlayerBlockList = Instance.new("RemoteEvent")
UpdateLocalPlayerBlockList.Name = "UpdateLocalPlayerBlockList"
UpdateLocalPlayerBlockList.Parent = RobloxReplicatedStorage
local SendPlayerProfileSettings = Instance.new("RemoteEvent")
SendPlayerProfileSettings.Name = "SendPlayerProfileSettings"
SendPlayerProfileSettings.Parent = RobloxReplicatedStorage
local RequestPlayerProfileSettings = nil

if FFlagInExperienceRequestProfileSettingsModule then
	RequestPlayerProfileSettings = Instance.new("RemoteEvent")
	RequestPlayerProfileSettings.Name = "RequestPlayerProfileSettings"
	RequestPlayerProfileSettings.Parent = RobloxReplicatedStorage
end
local UpdatePlayerProfileSettings = nil

if FFlagBadgeVisibilitySettingEnabled then
	UpdatePlayerProfileSettings = Instance.new("RemoteEvent")
	UpdatePlayerProfileSettings.Name = "UpdatePlayerProfileSettings"
	UpdatePlayerProfileSettings.Parent = RobloxReplicatedStorage
end
local ShowFriendJoinedPlayerToast = nil
local ShowPlayerJoinedFriendsToast = nil

if FFlagEnablePartyNudgeAfterJoin then
	ShowPlayerJoinedFriendsToast = Instance.new("RemoteEvent")
	ShowPlayerJoinedFriendsToast.Name = "ShowPlayerJoinedFriendsToast"
	ShowPlayerJoinedFriendsToast.Parent = RobloxReplicatedStorage
end
if FFlagEnablePartyNudgeAfterJoin or FFlagShowFriendJoinedYouToastForNonReferredJoins then
	ShowFriendJoinedPlayerToast = Instance.new("RemoteEvent")
	ShowFriendJoinedPlayerToast.Name = "ShowFriendJoinedPlayerToast"
	ShowFriendJoinedPlayerToast.Parent = RobloxReplicatedStorage
end
local CreateOrJoinParty = Instance.new("RemoteEvent")
CreateOrJoinParty.Name = "CreateOrJoinParty"
CreateOrJoinParty.Parent = RobloxReplicatedStorage
local ModerateChatSettingUpdated = nil

if FFlagEnableModerateChatRemoteEvent then
	ModerateChatSettingUpdated = Instance.new("RemoteEvent")
	ModerateChatSettingUpdated.Name = "ModerateChatSettingUpdated"
	ModerateChatSettingUpdated.Parent = RobloxReplicatedStorage
end
local ExpChatFeatureValueChanged = nil

if FFlagEnableSummarySystemMessageOnLua or FFlagAIRephraseSettingEnabled or FFlagChatSummariesSettingEnabled then
	ExpChatFeatureValueChanged = Instance.new("RemoteEvent")
	ExpChatFeatureValueChanged.Name = "ExpChatFeatureValueChanged"
	ExpChatFeatureValueChanged.Parent = RobloxReplicatedStorage
end
local T5 = {}

local function verifyUserId(UserId): boolean --[[ Line: 174 | Recovered 1 call inlined by the compiler ]]
	return type(UserId) == "number"
end

local function verifyBlockList(UserIds): boolean
	if #UserIds == 0 or game:GetFastInt("MaxBlockListSize") < #UserIds then
		return false
	end
	for _, UserId in pairs(UserIds) do
		if type(UserId) ~= "number" then
			return false
		end
	end
	return true
end

local function sendPlayerAllGroupDetails(Player) --[[ Line: 191 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: NewPlayerGroupDetails (copy), T1 (copy)
	NewPlayerGroupDetails:FireClient(Player, T1)
end

local function getPlayerGroupDetails(Player)
	-- upvalues: Config (copy), T1 (copy), NewPlayerGroupDetails (copy)
	local T = {}
	
	for i, PlaceCreator in pairs(Config) do
		if PlaceCreator.GroupRank == nil then
			local Success1, Result1 = pcall(function()
				-- upvalues: Player (copy), PlaceCreator (copy)
				return Player:IsInGroupAsync(PlaceCreator.GroupId)
			end)
			T[i] = Success1 and Result1
		else
			local Success, Result = pcall(function(): boolean
				-- upvalues: Player (copy), PlaceCreator (copy)
				local RankInGroupAsync = Player:GetRankInGroupAsync(PlaceCreator.GroupId)
				
				return PlaceCreator.GroupRank <= RankInGroupAsync
			end)
			T[i] = Success and Result
		end
	end
	if Player.Parent then
		local Text = tostring(Player.UserId)
		T1[Text] = T
		NewPlayerGroupDetails:FireAllClients({ [Text] = T })
	end
end

local function sendCanChatWith(Player: Player)
	-- upvalues: Players (copy), UseNewDirectChatAPI (copy), TextChatService (copy), CanChatWith (copy), Chat (copy)
	local T = {}
	
	for _, Player1 in ipairs(Players:GetPlayers()) do
		if UseNewDirectChatAPI then
			local Success, Result = pcall(function()
				-- upvalues: TextChatService (upval), Player (copy), Player1 (copy)
				return TextChatService:CanUsersDirectChatAsync(Player.UserId, { Player1.UserId })
			end)
			T[Player1.UserId] = Success and #Result > 0
			CanChatWith:FireClient(Player1, { [Player.UserId] = Success and #Result > 0 })
		else
			local Success1, Result1 = pcall(function()
				-- upvalues: Chat (upval), Player (copy), Player1 (copy)
				return Chat:CanUsersChatAsync(Player.UserId, Player1.UserId)
			end)
			T[Player1.userId] = Success1 and Result1
			CanChatWith:FireClient(Player1, { [Player.userId] = Success1 and Result1 })
		end
	end
	CanChatWith:FireClient(Player, T)
end

local function sendPlayerAllCanManage(Player)
	-- upvalues: T2 (copy), NewPlayerCanManageDetails (copy)
	for i, Value in pairs(T2) do
		NewPlayerCanManageDetails:FireClient(Player, i, Value)
	end
end

local function getPlayerCanManage(Player: Player)
	-- upvalues: T2 (copy), NewPlayerCanManageDetails (copy)
	if Player.UserId <= 0 or not Player.Parent then return end
	local Flag = false
	local Success, Result = pcall(Player.GetCanManageAsync, Player)
	
	if Success and Result then
		Flag = true
	end
	local Text = tostring(Player.UserId)
	T2[Text] = Flag
	NewPlayerCanManageDetails:FireAllClients(Text, Flag)
end

local function sendPlayerBlockList(Player: Player)
	-- upvalues: Players (copy), UpdateLocalPlayerBlockList (copy), SendPlayerBlockList (copy)
	if Player.UserId <= 0 then return end
	local function scanAndSendBlockList(Enabled)
		-- upvalues: Player (copy), Players (upval), UpdateLocalPlayerBlockList (upval), SendPlayerBlockList (upval)
		if not Player.Parent then return end
		local T = {}
		
		for _, Player1 in Players:GetPlayers() do
			if Player1 ~= Player then
				if Player:HasBlockedPlayer(Player1.UserId) then
					T[Player1.UserId] = true
				end
				if Enabled and Player1:HasBlockedPlayer(Player.UserId) then
					UpdateLocalPlayerBlockList:FireClient(Player1, Player.UserId, true)
				end
			end
		end
		SendPlayerBlockList:FireClient(Player, T)
	end
	
	local Flag = false
	Player.BlockListChanged:Connect(function()
		-- upvalues: Flag (ref), scanAndSendBlockList (copy)
		if Flag then
			scanAndSendBlockList(false)
		else
			scanAndSendBlockList(true)
			Flag = true
		end
	end)
	
	if Player:GetBlockListInitialized() then
		scanAndSendBlockList(true)
		Flag = true
	end
end

local function sendPlayerAllInExperienceNameEnabled(Player)
	-- upvalues: T3 (copy), SendPlayerProfileSettings (copy)
	for i, IsInExperienceNameEnabled in pairs(T3) do
		SendPlayerProfileSettings:FireClient(Player, i, { isInExperienceNameEnabled = IsInExperienceNameEnabled })
	end
end

local function _(Player: Player)
	-- upvalues: Url (copy), HttpRbxApiService (copy), HttpService (copy)
	return pcall(function()
		-- upvalues: Player (copy), Url (upval), HttpRbxApiService (upval), HttpService (upval)
		return HttpService:JSONDecode((HttpRbxApiService:GetAsyncFullUrl(Url.APIS_URL .. `user-profile-api/v1/user/profiles/rcc/settings?userId={Player.UserId}`, Enum.ThrottlingPriority.Default, Enum.HttpRequestType.Players)))
	end)
end

local function Callback(Player: Player)
	-- upvalues: FStringRccInExperienceNameEnabledAllowListModule (copy), DisableRCCAntiHarrasmentAllowList (copy), Url (copy), HttpRbxApiService (copy), HttpService (copy), T3 (copy), SendPlayerProfileSettings (copy)
	if Player.UserId <= 0 then return end
	local IsInExperienceNameEnabled = false
	
	if FStringRccInExperienceNameEnabledAllowListModule.isAllowListedUserId(Player.UserId) or DisableRCCAntiHarrasmentAllowList then
		local Success, Result = pcall(function()
			-- upvalues: Player (copy), Url (upval), HttpRbxApiService (upval), HttpService (upval)
			return HttpService:JSONDecode((HttpRbxApiService:GetAsyncFullUrl(Url.APIS_URL .. `user-profile-api/v1/user/profiles/rcc/settings?userId={Player.UserId}`, Enum.ThrottlingPriority.Default, Enum.HttpRequestType.Players)))
		end)
		
		if Success and Result then
			IsInExperienceNameEnabled = Result.isSettingsEnabled and (Result.userProfileSettings and Result.userProfileSettings.isInExperienceNameEnabled)
		end
	end
	local Text = tostring(Player.UserId)
	T3[Text] = IsInExperienceNameEnabled
	SendPlayerProfileSettings:FireAllClients(Text, { isInExperienceNameEnabled = IsInExperienceNameEnabled })
end

if FFlagInExperienceRequestProfileSettingsModule then
	RequestPlayerProfileSettings.OnServerEvent:Connect(function(Player: Player)
		-- upvalues: T3 (copy), SendPlayerProfileSettings (copy), Callback (copy)
		local Text = tostring(Player.UserId)
		local Entry = T3[Text]
		
		if Entry == nil then
			coroutine.wrap(Callback)(Player)
		else
			SendPlayerProfileSettings:FireClient(Player, Text, { isInExperienceNameEnabled = Entry })
		end
	end)
end
local function v65(InviterId, InviteeId, NudgeType)
	-- upvalues: Url (copy), HttpService (copy), EnableCreatePartyNudgeWithVersion (copy), GatePrivateServerNudge (copy), HttpRbxApiService (copy)
	return pcall(function()
		-- upvalues: Url (upval), HttpService (upval), InviterId (copy), InviteeId (copy), NudgeType (copy), EnableCreatePartyNudgeWithVersion (upval), GatePrivateServerNudge (upval), HttpRbxApiService (upval)
		return HttpService:JSONDecode((HttpRbxApiService:PostAsyncFullUrl(string.format(Url.APIS_URL .. "group-up/v1/create-party-nudge"), (HttpService:JSONEncode({
			inviterId = InviterId,
			inviteeId = InviteeId,
			nudgeType = NudgeType,
			placeId = game.PlaceId,
			gameInstanceId = game.JobId,
			universeId = game.GameId,
			version = if EnableCreatePartyNudgeWithVersion then 1 else nil,
			privateServerId = if GatePrivateServerNudge then game.PrivateServerId else nil,
			privateServerOwnerId = if GatePrivateServerNudge then game.PrivateServerOwnerId else nil
		})))))
	end)
end

local function canCreatePartyNudge(p1)
	-- upvalues: PartyInviteNudgeModule (copy)
	return if p1 then p1.PartyId == "" and PartyInviteNudgeModule.isOnPartySupportedDevice(p1) else false
end

local function Callback1(Player: Player)
	-- upvalues: Players (copy), FFlagEnablePartyNudgeAfterJoin (copy), EnableCreatePartyNudge (copy), PartyInviteNudgeModule (copy), Url (copy), HttpService (copy), EnableCreatePartyNudgeWithVersion (copy), GatePrivateServerNudge (copy), HttpRbxApiService (copy), CreateOrJoinParty (copy), EnablePartyMemberInviteNudge (copy), ShowPlayerJoinedFriendsToast (ref), v65 (copy), FFlagShowFriendJoinedYouToastForNonReferredJoins (copy), ShouldShowFriendJoinedPlayerToastModule (copy), ShowFriendJoinedPlayerToast (ref)
	local Player1 = nil
	local Players1 = Players:GetPlayers()
	
	for _, Player2 in Players1 do
		if Player2.UserId == Player.FollowUserId then
			Player1 = Player2
			break
		end
	end
	local Enabled = false
	
	if FFlagEnablePartyNudgeAfterJoin and EnableCreatePartyNudge and (if Player1 and Player1.PartyId == "" then PartyInviteNudgeModule.isOnPartySupportedDevice(Player1) else false) and (if Player and Player.PartyId == "" then PartyInviteNudgeModule.isOnPartySupportedDevice(Player) else false) then
		local UserId = Player.UserId
		local UserId1 = Player1.UserId
		local NudgeType = "OneToOneNudgeInExperience"
		local Result
		Enabled, Result = pcall(function()
			-- upvalues: Url (upval), HttpService (upval), UserId (copy), UserId1 (copy), NudgeType (copy), EnableCreatePartyNudgeWithVersion (upval), GatePrivateServerNudge (upval), HttpRbxApiService (upval)
			return HttpService:JSONDecode((HttpRbxApiService:PostAsyncFullUrl(string.format(Url.APIS_URL .. "group-up/v1/create-party-nudge"), (HttpService:JSONEncode({
				inviterId = UserId,
				inviteeId = UserId1,
				nudgeType = NudgeType,
				placeId = game.PlaceId,
				gameInstanceId = game.JobId,
				universeId = game.GameId,
				version = if EnableCreatePartyNudgeWithVersion then 1 else nil,
				privateServerId = if GatePrivateServerNudge then game.PrivateServerId else nil,
				privateServerOwnerId = if GatePrivateServerNudge then game.PrivateServerOwnerId else nil
			})))))
		end)
		
		if Enabled and Result and Result.shouldAutoCreateOrJoinGroupUp then
			CreateOrJoinParty:FireClient(Player, "PartyNudge", Result.nudge)
		end
	end
	local Flag = false
	local TryCreateResult = false
	
	if EnablePartyMemberInviteNudge and FFlagEnablePartyNudgeAfterJoin and EnableCreatePartyNudge then
		if not Enabled and #Players1 > 0 then
			ShowPlayerJoinedFriendsToast:FireClient(Player)
			Flag = true
		end
		TryCreateResult = PartyInviteNudgeModule.tryCreate(Player1, Player, v65)
	end
	if not Enabled and #Players1 > 0 then
		if Player1 and not TryCreateResult and (not FFlagShowFriendJoinedYouToastForNonReferredJoins or ShouldShowFriendJoinedPlayerToastModule(Player)) then
			ShowFriendJoinedPlayerToast:FireClient(Player1, Player)
		end
		if FFlagEnablePartyNudgeAfterJoin and not Flag then
			ShowPlayerJoinedFriendsToast:FireClient(Player)
		end
	end
end

local function onPlayerAdded(Player: Player)
	-- upvalues: sendPlayerBlockList (copy), NewPlayerGroupDetails (copy), T1 (copy), getPlayerGroupDetails (copy), sendPlayerAllInExperienceNameEnabled (copy), Callback (copy), sendPlayerAllCanManage (copy), getPlayerCanManage (copy), sendCanChatWith (copy), FFlagEnablePartyNudgeAfterJoin (copy), FFlagShowFriendJoinedYouToastForNonReferredJoins (copy), Callback1 (copy), sendPlayerAllGroupDetails (copy)
	coroutine.wrap(sendPlayerBlockList)(Player)
	sendPlayerAllGroupDetails(Player)
	
	if Player.UserId > 0 then
		coroutine.wrap(getPlayerGroupDetails)(Player)
	end
	sendPlayerAllInExperienceNameEnabled(Player)
	coroutine.wrap(Callback)(Player)
	sendPlayerAllCanManage(Player)
	coroutine.wrap(getPlayerCanManage)(Player)
	sendCanChatWith(Player)
	
	if FFlagEnablePartyNudgeAfterJoin or FFlagShowFriendJoinedYouToastForNonReferredJoins then
		coroutine.wrap(Callback1)(Player)
	end
end

SetPlayerBlockList.OnServerEvent:Connect(function(Player, UserIds)
	-- upvalues: verifyBlockList (copy)
	if game:GetFastFlag("EnableSetUserBlocklistInitialized") then
		Player:SetBlockListInitialized()
	end
	if type(UserIds) == "table" and verifyBlockList(UserIds) then
		Player:AddToBlockList(UserIds)
	end
end)
UpdatePlayerBlockList.OnServerEvent:Connect(function(Player, UserId, Blocked)
	-- upvalues: verifyUserId (copy)
	if type(Blocked) == "boolean" and verifyUserId(UserId) then
		Player:UpdatePlayerBlocked(UserId, Blocked)
	end
end)

if FFlagBadgeVisibilitySettingEnabled then
	UpdatePlayerProfileSettings.OnServerEvent:Connect(function(Player, p1)
		-- upvalues: ProfileSettingsSlidingWindowRateLimit (copy), T4 (copy), ProfileSettingsRateLimitWindowSeconds (copy), ProfileSettingsMaxRequestsPerWindow (copy), CurrentTimes (copy), ProfileSettingsRateLimitSeconds (copy), T3 (copy), SendPlayerProfileSettings (copy)
		if type(p1) ~= "table" then return end
		local T = {}
		
		if type(p1.isInExperienceNameEnabled) ~= "boolean" then return end
		T.isInExperienceNameEnabled = p1.isInExperienceNameEnabled
		local Text = tostring(Player.UserId)
		local CurrentTime = tick()
		
		if ProfileSettingsSlidingWindowRateLimit then
			if not T4[Text] then
				T4[Text] = {}
			end
			local Entry = T4[Text]
			local CurrentTimeDelta = CurrentTime - ProfileSettingsRateLimitWindowSeconds
			
			for i = #Entry, 1, -1 do
				if Entry[i] < CurrentTimeDelta then
					table.remove(Entry, i)
				end
			end
			if ProfileSettingsMaxRequestsPerWindow <= #Entry then return end
			table.insert(Entry, CurrentTime)
		else
			local CurrentTime1: number = CurrentTimes[Text]
			
			if CurrentTime1 and CurrentTime - CurrentTime1 < ProfileSettingsRateLimitSeconds then return end
			CurrentTimes[Text] = CurrentTime
		end
		T3[Text] = T.isInExperienceNameEnabled
		SendPlayerProfileSettings:FireAllClients(Text, T)
	end)
end
if FFlagEnableModerateChatRemoteEvent then
	ModerateChatSettingUpdated.OnServerEvent:Connect(function(Player: Player, p1)
		-- upvalues: TextChatService (copy), ModerateChatSettingUpdated (ref)
		if typeof(p1) == "boolean" and TextChatService:setModerationModeEnabled(Player.UserId, p1) then
			ModerateChatSettingUpdated:FireClient(Player, p1)
		end
	end)
end
if FFlagEnableSummarySystemMessageOnLua or FFlagAIRephraseSettingEnabled or FFlagChatSummariesSettingEnabled then
	TextChatService.ExpChatFeatureValueChanged:Connect(function(UserId, FeatureName, FeatureValue)
		-- upvalues: Players (copy), ExpChatFeatureValueChanged (ref)
		local Player = Players:GetPlayerByUserId(UserId)
		
		if Player then
			ExpChatFeatureValueChanged:FireClient(Player, UserId, FeatureName, FeatureValue)
		end
	end)
end
Players.PlayerAdded:connect(onPlayerAdded)

for _, Player in pairs(Players:GetPlayers()) do
	onPlayerAdded(Player)
end
Players.PlayerRemoving:connect(function(Player)
	-- upvalues: T (copy), T5 (copy), T1 (copy), T2 (copy), T3 (copy), FFlagBadgeVisibilitySettingEnabled (copy), ProfileSettingsSlidingWindowRateLimit (copy), T4 (copy), CurrentTimes (copy)
	local Text = tostring(Player.UserId)
	
	if T[Text] then
		T[Text] = nil
		T5[Text] = nil
	end
	if T1[Text] then
		T1[Text] = nil
	end
	if T2[Text] ~= nil then
		T2[Text] = nil
	end
	if T3[Text] ~= nil then
		T3[Text] = nil
	end
	if FFlagBadgeVisibilitySettingEnabled then
		if ProfileSettingsSlidingWindowRateLimit then
			if T4[Text] ~= nil then
				T4[Text] = nil
			end
		elseif CurrentTimes[Text] ~= nil then
			CurrentTimes[Text] = nil
		end
	end
end)

local function Callback2() end

for _, RemoteEvent in ipairs(RobloxReplicatedStorage:GetChildren()) do
	if RemoteEvent:IsA("RemoteEvent") then
		RemoteEvent.OnServerEvent:Connect(Callback2)
	end
end