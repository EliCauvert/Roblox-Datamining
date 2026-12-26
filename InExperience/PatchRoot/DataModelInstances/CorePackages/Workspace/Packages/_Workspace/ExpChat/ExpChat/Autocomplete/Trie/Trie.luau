-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local List = require(script:FindFirstAncestor("ExpChat").Parent.llama).List
local TrieNodeModule = require(script:FindFirstAncestor("Autocomplete").Trie.TrieNode)
local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy), TrieNodeModule (copy)
	local T = {}
	setmetatable(T, Module)
	T.root = TrieNodeModule.new("")
	
	return T
end

function Module:insert(Text: string)
	-- upvalues: TrieNodeModule (copy)
	local Root = self.root
	
	for i = 1, #Text do
		local Segment = string.sub(Text, i, i)
		
		if not Root.children[Segment] then
			Root.children[Segment] = TrieNodeModule.new(Segment)
		end
		Root = Root.children[Segment]
	end
	Root.isEndOfWord = true
end

function Module:autocomplete(Text: string)
	local HelperResult = {}
	local Root = self.root
	
	for i = 1, #Text do
		local Segment = string.sub(Text, i, i)
		
		if not Root.children[Segment] then
			return HelperResult
		end
		Root = Root.children[Segment]
	end
	return (self:helper(Root, HelperResult, (string.sub(Text, 1, #Text - 1))))
end

function Module:helper(Root, HelperResult, Text)
	-- upvalues: List (copy)
	if Root.isEndOfWord then
		HelperResult = List.push(HelperResult, Text .. Root.data)
	end
	for _, Child in pairs(Root.children) do
		HelperResult = self:helper(Child, HelperResult, Text .. Root.data)
	end
	return HelperResult
end

return Module