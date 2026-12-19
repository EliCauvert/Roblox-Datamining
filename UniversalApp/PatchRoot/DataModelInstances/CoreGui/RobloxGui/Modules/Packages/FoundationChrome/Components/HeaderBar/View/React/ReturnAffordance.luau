local Parent = script:FindFirstAncestor("Components").Parent.Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local IconName = FoundationModule.Enums.IconName

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy), IconName (copy)
	local Place = p1.place
	
	return if Place == nil then nil else TypedReactModule.createElement("Frame", {
		ref = p1.frameRef,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = Place.position,
		Size = Place.size,
		ZIndex = p1.zIndex,
		[TypedReactModule.Tag] = "data-testid=ReturnAffordance"
	}, {
		IconButton = TypedReactModule.createElement(FoundationModule.IconButton, {
			testId = "ReturnAffordance.Button",
			icon = if Place.isClose then IconName.X else IconName.ChevronLargeLeft,
			onActivated = p1.onActivated
		})
	})
end