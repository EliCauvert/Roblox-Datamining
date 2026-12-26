-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CrossExperience = script:FindFirstAncestor("CrossExperience")
local ConstantsModule = require(CrossExperience.Constants)
local ObserveCurrentContextIdModule = require(CrossExperience.Utils.observeCurrentContextId)

return function(Callback)
	-- upvalues: ObserveCurrentContextIdModule (copy), ConstantsModule (copy)
	local IsContextIdMatch = nil
	ObserveCurrentContextIdModule(function(ContextId)
		-- upvalues: ConstantsModule (upval), IsContextIdMatch (ref), Callback (copy)
		local IsContextIdMatch1 = ContextId == ConstantsModule.AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID
		
		if IsContextIdMatch1 ~= IsContextIdMatch then
			IsContextIdMatch = IsContextIdMatch1
			Callback(IsContextIdMatch)
		end
	end)
end