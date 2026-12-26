-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local _ = require(script:FindFirstAncestor("DataHydration").Parent.MomentsTypes)
local IsCanonicalNonzeroUuidModule = require(script.Parent.isCanonicalNonzeroUuid)

return {
	resolveEmoteIdForReaction = function(List, Text: string)
		local Replaced = string.gsub(string.lower(Text), "%-", "")
		local Cry: string = if Replaced == "crying" then "cry" else Replaced
		
		for _, Value in List do
			if Value.id == Text then
				return Value.id
			end
			local Replaced1 = string.gsub(string.lower(Value.name), "%-", "")
			
			if (if Replaced1 == "crying" then "cry" else Replaced1) == Cry then
				return Value.id
			end
		end
		return Text
	end,
	resolveOptionalEmoteIdForReaction = function(List, Text: string)
		-- upvalues: IsCanonicalNonzeroUuidModule (copy)
		local Replaced = string.gsub(string.lower(Text), "%-", "")
		local Cry: string = if Replaced == "crying" then "cry" else Replaced
		
		for _, Value in List do
			local Replaced1 = string.gsub(string.lower(Value.name), "%-", "")
			
			if (if Replaced1 == "crying" then "cry" else Replaced1) == Cry and IsCanonicalNonzeroUuidModule(Value.id) then
				return Value.id
			end
		end
		return nil
	end,
	reactionTypeForEmoteId = function(List, Id)
		for _, Value in List do
			if Value.id == Id then
				local Replaced = string.gsub(string.lower(Value.name), "%-", "")
				
				return if Replaced == "crying" then "cry" else Replaced
			end
		end
		return Id
	end,
	normalizeName = function(Text: string): string
		local Replaced = string.gsub(string.lower(Text), "%-", "")
		
		return if Replaced == "crying" then "cry" else Replaced
	end
}