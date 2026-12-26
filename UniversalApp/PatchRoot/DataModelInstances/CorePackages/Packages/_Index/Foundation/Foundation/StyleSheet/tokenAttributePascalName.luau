-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local ColorScopeKeepPrefixModule = require(script.Parent.colorScopeKeepPrefix)

local function kebabToPascal(Text: string)
	return (Text:gsub("^%-?(.)", function(Text: string): string
		return Text:upper()
	end):gsub("%-(.)", function(Text: string): string
		return Text:upper()
	end))
end

return function(Segment, p1): string
	-- upvalues: kebabToPascal (copy), ColorScopeKeepPrefixModule (copy)
	local KebabToPascalResult: string = kebabToPascal(p1)
	
	return if ColorScopeKeepPrefixModule[Segment] and string.sub(KebabToPascalResult, 1, #Segment) == Segment then string.sub(KebabToPascalResult, #Segment + 1) else KebabToPascalResult
end