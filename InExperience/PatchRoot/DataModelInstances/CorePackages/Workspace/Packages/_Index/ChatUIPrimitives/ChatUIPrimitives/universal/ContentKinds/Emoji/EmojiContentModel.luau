-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.EmojiTypes)
local Module = {
	detailFromEmoji = function(EmojiId, Unicode, Name)
		return {
			fallbackText = if Unicode == nil or Unicode == "" then nil else Unicode,
			emojiId = EmojiId,
			unicode = Unicode,
			name = Name
		}
	end
}

function Module.fromEmoji(EmojiId, Unicode, Name)
	-- upvalues: Module (copy)
	return { emoji = Module.detailFromEmoji(EmojiId, Unicode, Name) }
end

function Module.draftFromEmoji(EmojiId, Unicode)
	return { emoji = { emojiId = EmojiId, unicode = Unicode } }
end

function Module.getDisplayText(p1)
	return if p1.unicode == nil or p1.unicode == "" then if p1.fallbackText == nil or p1.fallbackText == "" then p1.name or "" else p1.fallbackText else p1.unicode
end

function Module.getDetail(p1)
	return p1.emoji
end

function Module.getDraft(p1)
	return p1.emoji
end

function Module.fromDraft(p1)
	-- upvalues: Module (copy)
	local Draft = Module.getDraft(p1)
	
	if Draft == nil then
		return nil
	else
		return Module.fromEmoji(Draft.emojiId, Draft.unicode, nil)
	end
end

return Module