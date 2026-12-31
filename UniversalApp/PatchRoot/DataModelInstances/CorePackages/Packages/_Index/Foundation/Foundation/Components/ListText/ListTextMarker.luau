local Foundation = script:FindFirstAncestor("Foundation")
local ReactModule = require(Foundation.Parent.React)
local IconModule = require(Foundation.Components.Icon)
local ListTextTypeModule = require(Foundation.Enums.ListTextType)
local TextModule = require(Foundation.Components.Text)
local _ = require(Foundation.Components.Types)
local ViewModule = require(Foundation.Components.View)
local _ = require(script.Parent.useListTextVariants)

return ReactModule.memo(function(Frame: Frame)
	-- upvalues: ListTextTypeModule (copy), ReactModule (copy), TextModule (copy), ViewModule (copy), IconModule (copy)
	local VariantProps = Frame.variantProps
	local _UDim2 = UDim2.fromOffset(Frame.width, Frame.height)
	
	if Frame.type == ListTextTypeModule.Ordered then
		return ReactModule.createElement(TextModule, {
			Text = Frame.label,
			tag = if Frame.height < Frame.width then VariantProps.widenedNumber.tag else VariantProps.number.tag,
			Size = _UDim2,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		})
	else
		local IsDepthMatch = Frame.depth % 2 == 1
		local Icon = Frame.icon
		
		return ReactModule.createElement(ViewModule, {
			tag = VariantProps.marker.tag,
			Size = _UDim2,
			LayoutOrder = Frame.LayoutOrder,
			testId = Frame.testId
		}, {
			Marker = if Frame.type == ListTextTypeModule.Unordered then ReactModule.createElement(ViewModule, {
				LayoutOrder = 1,
				Size = VariantProps.bullet.size,
				backgroundStyle = if IsDepthMatch then nil else VariantProps.bullet.backgroundStyle,
				stroke = if IsDepthMatch then VariantProps.hollowBullet.stroke else nil,
				testId = `{Frame.testId}--bullet`
			}) elseif Frame.type == ListTextTypeModule.Icon and Icon then ReactModule.createElement(IconModule, {
				LayoutOrder = 1,
				name = if type(Icon) == "string" then Icon else Icon.name,
				variant = if type(Icon) == "table" then Icon.variant else nil,
				size = VariantProps.icon.size,
				testId = `{Frame.testId}--icon`
			}) else nil
		})
	end
end)