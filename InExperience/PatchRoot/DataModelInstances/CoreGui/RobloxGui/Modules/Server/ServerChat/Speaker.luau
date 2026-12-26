-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.6ms ]]

local Module = {}
local RunService = game:GetService("RunService")
local ChatSettingsModule = require(game:GetService("Chat"):WaitForChild("ClientChatModules"):WaitForChild("ChatSettings"))
local _ = script.Parent
local Result1 = nil
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
Result1 = Success and Result
local Success1, Result2 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
local _ = Success1 and Result2

local function ShallowCopy(List)
	local T = {}
	
	for i, Value in pairs(List) do
		T[i] = Value
	end
	return T
end

local T = {}
local Set = {
	eDestroyed = true,
	eSaidMessage = true,
	eReceivedMessage = true,
	eReceivedUnfilteredMessage = true,
	eMessageDoneFiltering = true,
	eReceivedSystemMessage = true,
	eChannelJoined = true,
	eChannelLeft = true,
	eMuted = true,
	eUnmuted = true,
	eExtraDataUpdated = true,
	eMainChannelSet = true,
	eChannelNameColorUpdated = true
}
local Config = {
	Destroyed = "eDestroyed",
	SaidMessage = "eSaidMessage",
	ReceivedMessage = "eReceivedMessage",
	ReceivedUnfilteredMessage = "eReceivedUnfilteredMessage",
	RecievedUnfilteredMessage = "eReceivedUnfilteredMessage",
	MessageDoneFiltering = "eMessageDoneFiltering",
	ReceivedSystemMessage = "eReceivedSystemMessage",
	ChannelJoined = "eChannelJoined",
	ChannelLeft = "eChannelLeft",
	Muted = "eMuted",
	Unmuted = "eUnmuted",
	ExtraDataUpdated = "eExtraDataUpdated",
	MainChannelSet = "eMainChannelSet",
	ChannelNameColorUpdated = "eChannelNameColorUpdated"
}

function T.__index(p1, p2)
	-- upvalues: T (copy), Set (copy), Config (copy)
	local RawValue = rawget(T, p2)
	
	if RawValue then
		return RawValue
	end
	if Set[p2] and not rawget(p1, p2) then
		rawset(p1, p2, Instance.new("BindableEvent"))
	end
	local Setting = Config[p2]
	
	if Setting and not rawget(p1, p2) then
		local RawValue1 = rawget(p1, Setting)
		
		if not RawValue1 then
			RawValue1 = Instance.new("BindableEvent")
			rawset(p1, Setting, RawValue1)
		end
		rawset(p1, p2, RawValue1.Event)
	end
	return (rawget(p1, p2))
end

function T.LazyFire(p1, p2, ...)
	local RawValue = rawget(p1, p2)
	
	if RawValue then
		RawValue:Fire(...)
	end
end

function T.SayMessage(p1, p2, Text: string, p3)
	if p1.ChatService:InternalDoProcessCommands(p1.Name, p2, Text) then return end
	if not Text then return end
	local Channel = p1.Channels[Text:lower()]
	
	if not Channel then return end
	local InternalPostMessageResult = Channel:InternalPostMessage(p1, p2, p3)
	
	if InternalPostMessageResult then
		pcall(function()
			-- upvalues: p1 (copy), InternalPostMessageResult (copy), Text (copy)
			p1:LazyFire("eSaidMessage", InternalPostMessageResult, Text)
		end)
	end
	return InternalPostMessageResult
end

function T.JoinChannel(p1, Text: string)
	if p1.Channels[Text:lower()] then
		warn("Speaker is already in channel \"" .. Text .. "\"")
		
		return
	end
	local Channel = p1.ChatService:GetChannel(Text)
	
	if not Channel then
		error("Channel \"" .. Text .. "\" does not exist!")
	end
	p1.Channels[Text:lower()] = Channel
	Channel:InternalAddSpeaker(p1)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), Channel (copy)
		p1.eChannelJoined:Fire(Channel.Name, Channel:GetWelcomeMessageForSpeaker(p1))
	end)
	
	if not Success and Result then
		print("Error joining channel: " .. Result)
	end
end

function T.LeaveChannel(p1, Text: string)
	if not p1.Channels[Text:lower()] then
		warn("Speaker is not in channel \"" .. Text .. "\"")
		
		return
	end
	local Channel = p1.Channels[Text:lower()]
	p1.Channels[Text:lower()] = nil
	Channel:InternalRemoveSpeaker(p1)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), Channel (copy)
		p1:LazyFire("eChannelLeft", Channel.Name)
		
		if p1.PlayerObj then
			p1.EventFolder.OnChannelLeft:FireClient(p1.PlayerObj, Channel.Name)
		end
	end)
	
	if not Success and Result then
		print("Error leaving channel: " .. Result)
	end
