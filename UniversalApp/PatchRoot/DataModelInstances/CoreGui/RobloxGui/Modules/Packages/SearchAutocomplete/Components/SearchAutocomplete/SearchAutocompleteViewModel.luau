local SignalsModule = require(script:FindFirstAncestor("Components").Parent.Parent.Signals)
local SearchAutocompleteSduiFeaturesModule = require(script.Parent.Parent.Parent.Generated.SearchAutocompleteSduiFeatures)

return function(p1)
	-- upvalues: SignalsModule (copy), SearchAutocompleteSduiFeaturesModule (copy)
	return {
		node = SearchAutocompleteSduiFeaturesModule.SearchAutocomplete.create(p1, {
			fields = SignalsModule.createComputed(function(p2)
				-- upvalues: p1 (copy)
				local Prefix = p1.inputs(p2).prefix
				
				return if Prefix == "" then nil else { prefix = Prefix }
			end)
		}).node,
		maxHeight = SignalsModule.createComputed(function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).maxHeight
		end)
	}
end