local list = {
	{
		name = "_FullscreenTestGui",
		screenInsets = Enum.ScreenInsets.None
	},
	{
		name = "_DeviceTestGui",
		screenInsets = Enum.ScreenInsets.DeviceSafeInsets
	},
	{
		name = "_CoreUiTestGui",
		screenInsets = Enum.ScreenInsets.CoreUISafeInsets
	}
}

return function(Callback)
	-- upvalues: list (copy)
	local List = {}
	local List1 = {}
	
	for _, value in list do
		local ScreenInsets = value.screenInsets
		local ScreenGui = Instance.new("ScreenGui")
		ScreenGui.Name = value.name
		ScreenGui.Parent = game:GetService("CoreGui")
		ScreenGui.ScreenInsets = ScreenInsets
		table.insert(List, ScreenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(Callback))
		table.insert(List, ScreenGui:GetPropertyChangedSignal("AbsolutePosition"):Connect(Callback))
		table.insert(List1, ScreenGui)
	end
	return function()
		-- upvalues: List (copy), List1 (copy)
		for _, Connection in List do
			Connection:Disconnect()
		end
		for _, value in List1 do
			value:Destroy()
		end
	end
end