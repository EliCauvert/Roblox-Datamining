local Parent = script:FindFirstAncestor("ProfilePeekDev").Parent.Parent
local _ = Parent.ProfilePeek
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		summary = ConstantGetterModule("User 156 opened from a friends list")
	}
end