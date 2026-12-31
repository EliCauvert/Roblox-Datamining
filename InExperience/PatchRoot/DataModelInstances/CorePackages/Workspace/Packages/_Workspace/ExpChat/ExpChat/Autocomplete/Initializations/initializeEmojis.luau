local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local List = require(Parent.llama).List
local Dictionary = require(Parent.llama).Dictionary
local FFlagExpChatLoadEmojiListOnFirstUseModule = require(ExpChat.Flags.FFlagExpChatLoadEmojiListOnFirstUse)
local EmojiListModule = if FFlagExpChatLoadEmojiListOnFirstUseModule then nil else require(Parent.EmojiList)
local KeysResult = if FFlagExpChatLoadEmojiListOnFirstUseModule then nil else Dictionary.keys(EmojiListModule)

return function(p1)
	-- upvalues: FFlagExpChatLoadEmojiListOnFirstUseModule (copy), KeysResult (ref), Dictionary (copy), Parent (copy), List (copy)
	if FFlagExpChatLoadEmojiListOnFirstUseModule and not KeysResult then
		KeysResult = Dictionary.keys(require(Parent.EmojiList))
	end
	if p1.trie.setKeys then
		p1.trie:setKeys(KeysResult)
	else
		List.map(KeysResult, function(p2)
			-- upvalues: p1 (copy)
			p1.trie:insert(p2)
		end)
	end
	return p1.trie
end