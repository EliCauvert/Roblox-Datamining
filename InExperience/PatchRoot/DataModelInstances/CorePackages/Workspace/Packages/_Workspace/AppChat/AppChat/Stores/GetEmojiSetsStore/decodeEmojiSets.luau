-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local function asTable(EmojiPage) --[[ Line: 9 | Recovered 5 calls inlined by the compiler ]]
	return if type(EmojiPage) == "table" then EmojiPage else nil
end

local function decodeEmoji(p1)
	-- upvalues: asTable (copy)
	local AsTableResult = asTable(p1)
	
	if AsTableResult == nil then
		return nil
	end
	local Id = AsTableResult.id
	
	if type(Id) == "string" and Id ~= "" then
		local Name = AsTableResult.name
		
		return if type(Name) == "string" and Name ~= "" then { id = Id, name = Name } else nil
	else
		return nil
	end
end

return function(p1)
	-- upvalues: decodeEmoji (copy), asTable (copy)
	local List = {}
	local AsTableResult = asTable(p1)
	local AsTableResult1 = nil
	
	if AsTableResult == nil then
		AsTableResult1 = nil
	else
		local EmojiSets = AsTableResult.emoji_sets
		AsTableResult1 = asTable(EmojiSets)
	end
	if AsTableResult1 == nil then
		return List
	end
	for _, Value in AsTableResult1 do
		local AsTableResult2 = asTable(Value)
		local AsTableResult3 = nil
		
		if AsTableResult2 == nil then
			AsTableResult3 = nil
		else
			local EmojiPage = AsTableResult2.emoji_page
			AsTableResult3 = asTable(EmojiPage)
		end
		if AsTableResult3 ~= nil then
			for _, Value1 in AsTableResult3 do
				local DecodeEmojiResult = decodeEmoji(Value1)
				
				if DecodeEmojiResult ~= nil then
					table.insert(List, DecodeEmojiResult)
				end
			end
		end
	end
	return List
end