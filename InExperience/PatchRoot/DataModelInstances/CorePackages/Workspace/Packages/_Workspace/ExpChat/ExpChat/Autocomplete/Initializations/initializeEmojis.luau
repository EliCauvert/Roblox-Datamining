-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("ExpChat").Parent
local List = require(Parent.llama).List
local KeysResult = require(Parent.llama).Dictionary.keys((require(Parent.EmojiList)))

return function(p1)
	-- upvalues: KeysResult (copy), List (copy)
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