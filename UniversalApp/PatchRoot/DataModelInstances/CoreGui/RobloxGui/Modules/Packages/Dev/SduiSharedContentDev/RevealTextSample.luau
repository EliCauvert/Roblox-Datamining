local Parent = script:FindFirstAncestor("SduiSharedContentDev").Parent.Parent
local _ = Parent.SduiSharedContent.Components.RevealText
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		inputs = ConstantGetterModule({
			text = "Reveal this text",
			componentConfig = nil,
			analyticsContext = nil
		}),
		text = ConstantGetterModule("Reveal this"),
		fullText = ConstantGetterModule("Reveal this text")
	}
end