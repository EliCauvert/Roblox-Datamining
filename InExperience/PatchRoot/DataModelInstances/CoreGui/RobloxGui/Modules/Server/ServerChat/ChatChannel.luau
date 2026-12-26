-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 16.5ms ]]

local Result1 = false
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserShouldMuteUnfilteredMessage")
end)
Result1 = Success and Result
local Result2_1 = nil
local Success1, Result2 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserRemoveMessageOnTextFilterFailures")
end)
Result2_1 = Success1 and Result2
local Result3_1 = false
local Success2, Result3 = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserIsChatTranslationEnabled2")
end)
Result3_1 = Success2 and Result3
local Module = {}
local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettingsModule = require(ClientChatModules:WaitForChild("ChatSettings"))
local ChatConstantsModule = require(ClientChatModules:WaitForChild("ChatConstants"))
local UtilModule = require(script.Parent:WaitForChild("Util"))
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)
ChatLocalizationModule = ChatLocalizationModule or {}

if not ChatLocalizationModule.FormatMessageToSend or not ChatLocalizationModule.LocalizeFormattedMessage then
	function ChatLocalizationModule:FormatMessageToSend(_, p1)
		return p1
	end
end
local Module1 = {}
Module1.__index = Module1

function Module1.SendSystemMessage(p1, Formatted, p2)
	local InternalCreateMessageObjectResult = p1:InternalCreateMessageObject(Formatted, nil, true, p2)
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy), InternalCreateMessageObjectResult (copy)
		p1.eMessagePosted:Fire(InternalCreateMessageObjectResult)
	end)
	
	if not Success and Result then
		print("Error posting message: " .. Result)
	end
	p1:InternalAddMessageToHistoryLog(InternalCreateMessageObjectResult)
	
	for _, Speaker in pairs(p1.Speakers) do
		Speaker:InternalSendSystemMessage(InternalCreateMessageObjectResult, p1.Name)
	end
	return InternalCreateMessageObjectResult
end

function Module1.SendSystemMessageToSpeaker(p3, GameChatChatChannelMutedInChannel, Name, p4)
	-- upvalues: RunService (copy)
	local Speaker = p3.Speakers[Name]
	
	if Speaker then
		Speaker:InternalSendSystemMessage(p3:InternalCreateMessageObject(GameChatChatChannelMutedInChannel, nil, true, p4), p3.Name)
		
		return
	end
	if RunService:IsStudio() then
		warn(string.format("Speaker '%s' is not in channel '%s' and cannot be sent a system message", Name, p3.Name))
	end
end

function Module1.SendMessageObjToFilters(p3, Message, InternalCreateMessageObjectResult, FromSpeaker)
	local Message1 = InternalCreateMessageObjectResult.Message
	InternalCreateMessageObjectResult.Message = Message
	p3:InternalDoMessageFilter(FromSpeaker.Name, InternalCreateMessageObjectResult, p3.Name)
	p3.ChatService:InternalDoMessageFilter(FromSpeaker.Name, InternalCreateMessageObjectResult, p3.Name)
	local Message2 = InternalCreateMessageObjectResult.Message
	InternalCreateMessageObjectResult.Message = Message1
	
	return Message2
end

function Module1:CanCommunicateByUserId(UserId, SpeakerUserId)
	-- upvalues: RunService (copy), Chat (copy)
	if RunService:IsStudio() then
		return true
	elseif UserId == 0 or SpeakerUserId == 0 then
		return true
	else
		local Success, Result = pcall(function()
			-- upvalues: Chat (upval), UserId (copy), SpeakerUserId (copy)
			return Chat:CanUsersChatAsync(UserId, SpeakerUserId)
		end)
		
		return Success and Result
	end
end

function Module1.CanCommunicate(p3, Speaker, Speaker1)
	local Player = Speaker:GetPlayer()
	local Player1 = Speaker1:GetPlayer()
	
	if Player and Player1 then
		return p3:CanCommunicateByUserId(Player.UserId, Player1.UserId)
	else
		return true
	end
