-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local View = FoundationModule.View
local GetSduiComponentWrapperFunction = SduiCoreSystemModule.getSduiComponentWrapper

return ReactModule.memo(function(p1)
	-- upvalues: GetSduiComponentWrapperFunction (copy), ReactModule (copy), View (copy)
	local LayoutOrder = p1.layoutOrder
	local Elements = {}
	
	for Index, Item in p1.items do
		Elements[`Item_${Index}`] = ReactModule.createElement(GetSduiComponentWrapperFunction(Item), {
			componentConfig = Item,
			sduiContext = p1.sduiContext,
			parentAnalyticsContext = p1.analyticsContext,
			extraLocalProps = { index = Index, layoutOrder = Index },
			debugName = `AssociatedItemsRow-Item-${Index}`
		})
	end
	return ReactModule.createElement(View, {
		tag = "col gap-medium size-full-0 auto-y",
		LayoutOrder = LayoutOrder
	}, {
		ItemsScroll = ReactModule.createElement("ScrollingFrame", {
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			ClipsDescendants = false,
			ScrollBarThickness = 0,
			Selectable = false,
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			ElasticBehavior = Enum.ElasticBehavior.Always,
			ScrollingDirection = Enum.ScrollingDirection.X
		}, {
			ItemsRow = ReactModule.createElement(View, { tag = "row gap-small auto-xy size-full-0" }, Elements)
		}),
		Footer = p1.footerComponent
	})
end)