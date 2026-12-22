local Parent = script:FindFirstAncestor("SduiTemplatePreview").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ErrorCollectorModule = require(script:FindFirstAncestor("SduiTemplatePreview").ErrorCollector)
local ScrollView = FoundationModule.ScrollView
local Text = FoundationModule.Text
local View = FoundationModule.View
local Scroll = {
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	CanvasSize = UDim2.fromScale(1, 0),
	ScrollingDirection = Enum.ScrollingDirection.Y,
	VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
}

return TypedReactModule.memo(function(p1)
	-- upvalues: ErrorCollectorModule (copy), TypedReactModule (copy), View (copy), Text (copy), ScrollView (copy), Scroll (copy)
	local Elements = {}
	
	for LayoutOrder, value in ErrorCollectorModule.summarize(p1.entries) do
		Elements[`error-{LayoutOrder}`] = TypedReactModule.createElement(View, {
			tag = "col gap-xsmall size-full-0 auto-y",
			LayoutOrder = LayoutOrder
		}, {
			Title = TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-medium text-wrap text-align-x-left content-system-alert",
				LayoutOrder = 1,
				Text = `[{value.entry.source}] {value.entry.errorType}{if value.count > 1 then ` ×{value.count}` else ""}`
			}),
			Detail = TypedReactModule.createElement(Text, {
				tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted",
				LayoutOrder = 2,
				Text = value.entry.detail
			})
		})
	end
	return TypedReactModule.createElement(ScrollView, { tag = "fill size-full-0", scroll = Scroll }, {
		List = if #p1.entries > 0 then TypedReactModule.createElement(View, { tag = "col gap-medium size-full-0 auto-y" }, Elements) else TypedReactModule.createElement(Text, {
			Text = "No errors.",
			tag = "size-full-0 auto-y text-caption-small text-wrap text-align-x-left content-muted"
		})
	})
end)