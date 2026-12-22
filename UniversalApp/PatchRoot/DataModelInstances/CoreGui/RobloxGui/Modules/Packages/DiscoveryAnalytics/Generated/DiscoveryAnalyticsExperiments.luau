local RuntimeHostModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.Host.RuntimeHost)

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

local Layer = "Ads.GamePreviewVideo"
local Kind = "user"

return table.freeze({
	SponsoredGamePreviewVideo = {
		layer = "Ads.GamePreviewVideo",
		kind = "user",
		logExposure = function()
			-- upvalues: RuntimeHostModule (copy), Layer (copy), Kind (copy)
			RuntimeHostModule.getRuntimeHost().experiments.logExposure(Layer, Kind)
		end
	}
})