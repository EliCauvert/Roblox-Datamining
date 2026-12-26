-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 12.2ms ]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Chat = game:GetService("Chat")
local ChatServiceModule = require(script:WaitForChild("ChatService"))
local ChatSettingsModule = require(Chat:WaitForChild("ClientChatModules"):WaitForChild("ChatSettings"))
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref), Chat (copy)
	ChatLocalizationModule = require(Chat.ClientChatModules.ChatLocalization)
end)
ChatLocalizationModule = ChatLocalizationModule or {}
local MaxChannelNameCheckLength = ChatSettingsModule.MaxChannelNameCheckLength or 50
local MaximumMessageLength = ChatSettingsModule.MaximumMessageLength

if not ChatLocalizationModule.FormatMessageToSend or not ChatLocalizationModule.LocalizeFormattedMessage then
	function ChatLocalizationModule:FormatMessageToSend(_, Formatted)
		return Formatted
	end
end
local NewInstances = {}
local DefaultChatSystemChatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")

if not DefaultChatSystemChatEvents then
	DefaultChatSystemChatEvents = Instance.new("Folder")
	DefaultChatSystemChatEvents.Name = "DefaultChatSystemChatEvents"
	DefaultChatSystemChatEvents.Archivable = false
	DefaultChatSystemChatEvents.Parent = ReplicatedStorage
end
local function validateMessageLength(Text): boolean
	-- upvalues: MaximumMessageLength (copy)
	return not (MaximumMessageLength * 6 < Text:len()) and (utf8.len(Text) ~= nil and not (MaximumMessageLength < utf8.len(utf8.nfcnormalize(Text))))
end

local function validateChannelNameLength(Text): boolean
	-- upvalues: MaxChannelNameCheckLength (copy)
	return not (MaxChannelNameCheckLength * 6 < Text:len()) and (utf8.len(Text) ~= nil and not (MaxChannelNameCheckLength < utf8.len(utf8.nfcnormalize(Text))))
end

local function emptyFunction() end

local function GetObjectWithNameAndType(Folder, Name, ClassName)
	for _, Child in pairs(Folder:GetChildren()) do
		if Child:IsA(ClassName) and Child.Name == Name then
			return Child
		end
	end
	return nil
end

local function CreateIfDoesntExist(Folder, Name, ClassName) --[[ Line: 91 | Recovered 11 calls inlined by the compiler ]]
	-- upvalues: GetObjectWithNameAndType (copy), NewInstances (copy)
	local ObjectWithNameAndType = GetObjectWithNameAndType(Folder, Name, ClassName)
	
	if not ObjectWithNameAndType then
		ObjectWithNameAndType = Instance.new(ClassName)
		ObjectWithNameAndType.Name = Name
		ObjectWithNameAndType.Parent = Folder
	end
	NewInstances[Name] = ObjectWithNameAndType
	
	return ObjectWithNameAndType
end

local function CreateEventIfItDoesntExist(Parent, Name)
	-- upvalues: GetObjectWithNameAndType (copy), NewInstances (copy), emptyFunction (copy)
	local RemoteEvent = GetObjectWithNameAndType(Parent, Name, "RemoteEvent")
	
	if not RemoteEvent then
		RemoteEvent = Instance.new("RemoteEvent")
		RemoteEvent.Name = Name
		RemoteEvent.Parent = Parent
	end
	NewInstances[Name] = RemoteEvent
	RemoteEvent.OnServerEvent:Connect(emptyFunction)
	
	return RemoteEvent
end

local Folder = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder, "OnNewMessage", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder1 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder1, "OnMessageDoneFiltering", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder2 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder2, "OnNewSystemMessage", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder3 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder3, "OnChannelJoined", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder4 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder4, "OnChannelLeft", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder5 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder5, "OnMuted", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder6 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder6, "OnUnmuted", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder7 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder7, "OnMainChannelSet", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder8 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder8, "ChannelNameColorUpdated", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder9 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder9, "SayMessageRequest", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder10 = DefaultChatSystemChatEvents
CreateIfDoesntExist(Folder10, "SetBlockedUserIdsRequest", "RemoteEvent").OnServerEvent:Connect(emptyFunction)
local Folder11 = DefaultChatSystemChatEvents
local GetInitDataRequest = GetObjectWithNameAndType(Folder11, "GetInitDataRequest", "RemoteFunction")

