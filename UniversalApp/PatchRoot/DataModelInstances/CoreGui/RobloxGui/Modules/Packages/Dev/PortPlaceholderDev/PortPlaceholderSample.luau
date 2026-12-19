local Parent = script:FindFirstAncestor("PortPlaceholderDev").Parent.Parent
local _ = Parent.PortPlaceholder
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return { surface = ConstantGetterModule("Game Details") }
end