end

function Module1.SendMessageToSpeaker(p3, Message, p4, FromSpeaker, p5)
	-- upvalues: RunService (copy)
	local Speaker = p3.Speakers[p4]
	local Speaker1 = p3.ChatService:GetSpeaker(FromSpeaker)
	
	if Speaker and Speaker1 then
		if Speaker:IsSpeakerMuted(FromSpeaker) then return end
		if not p3:CanCommunicate(Speaker, Speaker1) then return end
		local InternalCreateMessageObjectResult = p3:InternalCreateMessageObject(Message, FromSpeaker, p4 == FromSpeaker, p5)
		local SendMessageObjToFiltersResult = p3:SendMessageObjToFilters(Message, InternalCreateMessageObjectResult, FromSpeaker)
		Speaker:InternalSendMessage(InternalCreateMessageObjectResult, p3.Name)
		local InternalApplyRobloxFilterNewAPIResult, InternalApplyRobloxFilterNewAPIResult2, InternalApplyRobloxFilterNewAPIResult3 = p3.ChatService:InternalApplyRobloxFilterNewAPI(InternalCreateMessageObjectResult.FromSpeaker, SendMessageObjToFiltersResult, p3.Private and Enum.TextFilterContext.PrivateChat or Enum.TextFilterContext.PublicChat)
		
		if InternalApplyRobloxFilterNewAPIResult then
			InternalCreateMessageObjectResult.FilterResult = InternalApplyRobloxFilterNewAPIResult3
			InternalCreateMessageObjectResult.IsFilterResult = InternalApplyRobloxFilterNewAPIResult2
			InternalCreateMessageObjectResult.IsFiltered = true
			Speaker:InternalSendFilteredMessageWithFilterResult(InternalCreateMessageObjectResult, p3.Name)
		end
	elseif RunService:IsStudio() then
		warn(string.format("Speaker '%s' is not in channel '%s' and cannot be sent a message", p4, p3.Name))
	end
end

function Module1.KickSpeaker(p3, Text, p4)
	local Speaker = p3.ChatService:GetSpeaker(Text)
	
	if not Speaker then
		error("Speaker \"" .. Text .. "\" does not exist!")
	end
	local NameForDisplay = Speaker:GetNameForDisplay()
	local Formatted1 = nil
	local Formatted = nil
	
	if p4 then
		Formatted = string.format("You were kicked from '%s' for the following reason(s): %s", p3.Name, p4)
		Formatted1 = string.format("%s was kicked for the following reason(s): %s", NameForDisplay, p4)
	else
		Formatted = string.format("You were kicked from '%s'", p3.Name)
		Formatted1 = string.format("%s was kicked", NameForDisplay)
	end
	p3:SendSystemMessageToSpeaker(Formatted, Text)
	Speaker:LeaveChannel(p3.Name)
	p3:SendSystemMessage(Formatted1)
end

function Module1.MuteSpeaker(p3, Text: string, p4, p5)
	local Speaker = p3.ChatService:GetSpeaker(Text)
	
	if not Speaker then
		error("Speaker \"" .. Text .. "\" does not exist!")
	end
	p3.Mutes[Text:lower()] = if p5 == 0 or p5 == nil then 0 else os.time() + p5
	
	if p4 then
		p3:SendSystemMessage(string.format("%s was muted for the following reason(s): %s", Speaker:GetNameForDisplay(), p4))
	end
	local Success, Result = pcall(function()
		-- upvalues: p3 (copy), Text (copy), p4 (copy), p5 (copy)
		p3.eSpeakerMuted:Fire(Text, p4, p5)
	end)
	
	if not Success and Result then
		print("Error mutting speaker: " .. Result)
	end
	local Speaker1 = p3.ChatService:GetSpeaker(Text)
	
	if Speaker1 then
		local Success1, Result1 = pcall(function()
			-- upvalues: Speaker1 (copy), p3 (copy), p4 (copy), p5 (copy)
			Speaker1.eMuted:Fire(p3.Name, p4, p5)
		end)
		
		if not Success1 and Result1 then
			print("Error mutting speaker: " .. Result1)
		end
	end
