-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local _ = require(script:FindFirstAncestor("ChatUIPrimitives").UniversalMessage.Types)
local MessageDraftModelModule = require(script.Parent.MessageDraftModel)
local _ = require(script.Parent.Types)

local function fallbackPlainText(p1) --[[ Line: 11 | Recovered 1 call inlined by the compiler ]]
	return if p1.altText == nil then if p1.kind == "plain-text" and p1.text ~= "" then p1.text else nil elseif p1.altText == "" then nil else p1.altText
end

return function(p1)
	-- upvalues: MessageDraftModelModule (copy), fallbackPlainText (copy)
	if p1.kind == "preset" then
		local PresetId = p1.presetId
		local Text = p1.text
		
		if PresetId == "" or Text == nil or Text == "" then
			return nil
		else
			return MessageDraftModelModule.fromPreset(PresetId, Text)
		end
	else
		if p1.kind == "emoji" then
			local Unicode = p1.unicode
			
			if p1.emojiId ~= "" and Unicode ~= nil and Unicode ~= "" then
				return MessageDraftModelModule.fromEmoji(p1.emojiId, Unicode)
			end
		end
		local FallbackPlainTextResult = fallbackPlainText(p1)
		
		if FallbackPlainTextResult == nil then
			return nil
		else
			return MessageDraftModelModule.fromPlainText(FallbackPlainTextResult)
		end
	end
end