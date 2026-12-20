return table.freeze({
	shouldReceiveDesktopChannelNotifications = function(): boolean
		local None = Enum.Platform.None
		pcall(function()
			-- upvalues: None (ref)
			None = game:GetService("UserInputService"):GetPlatform()
		end)
		
		return None == Enum.Platform.Windows or (None == Enum.Platform.OSX or None == Enum.Platform.UWP)
	end
})