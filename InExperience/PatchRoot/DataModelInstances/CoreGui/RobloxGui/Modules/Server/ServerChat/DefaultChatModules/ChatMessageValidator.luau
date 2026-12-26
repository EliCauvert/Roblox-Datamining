-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Chat = game:GetService("Chat")
local RunService = game:GetService("RunService")
local ClientChatModules = Chat:WaitForChild("ClientChatModules")
local ChatSettingsModule = require(ClientChatModules:WaitForChild("ChatSettings"))
local ChatConstantsModule = require(ClientChatModules:WaitForChild("ChatConstants"))
local ChatLocalizationModule = nil
pcall(function()
	-- upvalues: ChatLocalizationModule (ref)
	ChatLocalizationModule = require(game:GetService("Chat").ClientChatModules.ChatLocalization)
end)

if ChatLocalizationModule == nil then
	ChatLocalizationModule = {}
end
if not ChatLocalizationModule.FormatMessageToSend or not ChatLocalizationModule.LocalizeFormattedMessage then
	function ChatLocalizationModule:FormatMessageToSend(_, p1)
		return p1
	end
end
local DisallowedWhiteSpace = if ChatSettingsModule.DisallowedWhiteSpace then ChatSettingsModule.DisallowedWhiteSpace else {
	"\n",
	"\r",
	"\t",
	"\11",
	"\f"
}

local function isMessageValidServer(Text): boolean
	-- upvalues: ChatSettingsModule (copy)
	local Length = Text:len()
	
	return not (ChatSettingsModule.MaximumMessageLength * 6 < Length) and (utf8.len(Text) ~= nil and not (ChatSettingsModule.MaximumMessageLength < utf8.len(utf8.nfcnormalize(Text))))
end

local function CanUserChat(Player) --[[ Line: 47 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: RunService (copy), Chat (copy)
	if RunService:IsStudio() then
		return true
	else
		local Success, Result = pcall(function()
			-- upvalues: Chat (upval), Player (copy)
			return Chat:CanUserChatAsync(Player.UserId)
		end)
		
		return Success and Result
	end
end

return function(p1)
	-- upvalues: RunService (copy), Chat (copy), ChatLocalizationModule (ref), isMessageValidServer (copy), DisallowedWhiteSpace (ref), ChatConstantsModule (copy), CanUserChat (copy)
	p1:RegisterProcessCommandsFunction("message_validation", function(p2, p3: string, p4): boolean
		-- upvalues: p1 (copy), RunService (upval), Chat (upval), ChatLocalizationModule (upval), isMessageValidServer (upval), DisallowedWhiteSpace (upval), CanUserChat (upval)
		local Speaker = p1:GetSpeaker(p2)
		local Player = Speaker:GetPlayer()
		
		if not Speaker then
			return false
		end
		if not Player then
			return false
		end
		if not RunService:IsStudio() and Player.UserId < 1 then
			return true
		end
		local CanUserChat1 = CanUserChat(Player)
		if not CanUserChat1 then
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatMessageValidator_SettingsError", "Your chat settings prevent you from sending messages."), p4)
			
			return true
		end
		if not isMessageValidServer(p3) then
			Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatMessageValidator_MaxLengthError", "Your message exceeds the maximum message length."), p4)
			
			return true
		end
		for _, Value in pairs(DisallowedWhiteSpace) do
			if p3:find(Value) then
				Speaker:SendSystemMessage(ChatLocalizationModule:FormatMessageToSend("GameChat_ChatMessageValidator_WhitespaceError", "Your message contains whitespace that is not allowed."), p4)
				
				return true
			end
		end
		return false
	end, ChatConstantsModule.VeryHighPriority)
end