end

function Module1.UnmuteSpeaker(p3, Text: string)
	if not p3.ChatService:GetSpeaker(Text) then
		error("Speaker \"" .. Text .. "\" does not exist!")
	end
	p3.Mutes[Text:lower()] = nil
	local Success, Result = pcall(function()
		-- upvalues: p3 (copy), Text (copy)
		p3.eSpeakerUnmuted:Fire(Text)
	end)
	
	if not Success and Result then
		print("Error unmuting speaker: " .. Result)
	end
	local Speaker = p3.ChatService:GetSpeaker(Text)
	
	if Speaker then
		local Success1, Result1 = pcall(function()
			-- upvalues: Speaker (copy), p3 (copy)
			Speaker.eUnmuted:Fire(p3.Name)
		end)
		
		if not Success1 and Result1 then
			print("Error unmuting speaker: " .. Result1)
		end
	end
end

function Module1.IsSpeakerMuted(p3, Name: string): boolean
	return p3.Mutes[Name:lower()] ~= nil
end

function Module1.GetSpeakerList(p3)
	local Names = {}
	
	for _, Speaker in pairs(p3.Speakers) do
		table.insert(Names, Speaker.Name)
	end
	return Names
end

function Module1.RegisterFilterMessageFunction(p4, p5, p6, p7)
	if p4.FilterMessageFunctions:HasFunction(p5) then
		error(string.format("FilterMessageFunction '%s' already exists", p5))
	end
	p4.FilterMessageFunctions:AddFunction(p5, p6, p7)
end

function Module1.FilterMessageFunctionExists(p4, p5)
	return p4.FilterMessageFunctions:HasFunction(p5)
end

function Module1.UnregisterFilterMessageFunction(p4, p5)
	if not p4.FilterMessageFunctions:HasFunction(p5) then
		error(string.format("FilterMessageFunction '%s' does not exists", p5))
	end
	p4.FilterMessageFunctions:RemoveFunction(p5)
end

function Module1.RegisterProcessCommandsFunction(p4, p5, p6, p7)
	if p4.ProcessCommandsFunctions:HasFunction(p5) then
		error(string.format("ProcessCommandsFunction '%s' already exists", p5))
	end
	p4.ProcessCommandsFunctions:AddFunction(p5, p6, p7)
end

function Module1.ProcessCommandsFunctionExists(p4, p5)
	return p4.ProcessCommandsFunctions:HasFunction(p5)
end

function Module1.UnregisterProcessCommandsFunction(p4, p5)
	if not p4.ProcessCommandsFunctions:HasFunction(p5) then
		error(string.format("ProcessCommandsFunction '%s' does not exist", p5))
	end
	p4.ProcessCommandsFunctions:RemoveFunction(p5)
end

local function ShallowCopy(ChatHistory) --[[ Line: 273 | Recovered 1 call inlined by the compiler ]]
	local T = {}
	
	for i, Value in pairs(ChatHistory) do
		T[i] = Value
	end
	return T
end

function Module1.GetHistoryLog(p4)
	-- upvalues: ShallowCopy (copy)
	return ShallowCopy(p4.ChatHistory)
end

function Module1.GetHistoryLogForSpeaker(p4, p5)
	-- upvalues: ChatConstantsModule (copy)
	local UserId = -1
	local Player = p5:GetPlayer()
	
	if Player then
		UserId = Player.UserId
	end
	local List = {}
	
	for i = 1, #p4.ChatHistory do
		if p4:CanCommunicateByUserId(UserId, p4.ChatHistory[i].SpeakerUserId) then
			local T = {}
			
			for i1, Value in pairs(p4.ChatHistory[i]) do
				T[i1] = Value
			end
			if T.MessageType == ChatConstantsModule.MessageTypeDefault or T.MessageType == ChatConstantsModule.MessageTypeMeCommand then
				local FilterResult = T.FilterResult
				
				if T.IsFilterResult then
					if Player then
						T.Message = FilterResult:GetChatForUserAsync(Player.UserId)
					else
						T.Message = FilterResult:GetNonChatStringForBroadcastAsync()
					end
				else
					T.Message = FilterResult
				end
			end
			table.insert(List, T)
		end
	end
	return List
