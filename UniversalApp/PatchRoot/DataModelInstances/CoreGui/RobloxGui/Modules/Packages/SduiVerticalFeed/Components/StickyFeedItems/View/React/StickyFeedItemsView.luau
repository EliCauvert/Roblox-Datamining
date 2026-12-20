local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local _ = script:FindFirstAncestor("Components")
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local RenderFeedRowsModule = require(script:FindFirstAncestor("SduiVerticalFeed").View.React.renderFeedRows)
local UseViewModelModule = require(Parent.PageRuntime.View.React.useViewModel)

return function(p1)
	-- upvalues: UseViewModelModule (copy), RenderFeedRowsModule (copy), TypedReactModule (copy), FoundationModule (copy)
	local ViewModel = p1.viewModel
	local v1 = UseViewModelModule(ViewModel)(ViewModel.header)
	
	if v1 == nil then
		return nil
	else
		local PaddingTop: number = v1.paddingTop
		local PaddingBottom: number = v1.paddingBottom
		
		return TypedReactModule.createElement(FoundationModule.View, {
			tag = if v1.contentTag then `col size-full-0 auto-y {v1.contentTag}` else "col size-full-0 auto-y"
		}, {
			TopSpacer = if PaddingTop and PaddingTop > 0 then TypedReactModule.createElement(FoundationModule.View, { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, PaddingTop) }) else nil,
			StickyContent = TypedReactModule.createElement(FoundationModule.View, {
				tag = "col size-full-0 auto-y",
				LayoutOrder = 2,
				layout = v1.contentLayout
			}, (RenderFeedRowsModule(v1.rows))),
			BottomSpacer = if PaddingBottom and PaddingBottom > 0 then TypedReactModule.createElement(FoundationModule.View, {
				LayoutOrder = 3,
				Size = UDim2.new(1, 0, 0, PaddingBottom)
			}) else nil,
			StickyDivider = TypedReactModule.createElement(FoundationModule.Divider, {
				LayoutOrder = 4,
				orientation = FoundationModule.Enums.Orientation.Horizontal
			})
		})
	end
end