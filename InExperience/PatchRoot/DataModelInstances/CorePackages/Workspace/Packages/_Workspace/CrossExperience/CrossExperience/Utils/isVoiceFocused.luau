-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ConstantsModule = require(script:FindFirstAncestor("CrossExperience").Constants)
local v1 = nil
local Flag = false

local function v3() --[[ Line: 7 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Flag (ref), v1 (ref)
	if not Flag then
		local Success, Result = pcall(function()
			return game:GetService("AudioFocusService")
		end)
		
		if Success and Result then
			v1 = Result
		end
		Flag = true
	end
	return v1
end

return function(): boolean
	-- upvalues: Flag (ref), v1 (ref), ConstantsModule (copy), v3 (copy)
	local AudioFocusService = v3()
	
	return if AudioFocusService then AudioFocusService:GetFocusedContextId() == ConstantsModule.AUDIO_FOCUS_MANAGEMENT.CEV.CONTEXT_ID else false
end