end

function T.IsInChannel(p1, Text: string): boolean
	return p1.Channels[Text:lower()] ~= nil
end

function T.GetChannelList(p1)
	local Names = {}
	
	for _, Channel in pairs(p1.Channels) do
		table.insert(Names, Channel.Name)
	end
	return Names
end

function T.SendMessage(p2, p3, Text: string, p4, p5)
	-- upvalues: RunService (copy)
	local Channel = p2.Channels[Text:lower()]
	
	if Channel then
		Channel:SendMessageToSpeaker(p3, p2.Name, p4, p5)
		
		return
	end
	if RunService:IsStudio() then
		warn(string.format("Speaker '%s' is not in channel '%s' and cannot receive a message in it.", p2.Name, Text))
	end
end

function T.SendSystemMessage(p2, p3, Text: string, p4)
	-- upvalues: RunService (copy)
	local Channel = p2.Channels[Text:lower()]
	
	if Channel then
		Channel:SendSystemMessageToSpeaker(p3, p2.Name, p4)
		
		return
	end
	if RunService:IsStudio() then
		warn(string.format("Speaker '%s' is not in channel '%s' and cannot receive a system message in it.", p2.Name, Text))
	end
end

function T.GetPlayer(p2)
	return p2.PlayerObj
end

function T.GetNameForDisplay(p2)
	-- upvalues: ChatSettingsModule (copy)
	if ChatSettingsModule.PlayerDisplayNamesEnabled then
		local Player = p2:GetPlayer()
		
		return if Player then Player.DisplayName else p2.Name
	else
		return p2.Name
	end
end

function T.SetExtraData(p2, p3, p4)
	p2.ExtraData[p3] = p4
	p2:LazyFire("eExtraDataUpdated", p3, p4)
end

function T.GetExtraData(p2, p3)
	return p2.ExtraData[p3]
end

function T.SetMainChannel(p2, p3)
	local Success, Result = pcall(function()
		-- upvalues: p2 (copy), p3 (copy)
		p2:LazyFire("eMainChannelSet", p3)
		
		if p2.PlayerObj then
			p2.EventFolder.OnMainChannelSet:FireClient(p2.PlayerObj, p3)
		end
	end)
	
	if not Success and Result then
		print("Error setting main channel: " .. Result)
	end
end

function T.AddMutedSpeaker(p2, Text: string)
	p2.MutedSpeakers[Text:lower()] = true
end

function T.RemoveMutedSpeaker(p2, Text: string)
	p2.MutedSpeakers[Text:lower()] = false
end

function T.IsSpeakerMuted(p2, Text: string)
	return p2.MutedSpeakers[Text:lower()]
end

function T.InternalDestroy(p2)
	for _, Channel in pairs(p2.Channels) do
		Channel:InternalRemoveSpeaker(p2)
	end
	p2.eDestroyed:Fire()
	p2.EventFolder = nil
	p2.eDestroyed:Destroy()
	p2.eSaidMessage:Destroy()
	p2.eReceivedMessage:Destroy()
	p2.eReceivedUnfilteredMessage:Destroy()
	p2.eMessageDoneFiltering:Destroy()
	p2.eReceivedSystemMessage:Destroy()
	p2.eChannelJoined:Destroy()
	p2.eChannelLeft:Destroy()
	p2.eMuted:Destroy()
	p2.eUnmuted:Destroy()
	p2.eExtraDataUpdated:Destroy()
	p2.eMainChannelSet:Destroy()
	p2.eChannelNameColorUpdated:Destroy()
end

function T.InternalAssignPlayerObject(p3, PlayerObj)
	p3.PlayerObj = PlayerObj
end

function T.InternalAssignEventFolder(p3, EventFolder)
	p3.EventFolder = EventFolder
end

function T.InternalSendMessage(p3, p4, p5)
	local Success, Result = pcall(function()
		-- upvalues: p3 (copy), p4 (copy), p5 (copy)
		p3:LazyFire("eReceivedUnfilteredMessage", p4, p5)
		
		if p3.PlayerObj then
			p3.EventFolder.OnNewMessage:FireClient(p3.PlayerObj, p4, p5)
		end
	end)
	
	if not Success and Result then
		print("Error sending internal message: " .. Result)
	end
end

function T.InternalSendFilteredMessage(p3, p4, p5)
	local Success, Result = pcall(function()
		-- upvalues: p3 (copy), p4 (copy), p5 (copy)
		p3:LazyFire("eReceivedMessage", p4, p5)
		p3:LazyFire("eMessageDoneFiltering", p4, p5)
		
		if p3.PlayerObj then
			p3.EventFolder.OnMessageDoneFiltering:FireClient(p3.PlayerObj, p4, p5)
		end
	end)
	
	if not Success and Result then
		print("Error sending internal filtered message: " .. Result)
	end