if not GetInitDataRequest then
	GetInitDataRequest = Instance.new("RemoteFunction")
	GetInitDataRequest.Name = "GetInitDataRequest"
	GetInitDataRequest.Parent = Folder11
end
NewInstances.GetInitDataRequest = GetInitDataRequest
local Folder12 = DefaultChatSystemChatEvents
local MutePlayerRequest = GetObjectWithNameAndType(Folder12, "MutePlayerRequest", "RemoteFunction")

if not MutePlayerRequest then
	MutePlayerRequest = Instance.new("RemoteFunction")
	MutePlayerRequest.Name = "MutePlayerRequest"
	MutePlayerRequest.Parent = Folder12
end
NewInstances.MutePlayerRequest = MutePlayerRequest
local Folder13 = DefaultChatSystemChatEvents
local UnMutePlayerRequest = GetObjectWithNameAndType(Folder13, "UnMutePlayerRequest", "RemoteFunction")

if not UnMutePlayerRequest then
	UnMutePlayerRequest = Instance.new("RemoteFunction")
	UnMutePlayerRequest.Name = "UnMutePlayerRequest"
	UnMutePlayerRequest.Parent = Folder13
end
NewInstances.UnMutePlayerRequest = UnMutePlayerRequest
local NewInstances1 = NewInstances

local function CreatePlayerSpeakerObject(Player: Player)
	-- upvalues: ChatServiceModule (copy), NewInstances1 (ref)
	if ChatServiceModule:GetSpeaker(Player.Name) then
		ChatServiceModule:RemoveSpeaker(Player.Name)
	end
	local InternalAddSpeakerWithPlayerObjectResult = ChatServiceModule:InternalAddSpeakerWithPlayerObject(Player.Name, Player, false)
	
	for _, Value in pairs(ChatServiceModule:GetAutoJoinChannelList()) do
		InternalAddSpeakerWithPlayerObjectResult:JoinChannel(Value.Name)
	end
	InternalAddSpeakerWithPlayerObjectResult:InternalAssignEventFolder(NewInstances1)
	InternalAddSpeakerWithPlayerObjectResult.ChannelJoined:connect(function(p1, p2)
		-- upvalues: ChatServiceModule (upval), InternalAddSpeakerWithPlayerObjectResult (ref), NewInstances1 (upval), Player (copy)
		local HistoryLogForSpeaker = nil
		local ChannelNameColor = nil
		local Channel = ChatServiceModule:GetChannel(p1)
		
		if Channel then
			HistoryLogForSpeaker = Channel:GetHistoryLogForSpeaker(InternalAddSpeakerWithPlayerObjectResult)
			ChannelNameColor = Channel.ChannelNameColor
		end
		NewInstances1.OnChannelJoined:FireClient(Player, p1, p2, HistoryLogForSpeaker, ChannelNameColor)
	end)
	InternalAddSpeakerWithPlayerObjectResult.Muted:connect(function(p1, p2, p3)
		-- upvalues: NewInstances1 (upval), Player (copy)
		NewInstances1.OnMuted:FireClient(Player, p1, p2, p3)
	end)
	InternalAddSpeakerWithPlayerObjectResult.Unmuted:connect(function(p1)
		-- upvalues: NewInstances1 (upval), Player (copy)
		NewInstances1.OnUnmuted:FireClient(Player, p1)
	end)
	ChatServiceModule:InternalFireSpeakerAdded(InternalAddSpeakerWithPlayerObjectResult.Name)
end

NewInstances1.SayMessageRequest.OnServerEvent:connect(function(Player, p1, p2)
	-- upvalues: validateMessageLength (copy), validateChannelNameLength (copy), ChatServiceModule (copy)
	if type(p1) ~= "string" then return end
	if not validateMessageLength(p1) then return end
	if type(p2) ~= "string" then return end
	if not validateChannelNameLength(p2) then return end
	local Speaker = ChatServiceModule:GetSpeaker(Player.Name)
	
	if Speaker then
		return Speaker:SayMessage(p1, p2)
	else
		return nil
	end
end)

