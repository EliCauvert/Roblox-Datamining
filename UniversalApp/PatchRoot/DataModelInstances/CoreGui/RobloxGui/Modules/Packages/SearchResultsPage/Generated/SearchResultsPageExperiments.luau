local RuntimeHostModule = require(script:FindFirstAncestor("SearchResultsPage").Parent.Host.RuntimeHost)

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

local _ = function(Callback, p1)
	-- upvalues: RuntimeHostModule (copy)
	return RuntimeHostModule.getRuntimeHost().experiments.variant(if typeof(Callback) == "string" then Callback else Callback(), p1)
end

local _ = function(Callback, p1)
	-- upvalues: RuntimeHostModule (copy)
	local VariantResult = RuntimeHostModule.getRuntimeHost().experiments.variant(if typeof(Callback) == "string" then Callback else Callback(), p1)
	
	return if typeof(VariantResult) == "boolean" then VariantResult else nil
end

return table.freeze({
	SearchResultsPageUX = (function()
		-- upvalues: RuntimeHostModule (copy)
		local v1 = "PlayerApp.OmniSearchResultsPage.UX.Exposure"
		local v2 = "user"
		local config = {
			layer = "PlayerApp.OmniSearchResultsPage.UX.Exposure",
			kind = "user",
			logExposure = function()
				-- upvalues: RuntimeHostModule (upval), v1 (copy), v2 (copy)
				RuntimeHostModule.getRuntimeHost().experiments.logExposure(v1, v2)
			end
		}
		
		return (setmetatable({
			kind = config.kind,
			logExposure = config.logExposure,
			isTopPageEnabled = function()
				-- upvalues: RuntimeHostModule (upval)
				local PlayerAppOmniSearchResultsPageUXExposure = RuntimeHostModule.getRuntimeHost().experiments.variant("PlayerApp.OmniSearchResultsPage.UX.Exposure", "isTopPageEnabled")
				
				return if typeof(PlayerAppOmniSearchResultsPageUXExposure) == "boolean" then PlayerAppOmniSearchResultsPageUXExposure else nil
			end
		}, {
			__index = function(_, p1)
				-- upvalues: config (copy)
				return if p1 == "layer" then config.layer else nil
			end
		}))
	end)()
})