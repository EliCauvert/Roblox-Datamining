local ShouldUseDeviceSafeInsetsModule = require(script.Parent.shouldUseDeviceSafeInsets)

return function(ScreenGui)
	-- upvalues: ShouldUseDeviceSafeInsetsModule (copy)
	ScreenGui.ResetOnSpawn = false
	ScreenGui.IgnoreGuiInset = true
	
	if ShouldUseDeviceSafeInsetsModule then
		ScreenGui.ClipToDeviceSafeArea = false
	end
	ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	ScreenGui.DisplayOrder = 1
end