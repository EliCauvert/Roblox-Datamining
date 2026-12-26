-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local EmojiListModule = require(script:FindFirstAncestor("ExpChat").Parent.EmojiList)
local ExpChatLargerSingularEmojiBlacklist = game:DefineFastString("ExpChatLargerSingularEmojiBlacklist", "")
local Character = utf8.char(65039)

local function stripPresentationSelectors(Text: string): string --[[ Line: 26 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Character (copy)
	return (string.gsub(Text, Character, ""))
end

local function getBlacklistedEmojiNames()
	-- upvalues: ExpChatLargerSingularEmojiBlacklist (copy)
	local T = {}
	
	for i in string.gmatch(ExpChatLargerSingularEmojiBlacklist, "[^,%s]+") do
		T[i] = true
	end
	return T
end

local v1 = nil

local function getSupportedEmojis()
	-- upvalues: v1 (ref), ExpChatLargerSingularEmojiBlacklist (copy), EmojiListModule (copy), Character (copy), stripPresentationSelectors (copy)
	if not v1 then
		local T = {}
		
		for i in string.gmatch(ExpChatLargerSingularEmojiBlacklist, "[^,%s]+") do
			T[i] = true
		end
		local T1 = {}
		
		for i1, Value in EmojiListModule do
			if not T[i1] then
				T1[stripPresentationSelectors(Value.base)] = true
			end
		end
		v1 = T1
	end
	return v1
end

return function(Text: string): boolean
	-- upvalues: getSupportedEmojis (copy), Character (copy), stripPresentationSelectors (copy)
	return getSupportedEmojis()[stripPresentationSelectors(string.match(Text, "^%s*(.-)%s*$"))] == true
end