end

function Module1.InternalDestroy(p6)
	for _, Speaker in pairs(p6.Speakers) do
		Speaker:LeaveChannel(p6.Name)
	end
	p6.eDestroyed:Fire()
	p6.eDestroyed:Destroy()
	p6.eMessagePosted:Destroy()
	p6.eSpeakerJoined:Destroy()
	p6.eSpeakerLeft:Destroy()
	p6.eSpeakerMuted:Destroy()
	p6.eSpeakerUnmuted:Destroy()
end

function Module1.InternalDoMessageFilter(p7, Name, p8, Name1)
	for i, Value, _ in p7.FilterMessageFunctions:GetIterator() do
		local Success, Result = pcall(function()
			-- upvalues: Value (copy), Name (copy), p8 (copy), Name1 (copy)
			Value(Name, p8, Name1)
		end)
		
		if not Success then
			warn(string.format("DoMessageFilter Function '%s' failed for reason: %s", i, Result))
		end
	end
end

function Module1.InternalDoProcessCommands(p9, Name, Message, Name1): boolean
	for i, Value, _ in p9.ProcessCommandsFunctions:GetIterator() do
		local Success, Result = pcall(function()
			-- upvalues: Value (copy), Name (copy), Message (copy), Name1 (copy)
			local ValueResult = Value(Name, Message, Name1)
			
			if type(ValueResult) ~= "boolean" then
				error("Process command functions must return a bool")
			end
			return ValueResult
		end)
		
		if not Success then
			warn(string.format("DoProcessCommands Function '%s' failed for reason: %s", i, Result))
		elseif Result then
			return true
		end
	end
	return false
end

function getLanguageCodeFromLocale(Text: string)
	local v1 = string.gmatch(Text, "[^-]+")()
	
	return if v1 then v1 else "en"
end

