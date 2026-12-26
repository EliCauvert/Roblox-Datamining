-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	if p1 == nil then
		return false
	else
		local Success, Result = pcall(function(): boolean
			-- upvalues: p1 (copy)
			if game:GetFastFlag("EnableManualVad") then
				p1.VoiceDetectedOverride = false
				p1.DisableVoiceDetection = true
				
				return true
			else
				return false
			end
		end)
		
		return Success and Result
	end
end