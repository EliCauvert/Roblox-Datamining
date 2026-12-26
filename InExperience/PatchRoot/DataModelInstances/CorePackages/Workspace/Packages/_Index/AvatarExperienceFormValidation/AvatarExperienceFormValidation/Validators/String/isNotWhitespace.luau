-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local FormValidationErrorEnumModule = require(script.Parent.Parent.Parent.FormValidationErrorEnum)

return function(Text: string)
	-- upvalues: FormValidationErrorEnumModule (copy)
	if string.match(Text, "%S") == nil then
		return false, FormValidationErrorEnumModule.FailedIsNotWhitespace
	else
		return true
	end
end