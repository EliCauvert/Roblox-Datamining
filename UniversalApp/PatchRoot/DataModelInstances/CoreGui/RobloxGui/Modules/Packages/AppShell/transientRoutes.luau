local Frozen = table.freeze({})

return table.freeze({
	DATA_DIALOG = "DataDialog",
	dataDialogRoute = table.freeze({
		kind = "transient",
		name = "DataDialog",
		element = "dialog",
		load = nil,
		options = { dialog = Frozen }
	}),
	isDismissible = function(p1, p2): boolean
		return if p1.name == "DataDialog" then p2 == nil or p2.isDismissible ~= false else p1.options.isDismissible ~= false
	end,
	pageAs = function(p1, Element)
		-- upvalues: Frozen (copy)
		local Header = p1.options.header
		
		return table.freeze({
			kind = "transient",
			name = p1.name,
			element = Element,
			load = p1.load,
			preload = p1.preload,
			viewModel = p1.viewModel,
			options = {
				parameters = p1.options.parameters,
				dialog = if Element == "dialog" then Frozen else nil,
				header = {
					titleKey = if Header then Header.titleKey else nil,
					policyTitle = if Header then Header.policyTitle else nil
				}
			}
		})
	end
})