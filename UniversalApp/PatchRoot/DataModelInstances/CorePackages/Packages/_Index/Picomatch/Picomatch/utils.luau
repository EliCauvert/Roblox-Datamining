local Parent = script.Parent
local LuauPolyfillModule = require(Parent.Parent.LuauPolyfill)
local Array = LuauPolyfillModule.Array
local Boolean = LuauPolyfillModule.Boolean
local String1 = LuauPolyfillModule.String
local ConstantsModule = require(Parent.constants)
local REGEXSPECIALCHARS = ConstantsModule.REGEX_SPECIAL_CHARS
local REGEXSPECIALCHARSGLOBAL = ConstantsModule.REGEX_SPECIAL_CHARS_GLOBAL
local Utils = {
	isObject = function(p1): boolean
		-- upvalues: Array (copy)
		return p1 ~= nil and (typeof(p1) == "table" and not Array.isArray(p1))
	end,
	hasRegexChars = function(Text: string): boolean
		-- upvalues: REGEXSPECIALCHARS (copy)
		return string.match(Text, REGEXSPECIALCHARS) ~= nil
	end
}

function Utils.isRegexChar(p1)
	-- upvalues: Utils (copy)
	return #p1 == 1 and Utils.hasRegexChars(p1)
end

local StringReplaceFunction = require(Parent.stringUtils).stringReplace

function Utils.escapeRegex(p1)
	-- upvalues: StringReplaceFunction (copy), REGEXSPECIALCHARSGLOBAL (copy)
	return StringReplaceFunction(p1, REGEXSPECIALCHARSGLOBAL, function(Text): string
		return "\\" .. Text
	end)
end

function Utils:toPosixSlashes()
	error("toPosixSlashes not implemented")
end

function Utils:removeBackslashes()
	error("removeBackslashes not implemented")
end

function Utils.supportsLookbehinds(): boolean
	return false
end

function Utils.isWindows(p1)
	return typeof(p1) == "table" and typeof(p1.windows) == "boolean" and p1.windows
end

function Utils.escapeLast(Text: string, p1, p2)
	-- upvalues: String1 (copy), Utils (copy)
	local LastIndexOfResult: number = String1.lastIndexOf(Text, p1, p2)
	
	return if LastIndexOfResult == -1 then Text elseif Text:sub(LastIndexOfResult - 1, LastIndexOfResult - 1) == "\\" then Utils.escapeLast(Text, p1, LastIndexOfResult - 1) else ("%s%s"):format(String1.slice(Text, 1, LastIndexOfResult), String1.slice(Text, LastIndexOfResult))
end

function Utils.removePrefix(SliceResult, p1)
	-- upvalues: String1 (copy)
	local P11 = p1 or {}
	local SliceResult1 = SliceResult
	
	if String1.startsWith(SliceResult1, "./") then
		SliceResult1 = String1.slice(SliceResult1, 3)
		P11.prefix = "./"
	end
	return SliceResult1
end

function Utils.wrapOutput(p1, p2, p3): string
	-- upvalues: Boolean (copy)
	local P14 = p3 or {}
	local Text: string = ("%s(?:%s)%s"):format(if Boolean.toJSBoolean(P14.contains) then "" else "^", p1, if Boolean.toJSBoolean(P14.contains) then "" else "$")
	
	if (p2 or {}).negated == true then
		Text = ("(?:^(?!%s).*$)"):format(Text)
	end
	return Text
end

return Utils