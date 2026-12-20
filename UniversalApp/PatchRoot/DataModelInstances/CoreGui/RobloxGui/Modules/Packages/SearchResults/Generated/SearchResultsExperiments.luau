local RuntimeHostModule = require(script:FindFirstAncestor("SearchResults").Parent.Host.RuntimeHost)

local function _(Layer, Kind)
	-- upvalues: RuntimeHostModule (copy)
	return {
		layer = Layer,
		kind = Kind,
		logExposure = function()
			-- upvalues: RuntimeHostModule (upval), Layer (copy), Kind (copy)
			RuntimeHostModule.getRuntimeHost().experiments.logExposure(Layer, Kind)
		end
	}
end

local Layer = "PlayerApp.OmniSearchResultsPage.UX.Exposure"
local Kind = "user"

return table.freeze({
	SearchResultsPageUX = {
		layer = "PlayerApp.OmniSearchResultsPage.UX.Exposure",
		kind = "user",
		logExposure = function()
			-- upvalues: RuntimeHostModule (copy), Layer (copy), Kind (copy)
			RuntimeHostModule.getRuntimeHost().experiments.logExposure(Layer, Kind)
		end
	}
})