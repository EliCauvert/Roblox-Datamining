local RuntimeHostModule = require(script:FindFirstAncestor("AppThemeKeys").Parent.Host.RuntimeHost)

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

local Layer = "ConsumerPlatforms.Themes"
local Kind = "browserTracker"

return table.freeze({
	DefaultTheme = {
		layer = "ConsumerPlatforms.Themes",
		kind = "browserTracker",
		logExposure = function()
			-- upvalues: RuntimeHostModule (copy), Layer (copy), Kind (copy)
			RuntimeHostModule.getRuntimeHost().experiments.logExposure(Layer, Kind)
		end
	}
})