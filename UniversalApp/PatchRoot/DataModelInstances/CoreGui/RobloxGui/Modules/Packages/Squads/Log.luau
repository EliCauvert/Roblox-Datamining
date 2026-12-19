local Parent = script:FindFirstAncestor("Squads").Parent
local EncodeJsonModule = require(Parent.HttpClient.encodeJson)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local Squads = require(Parent.Host.createLogger)("Squads")

local function _()
	-- upvalues: HostFlagsModule (copy)
	return HostFlagsModule().FFlagDebugSquadLogsEnabled
end

return table.freeze({
	warning = function(p1)
		-- upvalues: Squads (copy)
		Squads.warning(p1)
	end,
	debug = function(p1)
		-- upvalues: HostFlagsModule (copy)
		if HostFlagsModule().FFlagDebugSquadLogsEnabled then
			print(`[Squads] {p1}`)
		end
	end,
	serialize = function(p1)
		-- upvalues: HostFlagsModule (copy), EncodeJsonModule (copy)
		return if HostFlagsModule().FFlagDebugSquadLogsEnabled then EncodeJsonModule(p1) else tostring(p1)
	end,
	httpError = function(p1)
		-- upvalues: HostFlagsModule (copy), EncodeJsonModule (copy)
		return if HostFlagsModule().FFlagDebugSquadLogsEnabled then EncodeJsonModule(p1) else tostring(if type(p1) == "table" then p1.responseCode else p1)
	end
})