-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local GetNumericalApplicationIdModule = require(script.Parent.getNumericalApplicationId)

local function getRolloutEnabledForUser(Callback, p1): boolean --[[ Line: 9 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetNumericalApplicationIdModule (copy)
	local CallbackResult: number = Callback()
	local NumericalApplicationIdModule: number = GetNumericalApplicationIdModule(p1)
	
	return if NumericalApplicationIdModule == nil then CallbackResult >= 100 else NumericalApplicationIdModule % 100 + 1 <= CallbackResult
end

return function(p1, p2)
	-- upvalues: GetNumericalApplicationIdModule (copy), getRolloutEnabledForUser (copy)
	local RolloutEnabledForUser: boolean = getRolloutEnabledForUser(p1, p2)
	
	return function()
		-- upvalues: RolloutEnabledForUser (copy)
		return RolloutEnabledForUser
	end
end