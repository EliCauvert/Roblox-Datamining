local Parent = script:FindFirstAncestor("SearchAutocompleteDev").Parent.Parent
local ConstantGetterModule = require(Parent.Dev.PageRuntimeDev.constantGetter)
local _ = Parent.SearchAutocomplete.Components.SearchAutocomplete

return function()
	-- upvalues: ConstantGetterModule (copy)
	return {
		node = ConstantGetterModule(nil),
		maxHeight = ConstantGetterModule(nil)
	}
end