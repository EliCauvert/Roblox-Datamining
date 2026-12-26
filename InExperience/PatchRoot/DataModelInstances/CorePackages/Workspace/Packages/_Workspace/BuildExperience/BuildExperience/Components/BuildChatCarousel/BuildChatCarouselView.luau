-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.BuildChatCarouselTypes)
local View = FoundationModule.View

return function(Frame)
	-- upvalues: ReactModule (copy), View (copy)
	local TestId = Frame.testId or "BuildChatCarousel"
	local CardSize = Frame.cardSize
	local Elements = {}
	
	for LayoutOrder, Card in Frame.cards do
		Elements[`Card{LayoutOrder}`] = ReactModule.createElement(View, {
			tag = "radius-large clip",
			LayoutOrder = LayoutOrder,
			Size = UDim2.fromOffset(CardSize.X, CardSize.Y),
			testId = `{TestId}.Card{LayoutOrder}`
		}, {
			Content = Card.render({
				isSelected = LayoutOrder == Frame.selectedIndex,
				distanceFromSelected = math.abs(LayoutOrder - Frame.selectedIndex)
			})
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-medium size-full padding-y-medium",
		LayoutOrder = Frame.LayoutOrder,
		testId = TestId
	}, {
		Viewport = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "fill size-full-0",
			onAbsoluteSizeChanged = Frame.onViewportSizeChanged,
			testId = `{TestId}.Viewport`
		}, {
			DragSurface = ReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				[ReactModule.Event.InputBegan] = Frame.onDragInputBegan
			}, {
				Strip = ReactModule.createElement(View, {
					tag = "row gap-medium size-full",
					Position = Frame.stripOffset:map(function(XOffset): UDim2
						return UDim2.fromOffset(XOffset, 0)
					end)
				}, Elements)
			})
		})
	})
end