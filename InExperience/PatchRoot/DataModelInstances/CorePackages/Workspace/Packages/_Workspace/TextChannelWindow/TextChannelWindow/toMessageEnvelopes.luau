-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local Parent = script.Parent.Parent
local MessageDraftModelModule = require(Parent.ChatUIPrimitives.MessageDraftModel)
local MessageEnvelopeModelModule = require(Parent.ChatUIPrimitives.MessageEnvelopeModel)
local PlainTextContentModelModule = require(Parent.ChatUIPrimitives.PlainTextContentModel)
local PresetContentModelModule = require(Parent.ChatUIPrimitives.PresetContentModel)
local SystemContentModelModule = require(Parent.ChatUIPrimitives.SystemContentModel)
local _ = require(Parent.ChatUIPrimitives)
local FFlagExpChatTextChannelWindowPlayerRoles = require(Parent.SharedFlags).FFlagExpChatTextChannelWindowPlayerRoles
local _ = require(script.Parent.Message)
local StripRichTextModule = require(script.Parent.stripRichText)
local UnescapeRichTextModule = require(script.Parent.unescapeRichText)

local function authorOf(p1) --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: StripRichTextModule (copy), FFlagExpChatTextChannelWindowPlayerRoles (copy)
	if p1.senderUserId == nil then
		return nil
	else
		local PrefixText = p1.prefixText
		local Replaced: string = if PrefixText == nil then "" else string.gsub(string.gsub(StripRichTextModule(PrefixText), "^%s+", ""), "[%s:]+$", "")
		
		return if Replaced == "" then nil else {
			userId = p1.senderUserId,
			displayName = Replaced,
			roles = if FFlagExpChatTextChannelWindowPlayerRoles then p1.roles else nil
		}
	end
end

local function isPreset(p1): boolean --[[ Line: 48 | Recovered 3 calls inlined by the compiler ]]
	return p1.presetId ~= nil and p1.presetId ~= ""
end

local function plainTextContentOf(p1)
	-- upvalues: PlainTextContentModelModule (copy), UnescapeRichTextModule (copy)
	local FromTextResult = PlainTextContentModelModule.fromText(UnescapeRichTextModule(p1.content))
	local PlainText = FromTextResult.plainText
	local Translation = p1.translation
	
	if Translation ~= nil then
		PlainText.translatedText = { text = UnescapeRichTextModule(Translation) }
	end
	if p1.wasRewritten then
		PlainText.wasRewritten = true
		local OriginalText = p1.originalText
		
		if OriginalText ~= nil then
			PlainText.originalText = { text = UnescapeRichTextModule(OriginalText) }
		end
	end
	return FromTextResult
end

local function draftOf(p1)
	-- upvalues: MessageDraftModelModule (copy), UnescapeRichTextModule (copy), isPreset (copy)
	if isPreset(p1) then
		return MessageDraftModelModule.fromPreset(p1.presetId, UnescapeRichTextModule(p1.content))
	else
		return MessageDraftModelModule.fromPlainText(UnescapeRichTextModule(p1.content))
	end
end

local function toEnvelope(p1, SentAtUnixMilliseconds)
	-- upvalues: SystemContentModelModule (copy), MessageEnvelopeModelModule (copy), StripRichTextModule (copy), FFlagExpChatTextChannelWindowPlayerRoles (copy), MessageDraftModelModule (copy), UnescapeRichTextModule (copy), PresetContentModelModule (copy), plainTextContentOf (copy), authorOf (copy), isPreset (copy)
	if p1.messageType ~= "user" then
		local FromSystemResult = if p1.textChatMessageInstance == nil then SystemContentModelModule.fromSystem(p1.content, p1.iconName) else SystemContentModelModule.fromRichText(p1.content, p1.iconName)
		
		return MessageEnvelopeModelModule.incoming({
			author = nil,
			id = p1.messageId,
			sentAtUnixMilliseconds = SentAtUnixMilliseconds,
			contents = { FromSystemResult }
		})
	end
	local AuthorOfResult = authorOf(p1)
	if p1.status == nil then
		local IncomingFunction = MessageEnvelopeModelModule.incoming
		local Contents = {
			if IsPreset then PresetContentModelModule.fromPreset(p1.presetId, UnescapeRichTextModule(p1.content)) else plainTextContentOf(p1)
		}
		local IsPreset: boolean = isPreset(p1)
		
		return IncomingFunction({
			id = p1.messageId,
			sentAtUnixMilliseconds = SentAtUnixMilliseconds,
			author = AuthorOfResult,
			contents = Contents
		})
	end
	local IsPreset: boolean = isPreset(p1)
	local SendingResult = MessageEnvelopeModelModule.sending(p1.messageId, if IsPreset then MessageDraftModelModule.fromPreset(p1.presetId, UnescapeRichTextModule(p1.content)) else MessageDraftModelModule.fromPlainText(UnescapeRichTextModule(p1.content)), AuthorOfResult, SentAtUnixMilliseconds)
	
	if p1.status == "failed" then
		return MessageEnvelopeModelModule.failed(SendingResult, SentAtUnixMilliseconds)
	else
		return SendingResult
	end
end

local function sentAtOf(p2) --[[ Line: 113 | Recovered 1 call inlined by the compiler ]]
	return if p2.direction == "incoming" then p2.payload.message.sentAtUnixMilliseconds else p2.delivery.attemptedAtUnixMilliseconds
end

local function createProjector()
	-- upvalues: toEnvelope (copy), sentAtOf (copy)
	local T = {}
	setmetatable(T, { __mode = "k" })
	
	return function(List)
		-- upvalues: T (copy), toEnvelope (upval), sentAtOf (upval)
		local Buffer = table.create(#List)
		local A = -math.huge
		
		for i, Value in List do
			local Largest = math.max(Value.timestamp.UnixTimestampMillis, A + 1)
			A = Largest
			local Entry = T[Value]
			
			if Entry == nil or sentAtOf(Entry) ~= Largest then
				Entry = toEnvelope(Value, Largest)
				T[Value] = Entry
			end
			Buffer[i] = Entry
		end
		return Buffer
	end
end

return {
	createProjector = createProjector,
	toMessageEnvelopes = function(p2)
		-- upvalues: createProjector (copy)
		return createProjector()(p2)
	end,
	displayNameFromPrefix = function(p2): string
		-- upvalues: StripRichTextModule (copy)
		return if p2 == nil then "" else string.gsub(string.gsub(StripRichTextModule(p2), "^%s+", ""), "[%s:]+$", "")
	end
}