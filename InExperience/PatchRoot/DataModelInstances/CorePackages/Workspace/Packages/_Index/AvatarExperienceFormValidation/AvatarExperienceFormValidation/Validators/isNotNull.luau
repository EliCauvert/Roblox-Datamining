-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local FormValidationErrorEnumModule = require(script.Parent.Parent.FormValidationErrorEnum)

return function(p1)
	-- upvalues: FormValidationErrorEnumModule (copy)
	if p1 == nil then
		return false, FormValidationErrorEnumModule.FailedIsNotNull
	else
		return true
	end
end