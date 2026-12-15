local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local SduiSharedContentModule = require(Parent.SduiSharedContent)

return function(p1)
	-- upvalues: ReactModule (copy), SduiSharedContentModule (copy)
	return ReactModule.createElement(SduiSharedContentModule.SduiPlaceholderTile, {
		showSubtitle = true,
		automaticSize = p1.automaticSize or Enum.AutomaticSize.Y,
		imageAspectRatio = p1.imageAspectRatio,
		layoutOrder = p1.layoutOrder,
		position = p1.position,
		size = p1.size,
		zIndex = p1.zIndex
	})
end