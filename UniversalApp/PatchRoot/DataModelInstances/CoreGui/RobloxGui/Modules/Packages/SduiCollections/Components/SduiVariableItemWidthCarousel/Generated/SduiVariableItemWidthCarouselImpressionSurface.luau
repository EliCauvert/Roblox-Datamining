local Components = script:FindFirstAncestor("Components")
local _ = Components.SduiVariableItemWidthCarousel
local ImpressionDataVersionModule = require(Components.Parent.Parent.SduiPage.impressionDataVersion)

return table.freeze({
	debugName = "SduiCollections.SduiVariableItemWidthCarousel",
	dataVersion = function(Callback)
		-- upvalues: ImpressionDataVersionModule (copy)
		return ImpressionDataVersionModule(function(p1)
			-- upvalues: Callback (copy)
			return Callback(p1).sduiContext
		end)
	end
})