function Module1.InternalPostMessage(p10, p11, Message, p12)
	-- upvalues: ChatLocalizationModule (ref), Chat (copy), Result1 (ref), Result3_1 (ref), Result2_1 (ref)
	if p10:InternalDoProcessCommands(p11.Name, Message, p10.Name) then
		return false
	end
	local Mutes = p10.Mutes
	local Lowered = p11.Name:lower()
	
	if Mutes[Lowered] ~= nil then
		local Mutes1 = p10.Mutes
		local Lowered1 = p11.Name:lower()
		local Mute: number = Mutes1[Lowered1]
		
		if not (Mute > 0 and Mute < os.time()) then
			p10:SendSystemMessageToSpeaker(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatChannel_MutedInChannel", "You are muted and cannot talk in this channel"), p11.Name)
			
			return false
		end
		p10:UnmuteSpeaker(p11.Name)
	end
	local InternalCreateMessageObjectResult = p10:InternalCreateMessageObject(Message, p11.Name, false, p12)
	InternalCreateMessageObjectResult.Message = Message
	local InvokeChatResult = nil
	pcall(function()
		-- upvalues: InvokeChatResult (ref), Chat (upval), InternalCreateMessageObjectResult (ref)
		InvokeChatResult = Chat:InvokeChatCallback(Enum.ChatCallbackType.OnServerReceivingMessage, InternalCreateMessageObjectResult)
	end)
	InternalCreateMessageObjectResult.Message = nil
	
	if InvokeChatResult then
		if InvokeChatResult.ShouldDeliver == false then
			return false
		end
		InternalCreateMessageObjectResult = InvokeChatResult
	end
	local SendMessageObjToFiltersResult = p10:SendMessageObjToFilters(Message, InternalCreateMessageObjectResult, p11)
	local Names = {}
	
	for _, Speaker in pairs(p10.Speakers) do
		if not Speaker:IsSpeakerMuted(p11.Name) and p10:CanCommunicate(p11, Speaker) then
			table.insert(Names, Speaker.Name)
			
			if Speaker.Name ~= p11.Name then
				Speaker:InternalSendMessage(InternalCreateMessageObjectResult, p10.Name)
				continue
			end
			local T = {}
			
			for i, Value in pairs(InternalCreateMessageObjectResult) do
				T[i] = Value
			end
			if Result1 then
				T.Message = string.rep("_", InternalCreateMessageObjectResult.MessageLengthUtf8 or InternalCreateMessageObjectResult.MessageLength)
			else
				T.Message = SendMessageObjToFiltersResult
			end
			T.IsFiltered = true
			Speaker:InternalSendMessage(T, p10.Name)
		end
	end
	local Success, Result = pcall(function()
		-- upvalues: p10 (copy), InternalCreateMessageObjectResult (ref)
		p10.eMessagePosted:Fire(InternalCreateMessageObjectResult)
	end)
	
	if not Success and Result then
		print("Error posting message: " .. Result)
	end
	local PrivateChat = p10.Private and Enum.TextFilterContext.PrivateChat or Enum.TextFilterContext.PublicChat
	local v1 = nil
	
	if Result3_1 then
		local List = {}
		local T = {}
		
		for _, Speaker in pairs(p10.Speakers) do
			local Player = Speaker:GetPlayer()
			
			if Player ~= nil and Player.LocaleId ~= nil then
				T[getLanguageCodeFromLocale(Player.LocaleId)] = true
			end
		end
		for i1, _ in T do
			table.insert(List, i1)
		end
		local InternalApplyRobloxFilterAndTranslateResult, InternalApplyRobloxFilterAndTranslateResult2, InternalApplyRobloxFilterAndTranslateResult3 = p10.ChatService:InternalApplyRobloxFilterAndTranslate(InternalCreateMessageObjectResult.FromSpeaker, List, SendMessageObjToFiltersResult, PrivateChat)
		
		if InternalApplyRobloxFilterAndTranslateResult then
			if InternalApplyRobloxFilterAndTranslateResult2 then
				InternalCreateMessageObjectResult.FilterResult = InternalApplyRobloxFilterAndTranslateResult3.SourceText
			else
				InternalCreateMessageObjectResult.FilterResult = InternalApplyRobloxFilterAndTranslateResult3
			end
			InternalCreateMessageObjectResult.IsFilterResult = InternalApplyRobloxFilterAndTranslateResult2
			
			if InternalApplyRobloxFilterAndTranslateResult2 then
				v1 = InternalApplyRobloxFilterAndTranslateResult3
			end
		else
			if not Result2_1 then
				return false
			end
			InternalCreateMessageObjectResult.IsFilterResult = false
			InternalCreateMessageObjectResult.FilterResult = ""
			InternalCreateMessageObjectResult.MessageLength = 0
		end
	else
		local InternalApplyRobloxFilterNewAPIResult, InternalApplyRobloxFilterNewAPIResult2, InternalApplyRobloxFilterNewAPIResult3 = p10.ChatService:InternalApplyRobloxFilterNewAPI(InternalCreateMessageObjectResult.FromSpeaker, SendMessageObjToFiltersResult, PrivateChat)
		
		if InternalApplyRobloxFilterNewAPIResult then
			InternalCreateMessageObjectResult.FilterResult = InternalApplyRobloxFilterNewAPIResult3
			InternalCreateMessageObjectResult.IsFilterResult = InternalApplyRobloxFilterNewAPIResult2
		else
			if not Result2_1 then
				return false
			end
			InternalCreateMessageObjectResult.IsFilterResult = false
			InternalCreateMessageObjectResult.FilterResult = ""
			InternalCreateMessageObjectResult.MessageLength = 0
		end
	end
	InternalCreateMessageObjectResult.IsFiltered = true
	p10:InternalAddMessageToHistoryLog(InternalCreateMessageObjectResult)
	
	for _, Name in pairs(Names) do
		local Speaker1 = p10.Speakers[Name]
		
		if Speaker1 then
			if Result3_1 and (v1 and (p11:GetPlayer() ~= nil and (Speaker1:GetPlayer() ~= nil and p11:GetPlayer().LocaleId ~= Speaker1:GetPlayer().LocaleId))) then
				Speaker1:InternalSendFilteredMessageWithTranslatedFilterResult(InternalCreateMessageObjectResult, p10.Name, v1)
			else
				Speaker1:InternalSendFilteredMessageWithFilterResult(InternalCreateMessageObjectResult, p10.Name)
			end
		end
	end
	local Names1 = {}
	local Flag = nil
	
	for _, Speaker2 in pairs(p10.Speakers) do
		if not Speaker2:IsSpeakerMuted(p11.Name) and p10:CanCommunicate(p11, Speaker2) then
			Flag = false
			
			for _, Name1 in pairs(Names) do
				if Speaker2.Name == Name1 then
					Flag = true
					break
				end
			end
			if not Flag then
				table.insert(Names1, Speaker2.Name)
			end
		end
	end
	for _, Value1 in pairs(Names1) do
		local Speaker3 = p10.Speakers[Value1]
		
		if Speaker3 then
			Speaker3:InternalSendFilteredMessageWithFilterResult(InternalCreateMessageObjectResult, p10.Name)
		end
	end
	return InternalCreateMessageObjectResult
end

function Module1.InternalAddSpeaker(p13, p14)
	if p13.Speakers[p14.Name] then
		warn("Speaker \"" .. p14.name .. "\" is already in the channel!")
		
		return
	end
	p13.Speakers[p14.Name] = p14
	local Success, Result = pcall(function()
		-- upvalues: p13 (copy), p14 (copy)
		p13.eSpeakerJoined:Fire(p14.Name)
	end)
	
	if not Success and Result then
		print("Error removing channel: " .. Result)
	end
end

function Module1.InternalRemoveSpeaker(p13, p14)
	if not p13.Speakers[p14.Name] then
		warn("Speaker \"" .. p14.name .. "\" is not in the channel!")
		
		return
	end
	p13.Speakers[p14.Name] = nil
	local Success, Result = pcall(function()
		-- upvalues: p13 (copy), p14 (copy)
		p13.eSpeakerLeft:Fire(p14.Name)
	end)
	
	if not Success and Result then
		print("Error removing speaker: " .. Result)
	end
end

function Module1.InternalRemoveExcessMessagesFromLog(p13)
	local RemoveFunction: (any, any) -> () = table.remove
	while p13.MaxHistory < #p13.ChatHistory do
		RemoveFunction(p13.ChatHistory, 1)
	end
end

function Module1.InternalAddMessageToHistoryLog(p14, InternalCreateMessageObjectResult)
	table.insert(p14.ChatHistory, InternalCreateMessageObjectResult)
	p14:InternalRemoveExcessMessagesFromLog()
end

function Module1:GetMessageType(_, FromSpeaker)
	-- upvalues: ChatConstantsModule (copy)
	return if FromSpeaker == nil then ChatConstantsModule.MessageTypeSystem else ChatConstantsModule.MessageTypeDefault
end

function Module1.InternalCreateMessageObject(p14, Text: string, FromSpeaker, IsFiltered, List)
	-- upvalues: ChatSettingsModule (copy)
	local MessageType = p14:GetMessageType(Text, FromSpeaker)
	local UserId = -1
	local NameForDisplay = nil
	local Speaker = nil
	
	if FromSpeaker then
		Speaker = p14.ChatService:GetSpeaker(FromSpeaker)
		
		if Speaker then
			local Player = Speaker:GetPlayer()
			
			if Player then
				UserId = Player.UserId
				
				if ChatSettingsModule.PlayerDisplayNamesEnabled then
					NameForDisplay = Speaker:GetNameForDisplay()
				end
			else
				UserId = 0
			end
		end
	end
	local Data = {
		ID = p14.ChatService:InternalGetUniqueMessageId(),
		FromSpeaker = FromSpeaker,
		SpeakerDisplayName = NameForDisplay,
		SpeakerUserId = UserId,
		OriginalChannel = p14.Name,
		MessageLength = string.len(Text),
		MessageLengthUtf8 = utf8.len(utf8.nfcnormalize(Text)),
		MessageType = MessageType,
		IsFiltered = IsFiltered,
		Message = IsFiltered and Text or nil,
		Time = os.time(),
		ExtraData = {}
	}
	
	if Speaker then
		for i, Value in pairs(Speaker.ExtraData) do
			Data.ExtraData[i] = Value
		end
	end
	if List then
		for i1, Value1 in pairs(List) do
			Data.ExtraData[i1] = Value1
		end
	end
	return Data
end

function Module1.SetChannelNameColor(p15, ChannelNameColor)
	p15.ChannelNameColor = ChannelNameColor
	
	for _, Speaker in pairs(p15.Speakers) do
		Speaker:UpdateChannelNameColor(p15.Name, ChannelNameColor)
	end
end

function Module1.GetWelcomeMessageForSpeaker(p16, p17)
	if p16.GetWelcomeMessageFunction then
		local WelcomeMessageFunction = p16.GetWelcomeMessageFunction(p17)
		
		if WelcomeMessageFunction then
			return WelcomeMessageFunction
		end
	end
	return p16.WelcomeMessage
end

function Module1.RegisterGetWelcomeMessageFunction(p16, Callback)
	if type(Callback) ~= "function" then
		error("RegisterGetWelcomeMessageFunction must be called with a function.")
	end
	p16.GetWelcomeMessageFunction = Callback
end

function Module1.UnRegisterGetWelcomeMessageFunction(p16)
	p16.GetWelcomeMessageFunction = nil
end

function Module.new(ChatService, Name, p16, ChannelNameColor)
	-- upvalues: Module1 (copy), UtilModule (copy)
	local Meta = setmetatable({}, Module1)
	Meta.ChatService = ChatService
	Meta.Name = Name
	Meta.WelcomeMessage = p16 or ""
	Meta.GetWelcomeMessageFunction = nil
	Meta.ChannelNameColor = ChannelNameColor
	Meta.Joinable = true
	Meta.Leavable = true
	Meta.AutoJoin = false
	Meta.Private = false
	Meta.Speakers = {}
	Meta.Mutes = {}
	Meta.MaxHistory = 200
	Meta.HistoryIndex = 0
	Meta.ChatHistory = {}
	Meta.FilterMessageFunctions = UtilModule:NewSortedFunctionContainer()
	Meta.ProcessCommandsFunctions = UtilModule:NewSortedFunctionContainer()
	Meta.eDestroyed = Instance.new("BindableEvent")
	Meta.eMessagePosted = Instance.new("BindableEvent")
	Meta.eSpeakerJoined = Instance.new("BindableEvent")
	Meta.eSpeakerLeft = Instance.new("BindableEvent")
	Meta.eSpeakerMuted = Instance.new("BindableEvent")
	Meta.eSpeakerUnmuted = Instance.new("BindableEvent")
	Meta.MessagePosted = Meta.eMessagePosted.Event
	Meta.SpeakerJoined = Meta.eSpeakerJoined.Event
	Meta.SpeakerLeft = Meta.eSpeakerLeft.Event
	Meta.SpeakerMuted = Meta.eSpeakerMuted.Event
	Meta.SpeakerUnmuted = Meta.eSpeakerUnmuted.Event
	Meta.Destroyed = Meta.eDestroyed.Event
	
	return Meta
end

return Module