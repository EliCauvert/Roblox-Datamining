return function()
	if game.PlaceId == 0 then
		pcall(function()
			local SoundService = game:GetService("SoundService")
			local OutputDevices = SoundService:GetOutputDevices()
			
			if type(OutputDevices) == "table" and #OutputDevices == 0 then
				SoundService:SetSoundEnabled(true)
			end
		end)
		
		return
	end
end