-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local Flag = false

return {
	beginOutsideTrialIndicator = function()
		-- upvalues: Flag (ref)
		Flag = true
	end,
	finishOutsideTrialIndicator = function()
		-- upvalues: Flag (ref)
		Flag = false
	end,
	isOutsideTrialIndicator = function()
		-- upvalues: Flag (ref)
		return Flag
	end
}