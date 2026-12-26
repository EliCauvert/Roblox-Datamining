-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local function group(List, Text): string --[[ Line: 29 | Recovered 9 calls inlined by the compiler ]]
	return "(" .. Text .. (if type(List) == "string" then List else table.concat(List, "|")) .. ")"
end

return {
	SLASH = "\\/",
	QUESTION = "\\?",
	DASH = "\\-",
	DOT = "\\.",
	HASH = "\\#",
	COLON = "\\:",
	STRING_START = "^",
	STRING_END = "$",
	NON_WHITESPACE = "\\S",
	WHITESPACE = "\\s",
	ALPHANUMERIC = "\\w",
	oneOf = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?:")
	end,
	capture = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "")
	end,
	zeroOrOneOf = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?:") .. "?"
	end,
	zeroOrMore = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?:") .. "*"
	end,
	oneOrMore = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?:") .. "+"
	end,
	lookahead = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?=")
	end,
	lookbehind = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?<=")
	end,
	negativeLookahead = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?!")
	end,
	negativeLookbehind = function(p1): string
		-- upvalues: group (copy)
		return group(p1, "?<!")
	end,
	matchWhole = function(Text): string
		return "^" .. Text .. "$"
	end,
	regexOr = function(Text, Text1): string
		return Text .. "|" .. Text1
	end,
	set = function(Text): string
		return "[" .. Text .. "]"
	end,
	notSet = function(Text): string
		return "[" .. "^" .. Text .. "]"
	end
}