function NewInstances1.MutePlayerRequest.OnServerInvoke(Player, p1): boolean?
	-- upvalues: ChatServiceModule (copy)
	if type(p1) ~= "string" then return end
	local Speaker = ChatServiceModule:GetSpeaker(Player.Name)
	
	if Speaker then
		local Speaker1 = ChatServiceModule:GetSpeaker(p1)
		
		if Speaker1 then
			Speaker:AddMutedSpeaker(Speaker1.Name)
			
			return true
		end
	end
	return false
end

function NewInstances1.UnMutePlayerRequest.OnServerInvoke(Player, p1): boolean?
	-- upvalues: ChatServiceModule (copy)
	if type(p1) ~= "string" then return end
	local Speaker = ChatServiceModule:GetSpeaker(Player.Name)
	
	if Speaker then
		local Speaker1 = ChatServiceModule:GetSpeaker(p1)
		
		if Speaker1 then
			Speaker:RemoveMutedSpeaker(Speaker1.Name)
			
			return true
		end
	end
	return false
end

local T = {}
Players.PlayerAdded:connect(function(Player)
	-- upvalues: T (copy), ChatServiceModule (copy)
	for i, Value in pairs(T) do
		local Speaker = ChatServiceModule:GetSpeaker(i.Name)
		
		if Speaker then
			for i1 = 1, #Value do
				if Value[i1] == Player.UserId then
					Speaker:AddMutedSpeaker(Player.Name)
				end
			end
		end
	end
end)
Players.PlayerRemoving:connect(function(Player)
	-- upvalues: T (copy)
	T[Player] = nil
end)
NewInstances1.SetBlockedUserIdsRequest.OnServerEvent:Connect(function(Player, p1)
	-- upvalues: ChatServiceModule (copy), Players (copy), T (copy)
	if type(p1) ~= "table" then return end
	local List = {}
	local Speaker = ChatServiceModule:GetSpeaker(Player.Name)
	
	if Speaker then
		for i = 1, math.min(#p1, 50) do
			if type(p1[i]) == "number" then
				table.insert(List, p1[i])
				local Player1 = Players:GetPlayerByUserId(p1[i])
				
				if Player1 then
					Speaker:AddMutedSpeaker(Player1.Name)
				end
			end
		end
		T[Player] = List
	end
end)

function NewInstances1.GetInitDataRequest.OnServerInvoke(Player)
	-- upvalues: ChatServiceModule (copy), CreatePlayerSpeakerObject (copy)
	local Speaker = ChatServiceModule:GetSpeaker(Player.Name)
	
	if not Speaker or not Speaker:GetPlayer() then
		CreatePlayerSpeakerObject(Player)
		Speaker = ChatServiceModule:GetSpeaker(Player.Name)
	end
	local Config = { Channels = {}, SpeakerExtraData = {} }
	
	for _, Value in pairs(Speaker:GetChannelList()) do
		local Channel = ChatServiceModule:GetChannel(Value)
		
		if Channel then
			table.insert(Config.Channels, {
				Value,
				Channel:GetWelcomeMessageForSpeaker(Speaker),
				Channel:GetHistoryLogForSpeaker(Speaker),
				Channel.ChannelNameColor
			})
		end
	end
	for _, Value in pairs(ChatServiceModule:GetSpeakerList()) do
		Config.SpeakerExtraData[Value] = ChatServiceModule:GetSpeaker(Value).ExtraData
	end
	return Config
end

local function DoJoinCommand(p2, Segment, p3)
	-- upvalues: ChatServiceModule (copy), ChatLocalizationModule (ref)
	local Speaker = ChatServiceModule:GetSpeaker(p2)
	local Channel = ChatServiceModule:GetChannel(Segment)
	
	if Speaker then
		if not Channel then
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatServiceRunner_ChannelDoesNotExist", "Channel '" .. Segment .. "' does not exist.", "RBX_NAME", Segment), p3)
		elseif not Channel.Joinable then
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatServiceRunner_YouCannotJoinChannel", "You cannot join channel '" .. Segment .. "'.", "RBX_NAME", Segment), p3)
		else
			if Speaker:IsInChannel(Channel.Name) then
				Speaker:SetMainChannel(Channel.Name)
				Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_SwitchChannel_NowInChannel", string.format("You are now chatting in channel: '%s'", Channel.Name), "RBX_NAME", Channel.Name), Channel.Name)
			else
				Speaker:JoinChannel(Channel.Name)
			end
		end
	end
end

local function DoLeaveCommand(p2, Segment, p3)
	-- upvalues: ChatServiceModule (copy), ChatLocalizationModule (ref)
	local Speaker = ChatServiceModule:GetSpeaker(p2)
	local Channel = ChatServiceModule:GetChannel(Segment)
	
	if Speaker then
		if not Speaker:IsInChannel(Segment) then
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatServiceRunner_YouAreNotInChannel", "You are not in channel '" .. Segment .. "'.", "RBX_NAME", Segment), p3)
		elseif Channel.Leavable then
			Speaker:LeaveChannel(Channel.Name)
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatService_YouHaveLeftChannel", string.format("You have left channel '%s'", Segment), "RBX_NAME", Channel.Name), "System")
		else
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatServiceRunner_YouCannotLeaveChannel", "You cannot leave channel '" .. Segment .. "'.", "RBX_NAME", Segment), p3)
		end
	end
end

ChatServiceModule:RegisterProcessCommandsFunction("default_commands", function(p2, Text: string, p3): boolean
	-- upvalues: DoJoinCommand (copy), DoLeaveCommand (copy)
	if string.sub(Text, 1, 6):lower() == "/join " then
		DoJoinCommand(p2, string.sub(Text, 7), p3)
		
		return true
	elseif string.sub(Text, 1, 3):lower() == "/j " then
		DoJoinCommand(p2, string.sub(Text, 4), p3)
		
		return true
	elseif string.sub(Text, 1, 7):lower() == "/leave " then
		DoLeaveCommand(p2, string.sub(Text, 8), p3)
		
		return true
	elseif string.sub(Text, 1, 3):lower() == "/l " then
		DoLeaveCommand(p2, string.sub(Text, 4), p3)
		
		return true
	else
		return false
	end
end)

if ChatSettingsModule.GeneralChannelName and ChatSettingsModule.GeneralChannelName ~= "" then
	local AddChannelResult = ChatServiceModule:AddChannel(ChatSettingsModule.GeneralChannelName)
	AddChannelResult.Leavable = false
	AddChannelResult.AutoJoin = true
	AddChannelResult:RegisterGetWelcomeMessageFunction(function(p2): string?
		-- upvalues: RunService (copy), Chat (copy)
		if RunService:IsStudio() then
			return nil
		end
		local Player = p2:GetPlayer()
		
		if Player then
			local Success, Result = pcall(function()
				-- upvalues: Chat (upval), Player (copy)
				return Chat:CanUserChatAsync(Player.UserId)
			end)
			
			if Success and not Result then
				return ""
			end
		end
	end)
end
local System = ChatServiceModule:AddChannel("System")
System.Leavable = false
System.AutoJoin = true
System.WelcomeMessage = ChatLocalizationModule:FormatMessageToSend("GameChat_ChatServiceRunner_SystemChannelWelcomeMessage", "This channel is for system and game notifications.")
System.SpeakerJoined:connect(function(p2)
	-- upvalues: System (copy)
	System:MuteSpeaker(p2)
end)

local function TryRunModule(ModuleScript)
	-- upvalues: ChatServiceModule (copy)
	if ModuleScript:IsA("ModuleScript") then
		local Module: (any) -> () = require(ModuleScript)
		
		if type(Module) == "function" then
			Module(ChatServiceModule)
		end
	end
end

local ChatModules = Chat:WaitForChild("ChatModules")
ChatModules.ChildAdded:connect(function(Child)
	-- upvalues: TryRunModule (copy)
	local Success, Result = pcall(TryRunModule, Child)
	
	if not Success and Result then
		print("Error running module " .. Child.Name .. ": " .. Result)
	end
end)

for _, Child in pairs(ChatModules:GetChildren()) do
	local Success, Result = pcall(TryRunModule, Child)
	
	if not Success and Result then
		print("Error running module " .. Child.Name .. ": " .. Result)
	end
end
Players.PlayerRemoving:connect(function(Player)
	-- upvalues: ChatServiceModule (copy)
	if ChatServiceModule:GetSpeaker(Player.Name) then
		ChatServiceModule:RemoveSpeaker(Player.Name)
	end
end)