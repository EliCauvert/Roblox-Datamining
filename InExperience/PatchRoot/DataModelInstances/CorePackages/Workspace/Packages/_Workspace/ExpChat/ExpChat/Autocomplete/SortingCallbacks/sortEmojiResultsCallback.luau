local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local List = require(Parent.llama).List
local FFlagExpChatLoadEmojiListOnFirstUseModule = require(ExpChat.Flags.FFlagExpChatLoadEmojiListOnFirstUse)
local EmojiListModule = if FFlagExpChatLoadEmojiListOnFirstUseModule then nil else require(Parent.EmojiList)

return function(p1)
	-- upvalues: FFlagExpChatLoadEmojiListOnFirstUseModule (copy), EmojiListModule (ref), Parent (copy), List (copy)
	if FFlagExpChatLoadEmojiListOnFirstUseModule then
		EmojiListModule = require(Parent.EmojiList)
	end
	return List.sort(p1, function(p2, p3): boolean
		-- upvalues: EmojiListModule (upval)
		return if EmojiListModule[p2].popularity == EmojiListModule[p3].popularity then p2 < p3 else EmojiListModule[p2].popularity < EmojiListModule[p3].popularity
	end)
end