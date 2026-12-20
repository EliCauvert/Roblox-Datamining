local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local RuntimeHostModule = require(Parent.Host.RuntimeHost)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)

local function experiment(Callback, Kind)
	-- upvalues: RuntimeHostModule (copy)
	local function _()
		-- upvalues: Callback (copy)
		return if typeof(Callback) == "string" then Callback else Callback()
	end
	
	return (setmetatable({
		kind = Kind,
		logExposure = function()
			-- upvalues: RuntimeHostModule (upval), Callback (copy), Kind (copy)
			RuntimeHostModule.getRuntimeHost().experiments.logExposure(if typeof(Callback) == "string" then Callback else Callback(), Kind)
		end
	}, {
		__index = function(_, p1)
			-- upvalues: Callback (copy)
			return if p1 == "layer" then if typeof(Callback) == "string" then Callback else Callback() else nil
		end
	}))
end

return table.freeze({
	PlayButtonUX = experiment("PlayerApp.PlayButton.UX", "user"),
	VoiceUpsell = experiment(function()
		-- upvalues: HostFlagsModule (copy)
		return HostFlagsModule().FStringVoiceUpsellLayer
	end, "user")
})