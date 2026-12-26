-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local LoggerModule = require(Foundation.Utility.Logger)
local UseTokensModule = require(Foundation.Providers.Style.useTokens)

return function(Scale)
	-- upvalues: UseTokensModule (copy), LoggerModule (copy)
	local UseTokensModuleResult = UseTokensModule()
	local ScaledScale = Scale * UseTokensModuleResult.Config.UI.Scale
	
	if ScaledScale <= UseTokensModuleResult.Size.Size_3000 then
		LoggerModule:warning("useScaledValue should be used for values larger than Size tokens. For smaller values, please align to a Size or derivative token.")
	end
	return ScaledScale
end