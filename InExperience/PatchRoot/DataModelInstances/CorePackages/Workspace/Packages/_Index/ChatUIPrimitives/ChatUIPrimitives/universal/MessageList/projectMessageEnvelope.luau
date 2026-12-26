-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local _ = require(script.Parent.Parent.Types)
local PlainTextContentModelModule = require(script.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PresetContentModelModule = require(script.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local EmojiContentModelModule = require(script.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)

local function contentFromDraft(p1) --[[ Line: 22 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PlainTextContentModelModule (copy), PresetContentModelModule (copy), EmojiContentModelModule (copy)
	local FromDraftResult = PlainTextContentModelModule.fromDraft(p1)
	
	if FromDraftResult ~= nil then
		return FromDraftResult
	end
	local FromDraftResult1 = PresetContentModelModule.fromDraft(p1)
	
	if FromDraftResult1 == nil then
		local FromDraftResult2 = EmojiContentModelModule.fromDraft(p1)
		
		return if FromDraftResult2 == nil then nil else FromDraftResult2
	else
		return FromDraftResult1
	end
end

return function(p1)
	-- upvalues: PlainTextContentModelModule (copy), PresetContentModelModule (copy), EmojiContentModelModule (copy), contentFromDraft (copy)
	local Payload = p1.payload
	
	if Payload.kind == "message" then
		local Message = Payload.message
		
		return {
			deliveryState = nil,
			id = p1.stableId,
			sourceMessageId = Message.id,
			sentAtUnixMilliseconds = Message.sentAtUnixMilliseconds,
			author = Message.author,
			contents = Message.contents,
			repliesTo = Message.repliesTo
		}
	end
	local Payload1 = p1.payload
	local Contents = {}
	
	for _, Content in Payload1.draft.contents do
		local ContentFromDraftResult = contentFromDraft(Content)
		if ContentFromDraftResult ~= nil then
			table.insert(Contents, ContentFromDraftResult)
		end
	end
	return {
		sourceMessageId = nil,
		repliesTo = nil,
		id = p1.stableId,
		sentAtUnixMilliseconds = p1.delivery.attemptedAtUnixMilliseconds,
		author = Payload1.author,
		contents = Contents,
		deliveryState = p1.delivery.state
	}
end