return function(): string
	local v1 = "Other"
	pcall(function()
		-- upvalues: v1 (ref)
		local Platform = game:GetService("UserInputService"):GetPlatform()
		
		if Platform == Enum.Platform.Android then
			v1 = "Android"
			
			return
		end
		if Platform == Enum.Platform.IOS then
			v1 = "iOS"
			
			return
		end
		if Platform == Enum.Platform.Windows then
			v1 = "Win"
			
			return
		end
		if Platform == Enum.Platform.UWP then
			v1 = "UWP"
			
			return
		end
		if Platform == Enum.Platform.OSX then
			v1 = "Mac"
			
			return
		end
		if Platform == Enum.Platform.XBox360 or Platform == Enum.Platform.XBoxOne then
			v1 = "XBox"
			
			return
		end
		if Platform == Enum.Platform.PS4 or game:GetEngineFeature("PlatformEnumPS5") and Platform == Enum.Platform.PS5 then
			v1 = "PS"
		end
	end)
	
	return v1
end