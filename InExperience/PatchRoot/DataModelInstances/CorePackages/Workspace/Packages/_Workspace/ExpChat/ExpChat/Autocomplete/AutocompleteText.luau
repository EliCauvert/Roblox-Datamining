-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Autocomplete = script:FindFirstAncestor("Autocomplete")
local FFlagExpChatAutocompleteSortedIndexModule = require(script:FindFirstAncestor("ExpChat").Flags.FFlagExpChatAutocompleteSortedIndex)
local SortedPrefixIndexModule = require(Autocomplete.SortedPrefixIndex)
local TrieModule = require(Autocomplete.Trie.Trie)
local Module = {}
Module.__index = Module

function Module.new(Callback)
	-- upvalues: Module (copy), FFlagExpChatAutocompleteSortedIndexModule (copy), SortedPrefixIndexModule (copy), TrieModule (copy)
	local T = {}
	setmetatable(T, Module)
	T.trie = if FFlagExpChatAutocompleteSortedIndexModule then SortedPrefixIndexModule.new() else TrieModule.new()
	T.trie = Callback(T)
	
	if FFlagExpChatAutocompleteSortedIndexModule then
		T.trie:finalize()
	end
	return T
end

function Module:getResults(p1, Callback)
	local AutocompleteResult = self.trie:autocomplete(p1)
	
	if Callback then
		return Callback(AutocompleteResult)
	else
		return AutocompleteResult
	end
end

return Module