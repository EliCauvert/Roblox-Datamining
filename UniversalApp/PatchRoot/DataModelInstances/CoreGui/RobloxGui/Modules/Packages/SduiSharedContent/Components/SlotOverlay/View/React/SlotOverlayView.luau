local TypedReactModule = require(script:FindFirstAncestor("Components").Parent.Parent.TypedReact.TypedReact)

local function slotPlaces(p1)
	return {
		{
			name = "topLeftSlot",
			corner = Vector2.new(0, 0),
			node = p1.topLeftSlot
		},
		{
			name = "topMiddleSlot",
			corner = Vector2.new(0.5, 0),
			node = p1.topMiddleSlot
		},
		{
			name = "topRightSlot",
			corner = Vector2.new(1, 0),
			node = p1.topRightSlot
		},
		{
			name = "centerLeftSlot",
			corner = Vector2.new(0, 0.5),
			node = p1.centerLeftSlot
		},
		{
			name = "centerMiddleSlot",
			corner = Vector2.new(0.5, 0.5),
			node = p1.centerMiddleSlot
		},
		{
			name = "centerRightSlot",
			corner = Vector2.new(1, 0.5),
			node = p1.centerRightSlot
		},
		{
			name = "bottomLeftSlot",
			corner = Vector2.new(0, 1),
			node = p1.bottomLeftSlot
		},
		{
			name = "bottomMiddleSlot",
			corner = Vector2.new(0.5, 1),
			node = p1.bottomMiddleSlot
		},
		{
			name = "bottomRightSlot",
			corner = Vector2.new(1, 1),
			node = p1.bottomRightSlot
		}
	}
end

return function(p1)
	-- upvalues: TypedReactModule (copy), slotPlaces (copy)
	local Padding = p1.padding or 0
	local config = {
		UIPadding = TypedReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, Padding),
			PaddingTop = UDim.new(0, Padding),
			PaddingRight = UDim.new(0, Padding),
			PaddingBottom = UDim.new(0, Padding)
		})
	}
	
	for _, value in slotPlaces(p1) do
		local Node = value.node
		
		if Node ~= nil then
			config[value.name] = TypedReactModule.createElement("Frame", {
				[TypedReactModule.Tag] = `data-testid=--sdui-slot-{value.name}`,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				AnchorPoint = value.corner,
				AutomaticSize = Enum.AutomaticSize.XY,
				Position = UDim2.fromScale(value.corner.X, value.corner.Y),
				Size = UDim2.new(0, 0, 0, 0)
			}, { item = Node })
		end
	end
	return TypedReactModule.createElement("Frame", {
		[TypedReactModule.Tag] = "data-testid=--sdui-slot-overlay",
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		LayoutOrder = p1.layoutOrder,
		AnchorPoint = p1.anchorPoint,
		AutomaticSize = p1.automaticSize,
		Size = p1.size or UDim2.new(1, 0, 1, 0),
		Position = p1.position,
		ZIndex = p1.zIndex
	}, config)
end