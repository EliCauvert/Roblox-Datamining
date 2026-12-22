local Parent = script:FindFirstAncestor("SearchLandingDev").Parent.Parent
local _ = Parent.SearchLanding
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)

local function noop() end

return function()
	-- upvalues: ConstantGetterModule (copy), noop (copy)
	return {
		headerHeight = ConstantGetterModule(64),
		isSpotlightContained = ConstantGetterModule(false),
		autocomplete = ConstantGetterModule(nil),
		replacesBody = ConstantGetterModule(false),
		onCancel = noop
	}
end