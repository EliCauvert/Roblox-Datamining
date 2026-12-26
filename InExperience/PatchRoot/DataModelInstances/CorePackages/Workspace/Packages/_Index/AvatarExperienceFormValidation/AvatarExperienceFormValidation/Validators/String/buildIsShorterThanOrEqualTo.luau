-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local FormValidationErrorEnumModule = require(script.Parent.Parent.Parent.FormValidationErrorEnum)

return function(p1)
	-- upvalues: FormValidationErrorEnumModule (copy)
	return function(Text)
		-- upvalues: p1 (copy), FormValidationErrorEnumModule (upval)
		local Length = utf8.len(Text)
		
		if Length ~= nil and Length <= p1 then
			return true
		else
			return false, FormValidationErrorEnumModule.FailedIsShorterThanOrEqualTo
		end
	end
end