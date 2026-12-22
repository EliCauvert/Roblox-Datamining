local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return function(p1)
	-- upvalues: TypedReactModule (copy), FoundationModule (copy)
	local InlineSize = p1.inlineSize
	local Element = TypedReactModule.createElement(p1.widget, {
		action = p1.action,
		entryKey = p1.entryKey,
		headerKey = p1.headerKey,
		form = p1.form,
		shell = p1.shell
	})
	local HeldSize = p1.heldSize
	local FormWidth = if InlineSize == nil and HeldSize == nil then p1.formWidth else nil
	
	return TypedReactModule.createElement(FoundationModule.View, {
		tag = if InlineSize == nil and HeldSize == nil then if FormWidth == nil then "auto-xy" else "auto-y" else nil,
		Size = if HeldSize == nil then if FormWidth == nil then InlineSize else UDim2.fromOffset(FormWidth, 0) else UDim2.fromOffset(HeldSize, HeldSize),
		LayoutOrder = p1.layoutOrder,
		ref = p1.frameRef,
		testId = p1.testId
	}, {
		Action = if InlineSize == nil then if FormWidth == nil then TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AutomaticSize = if HeldSize == nil then Enum.AutomaticSize.XY else Enum.AutomaticSize.None,
			Size = if HeldSize == nil then UDim2.new() else UDim2.fromScale(1, 1),
			Visible = HeldSize == nil
		}, { Widget = Element }) else TypedReactModule.createElement(FoundationModule.View, { tag = "auto-y row", Size = UDim2.fromScale(1, 0) }, { Widget = Element }) else TypedReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(1, 1),
			Visible = not p1.isHidden
		}, { Widget = Element })
	})
end