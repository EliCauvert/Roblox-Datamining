return function(PreferredTextSize)
	local UserGameSettings = UserSettings():GetService("UserGameSettings")
	local PreferredTextSize1 = UserGameSettings.PreferredTextSize
	UserGameSettings.PreferredTextSize = PreferredTextSize
	
	return function()
		-- upvalues: UserGameSettings (copy), PreferredTextSize1 (copy)
		UserGameSettings.PreferredTextSize = PreferredTextSize1
	end
end