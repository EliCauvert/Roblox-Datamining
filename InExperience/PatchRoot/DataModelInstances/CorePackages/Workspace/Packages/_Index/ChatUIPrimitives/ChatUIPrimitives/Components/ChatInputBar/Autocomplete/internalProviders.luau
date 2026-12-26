-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.1ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local CryoModule = require(Parent.Cryo)
local EmojiListModule = require(Parent.EmojiList)
local TrieModule = require(script.Parent.Trie)

local function buildEmojiArray()
	-- upvalues: CryoModule (copy), EmojiListModule (copy)
	local List = {}
	
	for _, Value in CryoModule.Dictionary.keys(EmojiListModule) do
		table.insert(List, ":" .. Value)
	end
	table.sort(List)
	
	return List
end

local v1 = nil

local function searchSortedArray(Emoji, Text1: string, CompareEmojiPopularity)
	local Lowered = Text1:lower()
	local CountLowered = #Lowered
	local A = 1
	local B = #Emoji + 1
	while A < B do
		local C = (A + B) // 2
		
		if Emoji[C] < Lowered then
			A = C + 1
		else
			B = C
		end
	end
	local List = {}
	
	for i = A, #Emoji do
		local Text: string = Emoji[i]
		
		if string.sub(Text, 1, CountLowered) ~= Lowered then break end
		table.insert(List, Text)
	end
	if CompareEmojiPopularity then
		table.sort(List, CompareEmojiPopularity)
	end
	return List
end

local function compareEmojiPopularity(Text: string, Text1: string): boolean
	-- upvalues: EmojiListModule (copy)
	local Popularity = EmojiListModule[string.sub(Text, 2)].popularity
	local Popularity1 = EmojiListModule[string.sub(Text1, 2)].popularity
	
	return if Popularity == Popularity1 then Text < Text1 else Popularity < Popularity1
end

