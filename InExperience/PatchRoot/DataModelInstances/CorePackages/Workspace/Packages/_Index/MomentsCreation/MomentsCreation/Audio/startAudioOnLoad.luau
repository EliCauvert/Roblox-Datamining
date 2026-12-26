-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

return function(Sound: Sound, Callback)
	local Connection = Sound:GetPropertyChangedSignal("IsReady"):Connect(function()
		-- upvalues: Sound (copy), Callback (copy)
		if not Sound.IsReady then return end
		Sound.TimePosition = Sound.PlaybackRegion.Min
		
		if Callback() then
			Sound.PlaybackSpeed = 1
			
			if not Sound.IsPlaying then
				Sound:Play()
			end
		end
	end)
	
	if not Sound.IsReady then
		return Connection
	end
	Sound.TimePosition = Sound.PlaybackRegion.Min
	
	if Callback() then
		Sound.PlaybackSpeed = 1
		
		if not Sound.IsPlaying then
			Sound:Play()
		end
	end
	return Connection
end