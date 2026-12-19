return function(): string
	local None = Enum.Platform.None
	pcall(function()
		-- upvalues: None (ref)
		None = game:GetService("UserInputService"):GetPlatform()
	end)
	
	if None == Enum.Platform.Windows or None == Enum.Platform.OSX then
		return "client"
	elseif None == Enum.Platform.IOS or None == Enum.Platform.Android or None == Enum.Platform.UWP then
		return "mobile"
	else
		local IsNoneMatch: boolean = None == Enum.Platform.XBox360 or (None == Enum.Platform.XBoxOne or (None == Enum.Platform.PS3 or (None == Enum.Platform.PS4 or (None == Enum.Platform.WiiU or game:GetEngineFeature("PlatformEnumPS5") and None == Enum.Platform.PS5))))
		
		return if IsNoneMatch then "console" else "unknownLua" .. tostring(None)
	end
end