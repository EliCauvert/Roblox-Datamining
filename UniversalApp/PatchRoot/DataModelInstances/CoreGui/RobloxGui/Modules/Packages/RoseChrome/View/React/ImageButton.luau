local Parent = script:FindFirstAncestor("RoseChrome").Parent
local FoundationModule = require(Parent.Foundation)
local TypedReactModule = require(Parent.TypedReact.TypedReact)

return {
	ImageButton = TypedReactModule.memo(function(p1)
		-- upvalues: TypedReactModule (copy), FoundationModule (copy)
		return TypedReactModule.createElement(FoundationModule.View, {
			tag = "row auto-x size-0-1000 align-x-center align-y-center gap-small padding-x-small radius-circle",
			onActivated = p1.onActivated,
			LayoutOrder = p1.layoutOrder,
			testId = p1.testId
		}, {
			Image = TypedReactModule.createElement(FoundationModule.Image, {
				tag = "size-900 radius-circle",
				LayoutOrder = 1,
				Image = p1.image
			}),
			Label = if p1.label == nil then nil else TypedReactModule.createElement(FoundationModule.Text, {
				tag = "auto-xy text-label-large content-default",
				LayoutOrder = 2,
				Text = p1.label
			})
		})
	end),
	isImage = function(Text: string): boolean
		return Text ~= nil and string.find(Text, "://", 1, true) ~= nil
	end
}