end

function T.InternalSendFilteredMessageWithTranslatedFilterResult(p3, List, p4, TextFilterTranslatedResult)
	-- upvalues: Result1 (ref)
	local T = {}
	
	for i, Value in pairs(List) do
		T[i] = Value
	end
	local FilterResult = T.FilterResult
	local Player = p3:GetPlayer()
	local TranslationForLocale = if Player == nil then nil else TextFilterTranslatedResult:GetTranslationForLocale(Player.LocaleId)
	local NonChatStringForBroadcastAsync = ""
	local NonChatStringForBroadcastAsync1 = nil
	pcall(function()
		-- upvalues: T (copy), Player (copy), NonChatStringForBroadcastAsync (ref), FilterResult (copy), TranslationForLocale (copy), NonChatStringForBroadcastAsync1 (ref)
		if not T.IsFilterResult then
			NonChatStringForBroadcastAsync = FilterResult
		elseif Player then
			NonChatStringForBroadcastAsync = FilterResult:GetChatForUserAsync(Player.UserId)
			
			if TranslationForLocale then
				NonChatStringForBroadcastAsync1 = TranslationForLocale:GetChatForUserAsync(Player.UserId)
			end
		else
			NonChatStringForBroadcastAsync = FilterResult:GetNonChatStringForBroadcastAsync()
			
			if TranslationForLocale then
				NonChatStringForBroadcastAsync1 = TranslationForLocale:GetNonChatStringForBroadcastAsync()
			end
		end
	end)
	
	if Result1 then
		T.Message = NonChatStringForBroadcastAsync
		
		if NonChatStringForBroadcastAsync1 then
			T.TranslatedMessage = NonChatStringForBroadcastAsync1
		end
		T.FilterResult = nil
		p3:InternalSendFilteredMessage(T, p4)
	elseif #NonChatStringForBroadcastAsync > 0 then
		T.Message = NonChatStringForBroadcastAsync
		
		if NonChatStringForBroadcastAsync1 then
			T.TranslatedMessage = NonChatStringForBroadcastAsync1
		end
		T.FilterResult = nil
		p3:InternalSendFilteredMessage(T, p4)
	end
end

function T.InternalSendFilteredMessageWithFilterResult(p5, List, p6)
	-- upvalues: Result1 (ref)
	local T = {}
	
	for i, Value in pairs(List) do
		T[i] = Value
	end
	local FilterResult = T.FilterResult
	local Player = p5:GetPlayer()
	local NonChatStringForBroadcastAsync = ""
	pcall(function()
		-- upvalues: T (copy), Player (copy), NonChatStringForBroadcastAsync (ref), FilterResult (copy)
		if not T.IsFilterResult then
			NonChatStringForBroadcastAsync = FilterResult
			
			return
		end
		if Player then
			NonChatStringForBroadcastAsync = FilterResult:GetChatForUserAsync(Player.UserId)
		else
			NonChatStringForBroadcastAsync = FilterResult:GetNonChatStringForBroadcastAsync()
		end
	end)
	
	if Result1 then
		T.Message = NonChatStringForBroadcastAsync
		T.FilterResult = nil
		p5:InternalSendFilteredMessage(T, p6)
	elseif #NonChatStringForBroadcastAsync > 0 then
		T.Message = NonChatStringForBroadcastAsync
		T.FilterResult = nil
		p5:InternalSendFilteredMessage(T, p6)
	end
end

function T.InternalSendSystemMessage(p7, p8, p9)
	local Success, Result = pcall(function()
		-- upvalues: p7 (copy), p8 (copy), p9 (copy)
		p7:LazyFire("eReceivedSystemMessage", p8, p9)
		
		if p7.PlayerObj then
			p7.EventFolder.OnNewSystemMessage:FireClient(p7.PlayerObj, p8, p9)
		end
	end)
	
	if not Success and Result then
		print("Error sending internal system message: " .. Result)
	end
end

function T.UpdateChannelNameColor(p7, p8, p9)
	p7:LazyFire("eChannelNameColorUpdated", p8, p9)
	
	if p7.PlayerObj then
		p7.EventFolder.ChannelNameColorUpdated:FireClient(p7.PlayerObj, p8, p9)
	end
end

function Module.new(ChatService, Name)
	-- upvalues: T (copy)
	local Meta = setmetatable({}, T)
	Meta.ChatService = ChatService
	Meta.PlayerObj = nil
	Meta.Name = Name
	Meta.ExtraData = {}
	Meta.Channels = {}
	Meta.MutedSpeakers = {}
	Meta.EventFolder = nil
	
	return Meta
end

return Module