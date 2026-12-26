-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local AuthCommonModule = require(Parent.AuthCommon)
local ArgCheckModule = require(Parent.ArgCheck)
local UsernameIssue = AuthCommonModule.Enums.UsernameIssue

return {
	isLengthTooShortOrTooLong = function(Text: string): boolean
		-- upvalues: ArgCheckModule (copy)
		ArgCheckModule.isType(Text, "string", "username passed into isLengthTooShortOrTooLong")
		local Length = string.len(Text)
		
		return Length < 3 or Length > 20
	end,
	hasBoundingUnderscore = function(Text: string): boolean
		-- upvalues: ArgCheckModule (copy)
		ArgCheckModule.isType(Text, "string", "username passed into hasBoundingUnderscore")
		
		return string.sub(Text, 1, 1) == "_" or string.sub(Text, -1) == "_"
	end,
	hasMultipleUnderscores = function(Text: string): boolean
		-- upvalues: ArgCheckModule (copy)
		ArgCheckModule.isType(Text, "string", "username passed into hasMultipleUnderscores")
		local _, Replaced2 = string.gsub(Text, "_", "")
		
		return Replaced2 > 1
	end,
	containsInvalidCharacter = function(Text: string): boolean
		-- upvalues: ArgCheckModule (copy)
		ArgCheckModule.isType(Text, "string", "username passed into containsInvalidCharacter")
		
		return string.match(Text, "[^_%w]") ~= nil
	end,
	locallyValidateUsername = function(p1, p2)
		-- upvalues: ArgCheckModule (copy), UsernameIssue (copy)
		ArgCheckModule.isType(p2, "string", "username passed into locallyValidateUsername")
		
		return {
			[UsernameIssue.LengthTooShortOrTooLong] = p1.isLengthTooShortOrTooLong(p2),
			[UsernameIssue.BoundingUnderscore] = p1.hasBoundingUnderscore(p2),
			[UsernameIssue.MultipleUnderscores] = p1.hasMultipleUnderscores(p2),
			[UsernameIssue.ContainsInvalidCharacter] = p1.containsInvalidCharacter(p2)
		}
	end
}