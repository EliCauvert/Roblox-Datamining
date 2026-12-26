-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local GetEngineUGCValidateTexturePackCPlusPlusModule = require(script.Parent.Parent.flags.getEngineUGCValidateTexturePackCPlusPlus)
game:DefineFastFlag("UGCValidateCheckTexturePackOwner", false)

return function()
	-- upvalues: GetEngineUGCValidateTexturePackCPlusPlusModule (copy)
	return game:GetFastFlag("UGCValidateCheckTexturePackOwner") and GetEngineUGCValidateTexturePackCPlusPlusModule()
end