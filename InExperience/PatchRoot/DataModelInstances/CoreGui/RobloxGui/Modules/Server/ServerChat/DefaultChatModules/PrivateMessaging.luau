-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatModules = Chat:WaitForChild("ChatModules")
local ChatConstantsModule = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatSettingsModule = require(ClientChatModules:WaitForChild("ChatSettings"))
local DisplayNameHelpersModule = require(ChatModules.Utility.DisplayNameHelpers)
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if ChatLocalizationModule == nil then
	ChatLocalizationModule = {}
end
if not ChatLocalizationModule.FormatMessageToSend or not ChatLocalizationModule.LocalizeFormattedMessage then
	function ChatLocalizationModule:FormatMessageToSend(_, Formatted)
		return Formatted
	end
end
local Data = {
	ChatColor = ChatSettingsModule.ErrorMessageTextColor or Color3.fromRGB(245, 50, 50)
}
local Enabled = false
local Success, Result = pcall(function()
	return UserSettings():IsUserFeatureEnabled("UserUseNewDirectChatAPI")
end)

if Success then
	Enabled = Result
end
local function GetWhisperChannelPrefix() --[[ Line: 35 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: ChatConstantsModule (copy)
	return if ChatConstantsModule.WhisperChannelPrefix then ChatConstantsModule.WhisperChannelPrefix else "To "
end

local function GetWhisperChannelId(Text): string --[[ Line: 42 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: ChatConstantsModule (copy), GetWhisperChannelPrefix (copy)
	return GetWhisperChannelPrefix() .. Text
end

return function(p1)
	-- upvalues: RunService (copy), Enabled (ref), TextChatService (copy), Chat (copy), ChatSettingsModule (copy), DisplayNameHelpersModule (copy), ChatLocalizationModule (ref), Data (copy), ChatConstantsModule (copy), GetWhisperChannelPrefix (copy), GetWhisperChannelId (copy)
	local function CanCommunicate(Speaker, Speaker1)
		-- upvalues: RunService (upval), Enabled (upval), TextChatService (upval), Chat (upval)
		if RunService:IsStudio() then
			return true
		end
		local Player = Speaker:GetPlayer()
		local Player1 = Speaker1:GetPlayer()
		
		if not Player or not Player1 then
			return false
		elseif Enabled then
			local Success, Result = pcall(function()
				-- upvalues: TextChatService (upval), Player (copy), Player1 (copy)
				return TextChatService:CanUsersDirectChatAsync(Player.UserId, { Player1.UserId })
			end)
			
			return Success and #Result > 0
		else
			local Success1, Result1 = pcall(function()
				-- upvalues: Chat (upval), Player (copy), Player1 (copy)
				return Chat:CanUsersChatAsync(Player.UserId, Player1.UserId)
			end)
			
			return Success1 and Result1
		end
	end
	
	local function DoWhisperCommand(p2, Text: string, p3)
		-- upvalues: p1 (copy), ChatSettingsModule (upval), DisplayNameHelpersModule (upval), ChatLocalizationModule (upval), Data (upval), ChatConstantsModule (upval), CanCommunicate (copy), GetWhisperChannelPrefix (upval), GetWhisperChannelId (upval)
		local Speaker = p1:GetSpeaker(p2)
		local Text1: string = Text
		local Text2: string? = nil
		
		if string.sub(Text, 1, 1) == "\"" then
			local FoundAt: number? = string.find(Text, "\"", 2)
			
			if FoundAt then
				Text1 = string.sub(Text, 2, FoundAt - 1)
				Text2 = string.sub(Text, FoundAt + 2)
			end
		else
			local Match: string? = string.match(Text, "^[^%s]+")
			
			if Match then
				Text1 = Match
				Text2 = string.sub(Text, string.len(Text1) + 2)
			end
		end
		local UserNameFromChattedName2 = nil
		local UserNameFromChattedName = nil
		if ChatSettingsModule.PlayerDisplayNamesEnabled and ChatSettingsModule.WhisperByDisplayNameEnabled then
			UserNameFromChattedName, UserNameFromChattedName2 = DisplayNameHelpersModule.getUserNameFromChattedName(Text1, p2, Speaker:GetNameForDisplay())
		else
			UserNameFromChattedName, UserNameFromChattedName2 = DisplayNameHelpersModule.getUserNameFromChattedName(Text1, p2, nil)
		end
		local Speaker1 = p1:GetSpeaker(UserNameFromChattedName)
		
		if UserNameFromChattedName2 == DisplayNameHelpersModule.CommandErrorCodes.ChattingToSelf then
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_PrivateMessaging_CannotWhisperToSelf", "You cannot whisper to yourself."), p3, Data)
			
			return
		end
		if UserNameFromChattedName2 == DisplayNameHelpersModule.CommandErrorCodes.NoMatches then
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(Text1))), "RBX_NAME", (tostring(UserNameFromChattedName))), p3, Data)
			
			return
		end
		if UserNameFromChattedName2 == DisplayNameHelpersModule.CommandErrorCodes.MultipleMatches then
			local UsersWithDisplayNameString = DisplayNameHelpersModule.getUsersWithDisplayNameString(Text1, p2)
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("InGame.Chat.Response.DisplayNameMultipleMatches", "Warning: The following users have this display name: "), p3, Data)
			Speaker:SendSystemMessage(UsersWithDisplayNameString, p3, Data)
			
			return
		end
		if Speaker1 then
			local Channel = p1:GetChannel(GetWhisperChannelId(UserNameFromChattedName))
			
			if Channel then
				if not CanCommunicate(Speaker, Speaker1) then
					Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_PrivateMessaging_CannotChat", "You are not able to chat with this player."), p3, Data)
					
					return
				end
				if not Speaker:IsInChannel(Channel.Name) then
					Speaker:JoinChannel(Channel.Name)
				end
				if Text2 and string.len(Text2) > 0 then
					Speaker:SayMessage(Text2, Channel.Name)
				end
				Speaker:SetMainChannel(Channel.Name)
			else
				Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_MuteSpeaker_SpeakerDoesNotExist", string.format("Speaker '%s' does not exist.", (tostring(Text1))), "RBX_NAME", (tostring(UserNameFromChattedName))), p3, Data)
			end
		end
	end
	
	local function PrivateMessageReplicationFunction(p2, p3, Text: string): boolean
		-- upvalues: p1 (copy), ChatConstantsModule (upval), GetWhisperChannelPrefix (upval), GetWhisperChannelId (upval)
		local Speaker = p1:GetSpeaker(p2)
		local ExtraData = Speaker.ExtraData
		Speaker:SendMessage(p3, Text, p2, ExtraData)
		local Speaker1 = p1:GetSpeaker((string.sub(Text, 4)))
		local WhisperChannelId: string = GetWhisperChannelId(p2)
		
		if Speaker1 then
			if not Speaker1:IsInChannel(WhisperChannelId) then
				Speaker1:JoinChannel(WhisperChannelId)
			end
			Speaker1:SendMessage(p3, WhisperChannelId, p2, ExtraData)
		end
		return true
	end
	
	local function PrivateMessageAddTypeFunction(_, p2, _)
		-- upvalues: ChatConstantsModule (upval)
		if ChatConstantsModule.MessageTypeWhisper then
			p2.MessageType = ChatConstantsModule.MessageTypeWhisper
		end
	end
	
	p1:RegisterProcessCommandsFunction("whisper_commands", function(p2, Text: string, p3): boolean
		-- upvalues: DoWhisperCommand (copy)
		local Flag = false
		
		if string.sub(Text, 1, 3):lower() == "/w " then
			DoWhisperCommand(p2, string.sub(Text, 4), p3)
			Flag = true
			
			return Flag
		end
		if string.sub(Text, 1, 9):lower() == "/whisper " then
			DoWhisperCommand(p2, string.sub(Text, 10), p3)
			Flag = true
		end
		return Flag
	end, ChatConstantsModule.StandardPriority)
	
	local function GetWhisperChanneNameColor()
		-- upvalues: ChatSettingsModule (upval)
		if ChatSettingsModule.WhisperChannelNameColor then
			return ChatSettingsModule.WhisperChannelNameColor
		else
			return Color3.fromRGB(102, 14, 102)
		end
	end
	
	p1.SpeakerAdded:connect(function(Text)
		-- upvalues: p1 (copy), ChatSettingsModule (upval), ChatConstantsModule (upval), ChatLocalizationModule (upval), PrivateMessageReplicationFunction (copy), PrivateMessageAddTypeFunction (copy), GetWhisperChannelPrefix (upval), GetWhisperChannelId (upval)
		local Speaker = p1:GetSpeaker(Text)
		local Text1 = if ChatSettingsModule.PlayerDisplayNamesEnabled and Speaker:GetPlayer() then Speaker:GetNameForDisplay() .. "(@" .. Text .. ")" else Text
		local WhisperChannelId: string = GetWhisperChannelId(Text)
		
		if p1:GetChannel(WhisperChannelId) then
			p1:RemoveChannel(WhisperChannelId)
		end
		local AddChannelResult = p1:AddChannel(WhisperChannelId)
		AddChannelResult.Joinable = false
		AddChannelResult.Leavable = true
		AddChannelResult.AutoJoin = false
		AddChannelResult.Private = true
		AddChannelResult.WelcomeMessage = ChatLocalizationModule:FormatMessageToSend("GameChat_PrivateMessaging_NowChattingWith", "You are now privately chatting with " .. Text1 .. ".", "RBX_NAME", (tostring(Text1)))
		AddChannelResult.ChannelNameColor = if ChatSettingsModule.WhisperChannelNameColor then ChatSettingsModule.WhisperChannelNameColor else Color3.fromRGB(102, 14, 102)
		AddChannelResult:RegisterProcessCommandsFunction("replication_function", PrivateMessageReplicationFunction, ChatConstantsModule.LowPriority)
		AddChannelResult:RegisterFilterMessageFunction("message_type_function", PrivateMessageAddTypeFunction)
	end)
	p1.SpeakerRemoved:connect(function(p2)
		-- upvalues: ChatConstantsModule (upval), p1 (copy), GetWhisperChannelPrefix (upval), GetWhisperChannelId (upval)
		local Str: string = GetWhisperChannelId(p2)
		
		if p1:GetChannel(Str) then
			p1:RemoveChannel(Str)
		end
	end)
end