return {
	buildTrie = function(List, p1)
		-- upvalues: TrieModule (copy), CryoModule (copy), EmojiListModule (copy)
		local NewTrie = TrieModule.new()
		
		if List then
			for _, Text in List do
				NewTrie:insert(Text:lower())
			end
		end
		if p1 then
			for _, Value in CryoModule.Dictionary.keys(EmojiListModule) do
				NewTrie:insert(":" .. Value)
			end
		end
		return NewTrie
	end,
	buildEmojiArray = buildEmojiArray,
	buildCommandTrie = function(List)
		-- upvalues: TrieModule (copy)
		local NewTrie = TrieModule.new()
		
		for _, Text in List do
			NewTrie:insert(Text:lower())
		end
		return NewTrie
	end,
	getEmojiStructure = function()
		-- upvalues: v1 (ref), buildEmojiArray (copy)
		if not v1 then
			v1 = buildEmojiArray()
		end
		return v1
	end,
	matchTrigger = function(Text: string, A: number)
		if A < 2 then
			return nil
		end
		local StartIndex = 1
		
		for i = A - 1, 1, -1 do
			local Segment = string.sub(Text, i, i)
			
			if Segment ~= " " and Segment ~= "\n" then
				continue
			end
			StartIndex = i + 1
			break
		end
		local Segment = string.sub(Text, StartIndex, StartIndex)
		
		if Segment ~= "/" then
			if Segment ~= ":" then
				local v2: number? = nil
				
				for i = A - 1, StartIndex, -1 do
					if string.sub(Text, i, i) ~= ":" then
						continue
					end
					v2 = i
					break
				end
				if not v2 or A - v2 < 3 then
					return nil
				end
				StartIndex = v2
			elseif A - StartIndex < 3 then
				return nil
			end
		elseif StartIndex ~= 1 then
			return nil
		end
		return {
			query = string.sub(Text, StartIndex, A - 1),
			replaceStart = StartIndex,
			replaceFinish = A - 1
		}
	end,
	matchColonCompletion = function(Text: string, A: number)
		-- upvalues: EmojiListModule (copy)
		if A - 1 < 3 then
			return nil
		elseif string.sub(Text, A - 1, A - 1) ~= ":" then
			return nil
		else
			local StartIndex, _, FoundAt3 = string.find(string.sub(Text, 1, A - 1), ":([^:%s]+):$")
			
			if FoundAt3 then
				local EmojiListModuleEntry = EmojiListModule[string.lower(FoundAt3)]
				
				return if EmojiListModuleEntry then {
					replacement = EmojiListModuleEntry.base,
					replaceStart = StartIndex,
					replaceFinish = A - 1
				} else nil
			else
				return nil
			end
		end
	end,
	search = function(p2, Text: string)
		-- upvalues: EmojiListModule (copy)
		local AutocompleteResult = p2:autocomplete(Text:lower())
		table.sort(AutocompleteResult, function(Text1: string, Text: string): boolean
			-- upvalues: EmojiListModule (upval)
			local IsSegmentMatch = string.sub(Text, 1, 1) == ":"
			
			if string.sub(Text1, 1, 1) == ":" and IsSegmentMatch then
				local Popularity = EmojiListModule[string.sub(Text1, 2)].popularity
				local Popularity1 = EmojiListModule[string.sub(Text, 2)].popularity
				
				return if Popularity == Popularity1 then Text1 < Text else Popularity < Popularity1
			else
				return Text1 < Text
			end
		end)
		
		return AutocompleteResult
	end,
	searchSortedArray = searchSortedArray,
	searchStructures = function(p2, Text: string)
		-- upvalues: searchSortedArray (copy), compareEmojiPopularity (copy), EmojiListModule (copy)
		if string.sub(Text, 1, 1) == ":" then
			return if p2.emoji then searchSortedArray(p2.emoji, Text, compareEmojiPopularity) else {}
		elseif p2.command then
			local AutocompleteResult = p2.command:autocomplete(Text:lower())
			table.sort(AutocompleteResult, function(Text1: string, Text: string): boolean
				-- upvalues: EmojiListModule (upval)
				local IsSegmentMatch = string.sub(Text, 1, 1) == ":"
				
				if string.sub(Text1, 1, 1) == ":" and IsSegmentMatch then
					local Popularity = EmojiListModule[string.sub(Text1, 2)].popularity
					local Popularity1 = EmojiListModule[string.sub(Text, 2)].popularity
					
					return if Popularity == Popularity1 then Text1 < Text else Popularity < Popularity1
				else
					return Text1 < Text
				end
			end)
			
			return AutocompleteResult
		else
			return {}
		end
	end,
	formatReplacement = function(Text: string)
		-- upvalues: EmojiListModule (copy)
		return if string.sub(Text, 1, 1) == ":" then EmojiListModule[string.sub(Text, 2)].base else Text
	end,
	renderEntry = function(Text: string, _)
		-- upvalues: EmojiListModule (copy), ReactModule (copy), FoundationModule (copy)
		if string.sub(Text, 1, 1) == ":" then
			local Segment = string.sub(Text, 2)
			local EmojiListModuleEntry = EmojiListModule[Segment]
			
			return ReactModule.createElement(FoundationModule.View, {
				tag = "row align-y-center gap-large",
				Size = UDim2.fromScale(1, 1)
			}, {
				glyph = ReactModule.createElement(FoundationModule.Text, {
					tag = "auto-xy text-body-medium content-emphasis",
					LayoutOrder = 1,
					Text = if EmojiListModuleEntry then EmojiListModuleEntry.base else ""
				}),
				name = ReactModule.createElement(FoundationModule.Text, {
					tag = "auto-xy text-body-medium content-emphasis",
					LayoutOrder = 2,
					Text = Segment
				})
			})
		else
			return ReactModule.createElement(FoundationModule.Text, {
				tag = "text-body-medium text-align-x-left content-emphasis",
				Text = Text,
				Size = UDim2.fromScale(1, 1)
			})
		end
	end
}