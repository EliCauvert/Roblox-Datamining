local Parent = script:FindFirstAncestor("FoundationChromeDev").Parent.Parent
local _ = Parent.FoundationChrome.Components.StudioCta
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		tooltip = ConstantGetterModule({
			content = ConstantGetterModule(nil),
			isOpen = ConstantGetterModule(false),
			anchorRef = ConstantGetterModule(nil),
			inputs = ConstantGetterModule({ title = "" }),
			onAnchorRef = function(_) end,
			onToggle = function(_) end,
			onHover = function() end
		})
	}
end