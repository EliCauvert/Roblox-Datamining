local Parent = script:FindFirstAncestor("UserInfoHeaderWidgetDev").Parent.Parent
local _ = Parent.UserInfoHeaderWidget.Components.UserInfoHeaderWidget
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		width = ConstantGetterModule(288),
		displayName = ConstantGetterModule("Builderman"),
		thumbnail = ConstantGetterModule("rbxthumb://type=AvatarHeadShot&id=156&w=150&h=150"),
		isVerified = ConstantGetterModule(false),
		isRobloxSubscriber = ConstantGetterModule(false),
		isAvatarOnly = ConstantGetterModule(false),
		showMarks = ConstantGetterModule(true),
		focusCursor = ConstantGetterModule({ offset = 6, radius = UDim.new(0, 18) }),
		shouldOpenProfile = ConstantGetterModule(true),
		onActivated = function() end
	}
end