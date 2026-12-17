local Parent = script.Parent.Parent
local _ = require(script.Parent.PlayerRoles.IdentityRoleTypes)
local HttpService = game:GetService("HttpService")
local GetFFlagExpChatProtectedChatInternalAPIsFunction = require(Parent.SharedFlags).getFFlagExpChatProtectedChatInternalAPIs
local GetTextAndTranslationModule = require(script.Parent.getTextAndTranslation)
local FFlagExpChatTCWDisplayColorModule = require(script.Parent.Flags.FFlagExpChatTCWDisplayColor)
local FFlagExpChatTCWMessageListModule = require(script.Parent.Flags.FFlagExpChatTCWMessageList)
local FFlagExpChatMessageListFinishIntervals = require(Parent.ChatUIPrimitives).Flags.FFlagExpChatMessageListFinishIntervals
local GetPlayerRolesModule = require(script.Parent.PlayerRoles.getPlayerRoles)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local FFlagDebugExpChatTextChannelWindowStressPlayerRolesModule = require(script.Parent.Flags.FFlagDebugExpChatTextChannelWindowStressPlayerRoles)
local FFlagDebugExpChatTextChannelWindowReferencePlayerRolesModule = require(script.Parent.Flags.FFlagDebugExpChatTextChannelWindowReferencePlayerRoles)
local PlayerRolesStressTestModule = require(script.Parent.PlayerRoles.PlayerRolesStressTest)

local function _(Text: string): boolean
	return Text ~= nil and string.sub(Text, 1, 7) == "Roblox."
end

local function createUserMessage(UserMessage)
	-- upvalues: FFlagExpChatTCWDisplayColorModule (copy), FFlagExpChatTextChannelWindowPlayerRoles (copy)
	return {
		messageType = "user",
		messageId = UserMessage.messageId,
		senderUserId = UserMessage.senderUserId,
		content = UserMessage.content,
		prefixText = UserMessage.prefixText,
		timestamp = UserMessage.timestamp,
		isOutgoing = UserMessage.isOutgoing,
		status = UserMessage.status,
		wasRewritten = UserMessage.wasRewritten,
		originalText = UserMessage.originalText,
		translation = UserMessage.translation,
		textChatMessageInstance = UserMessage.textChatMessageInstance,
		presetId = UserMessage.presetId,
		displayColor = if FFlagExpChatTCWDisplayColorModule then UserMessage.displayColor else nil,
		roles = if FFlagExpChatTextChannelWindowPlayerRoles then UserMessage.roles else nil
	}
end

return {
	markHistorical = function(Tbl)
		local Copy = table.clone(Tbl)
		Copy.isHistorical = true
		
		return Copy
	end,
	createSystemMessage = function(Content, p1)
		-- upvalues: HttpService (copy)
		return {
			messageType = "system-roblox",
			messageId = p1 or HttpService:GenerateGUID(false),
			content = Content,
			timestamp = DateTime.now()
		}
	end,
	createExperienceSystemMessage = function(Content, p1, IconName)
		-- upvalues: HttpService (copy)
		return {
			messageType = "system-experience",
			messageId = p1 or HttpService:GenerateGUID(false),
			content = Content,
			iconName = IconName,
			timestamp = DateTime.now()
		}
	end,
	createSystemMessageFromTextChatMessage = function(TextChatMessageInstance)
		-- upvalues: GetFFlagExpChatProtectedChatInternalAPIsFunction (copy), FFlagExpChatTCWMessageListModule (copy), FFlagExpChatMessageListFinishIntervals (copy)
		local TextInternal = if GetFFlagExpChatProtectedChatInternalAPIsFunction() then TextChatMessageInstance.TextInternal else TextChatMessageInstance.Text
		
		if FFlagExpChatTCWMessageListModule and FFlagExpChatMessageListFinishIntervals then
			local Metadata: string = TextChatMessageInstance.Metadata
			
			if Metadata == nil or string.sub(Metadata, 1, 7) ~= "Roblox." then
				return {
					messageType = "system-experience",
					messageId = TextChatMessageInstance.MessageId,
					content = TextInternal,
					timestamp = TextChatMessageInstance.Timestamp,
					textChatMessageInstance = TextChatMessageInstance
				}
			end
		end
		return {
			messageType = "system-roblox",
			messageId = TextChatMessageInstance.MessageId,
			content = TextInternal,
			timestamp = TextChatMessageInstance.Timestamp,
			textChatMessageInstance = TextChatMessageInstance
		}
	end,
	createUserMessage = createUserMessage,
	createUserMessageFromTextChatMessage = function(TextChatMessageInstance, p1)
		-- upvalues: GetTextAndTranslationModule (copy), FFlagExpChatTextChannelWindowPlayerRoles (copy), GetPlayerRolesModule (copy), GetFFlagExpChatProtectedChatInternalAPIsFunction (copy), FFlagDebugExpChatTextChannelWindowReferencePlayerRolesModule (copy), PlayerRolesStressTestModule (copy), FFlagDebugExpChatTextChannelWindowStressPlayerRolesModule (copy), createUserMessage (copy), FFlagExpChatTCWDisplayColorModule (copy)
		local TextSource = TextChatMessageInstance.TextSource
		local TextAndTranslationModule, TextAndTranslationModule2 = GetTextAndTranslationModule(TextChatMessageInstance)
		local Roles = nil
		
		if FFlagExpChatTextChannelWindowPlayerRoles then
			local PlayerRolesModule = GetPlayerRolesModule(TextChatMessageInstance)
			Roles = if #PlayerRolesModule > 0 then PlayerRolesModule else nil
		end
		local PrefixTextInternal = if GetFFlagExpChatProtectedChatInternalAPIsFunction() then TextChatMessageInstance.PrefixTextInternal else TextChatMessageInstance.PrefixText
		local IsTextMatch = tostring(TextSource.UserId) == p1
		
		if FFlagExpChatTextChannelWindowPlayerRoles and FFlagDebugExpChatTextChannelWindowReferencePlayerRolesModule and IsTextMatch then
			Roles = PlayerRolesStressTestModule.getReferenceRoles()
		elseif FFlagExpChatTextChannelWindowPlayerRoles and FFlagDebugExpChatTextChannelWindowStressPlayerRolesModule and IsTextMatch then
			PrefixTextInternal = PlayerRolesStressTestModule.formatPrefix(PrefixTextInternal)
			Roles = PlayerRolesStressTestModule.getRoles()
		end
		return (createUserMessage({
			status = nil,
			messageId = TextChatMessageInstance.MessageId,
			senderUserId = tostring(TextSource.UserId),
			prefixText = PrefixTextInternal,
			content = TextAndTranslationModule,
			translation = TextAndTranslationModule2,
			wasRewritten = if TextChatMessageInstance.WasRewritten then true else nil,
			originalText = if TextChatMessageInstance.WasRewritten then TextChatMessageInstance.OriginalText else nil,
			timestamp = TextChatMessageInstance.Timestamp,
			isOutgoing = IsTextMatch,
			textChatMessageInstance = TextChatMessageInstance,
			presetId = if game:GetEngineFeature("TextChatPresetsEnabled") then TextChatMessageInstance.PresetId else nil,
			displayColor = if FFlagExpChatTCWDisplayColorModule then TextSource.DerivedDisplayColor else nil,
			roles = Roles
		}))
	end
}