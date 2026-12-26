-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Flag = nil

return function()
	-- upvalues: Flag (ref)
	if Flag ~= nil then
		return Flag
	end
	if game:GetService("Players").LocalPlayer == nil then
		return false
	end
	if game.PlaceId == 0 then
		local Success, Result = pcall(function()
			return game:GetEngineFeature("SpeechToTextOutsideExperience")
		end)
		
		if not Success or Result ~= true then
			Flag = false
			
			return false
		end
	end
	local Success1, Result1 = pcall(Instance.new, "AudioSpeechToText")
	
	if Success1 then
		Result1:Destroy()
	end
	Flag = Success1
	
	return Success1
end