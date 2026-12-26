-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local v1 = nil
local Flag = false

local function v2() --[[ Line: 3 | Recovered 1 call inlined by the compiler ]]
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

return function(Callback: (any) -> ())
	-- upvalues: Flag (ref), v1 (ref), v2 (copy)
	local AudioFocusService = v2()
	
	if AudioFocusService then
		local FocusedContextId = AudioFocusService:GetFocusedContextId()
		Callback(FocusedContextId)
		
		local function Callback1()
			-- upvalues: AudioFocusService (copy), FocusedContextId (ref), Callback (copy)
			local FocusedContextId1 = AudioFocusService:GetFocusedContextId()
			
			if FocusedContextId ~= FocusedContextId1 then
				FocusedContextId = FocusedContextId1
				Callback(FocusedContextId)
			end
		end
		
		AudioFocusService.OnContextRegistered:Connect(Callback1)
		AudioFocusService.OnContextUnregistered:Connect(Callback1)
		AudioFocusService.OnDeafenVoiceAudio:Connect(Callback1)
		AudioFocusService.OnUndeafenVoiceAudio:Connect(Callback1)
	end
end