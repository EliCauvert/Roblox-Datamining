local Parent = script:FindFirstAncestor("Components").Parent.Parent
local UseBoundModule = require(Parent.PageRuntime.View.React.useBound)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: UseViewModelModule (copy), UseBoundModule (copy), TypedReactModule (copy)
	local UseBoundModuleResult = UseBoundModule(UseViewModelModule(p1.viewModel)(p1.viewModel.artMotion))
	local Art = p1.art
	local MapResult = UseBoundModuleResult:map(function(p2)
		return if p2 then p2.position else UDim2.new()
	end)
	local MapResult1 = UseBoundModuleResult:map(function(p2)
		return if p2 then p2.size else UDim2.new()
	end)
	local CornerRadius = p1.cornerRadius
	local _UDim2: UDim2 = if CornerRadius then UDim2.new(1, 0, 1, -CornerRadius) else UDim2.fromScale(1, 1)
	local ImageLabel = TypedReactModule.createElement("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundTransparency = 1,
		Image = Art.image,
		Position = UDim2.fromScale(0.5, 0),
		ScaleType = Enum.ScaleType.Stretch,
		Size = _UDim2,
		ZIndex = 1,
		[TypedReactModule.Tag] = "data-testid=HeaderArtImage"
	}, {
		Width = TypedReactModule.createElement("UISizeConstraint", {
			MinSize = Vector2.new(960, 0),
			MaxSize = Vector2.new(1920, 1e999)
		})
	})
	local UIGradient = TypedReactModule.createElement("UIGradient", { Rotation = 90, Color = Art.gradient })
	
	return TypedReactModule.createElement("Frame", {
		BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = if CornerRadius then 1 else 0,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Position = MapResult,
		Size = MapResult1,
		ZIndex = 0,
		[TypedReactModule.Tag] = "data-testid=HeaderArt"
	}, if CornerRadius then {
		Rounded = TypedReactModule.createElement("CanvasGroup", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, CornerRadius)
		}, {
			Corner = TypedReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, CornerRadius) }),
			Fill = TypedReactModule.createElement("Frame", {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				Size = _UDim2,
				ZIndex = 0,
				[TypedReactModule.Tag] = "data-testid=HeaderArtFill"
			}, { Gradient = UIGradient }),
			Image = ImageLabel
		})
	} else { Gradient = UIGradient, Image = ImageLabel })
end