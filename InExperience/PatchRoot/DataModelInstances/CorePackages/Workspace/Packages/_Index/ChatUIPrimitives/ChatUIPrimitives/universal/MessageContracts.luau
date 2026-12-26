-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local TypesModule = require(script.Parent.Types)

return {
	isValidMessage = function(p1): boolean
		-- upvalues: TypesModule (copy)
		return TypesModule.isValidMessage(p1) == true
	end,
	isValidMessageDraft = function(p1): boolean
		-- upvalues: TypesModule (copy)
		return TypesModule.isValidMessageDraft(p1) == true
	end
}