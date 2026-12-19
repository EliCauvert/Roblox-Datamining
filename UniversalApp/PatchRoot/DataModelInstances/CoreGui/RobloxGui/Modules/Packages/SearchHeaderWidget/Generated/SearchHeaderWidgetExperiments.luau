local RuntimeHostModule = require(script:FindFirstAncestor("SearchHeaderWidget").Parent.Host.RuntimeHost)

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

local Layer = "Growth.Omnisearch.SearchLandingPage.Autocomplete"
local Kind = "flagLinked"
local AutocompleteSdui = {
	layer = "Growth.Omnisearch.SearchLandingPage.Autocomplete",
	kind = "flagLinked",
	logExposure = function()
		-- upvalues: RuntimeHostModule (copy), Layer (copy), Kind (copy)
		RuntimeHostModule.getRuntimeHost().experiments.logExposure(Layer, Kind)
	end
}
local Layer1 = "Growth.Omnisearch.SearchLandingPage"
local Kind1 = "flagLinked"
local NewSlpEndpoint = {
	layer = "Growth.Omnisearch.SearchLandingPage",
	kind = "flagLinked",
	logExposure = function()
		-- upvalues: RuntimeHostModule (copy), Layer1 (copy), Kind1 (copy)
		RuntimeHostModule.getRuntimeHost().experiments.logExposure(Layer1, Kind1)
	end
}
local Layer2 = "Growth.Omnisearch.SearchLandingPage"
local Kind2 = "user"

return table.freeze({
	AutocompleteSdui = AutocompleteSdui,
	NewSlpEndpoint = NewSlpEndpoint,
	SearchLandingPage = {
		layer = "Growth.Omnisearch.SearchLandingPage",
		kind = "user",
		logExposure = function()
			-- upvalues: RuntimeHostModule (copy), Layer2 (copy), Kind2 (copy)
			RuntimeHostModule.getRuntimeHost().experiments.logExposure(Layer2, Kind2)
		end
	}
})