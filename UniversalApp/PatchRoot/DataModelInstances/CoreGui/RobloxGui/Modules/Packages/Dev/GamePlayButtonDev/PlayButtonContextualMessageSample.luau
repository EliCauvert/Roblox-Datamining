local Parent = script:FindFirstAncestor("GamePlayButtonDev").Parent.Parent
local _ = Parent.GamePlayButton.Components.PlayButtonContextualMessage
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		message = ConstantGetterModule("Your friends are playing"),
		layoutOrder = ConstantGetterModule(nil),
		impressionStamp = ConstantGetterModule(nil)
	}
end