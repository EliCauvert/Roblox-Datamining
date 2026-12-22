local Parent = script:FindFirstAncestor("Squads").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)

return function(p1)
	-- upvalues: SignalsModule (copy), HostFlagsModule (copy)
	return SignalsModule.createComputed(function(p2): boolean
		-- upvalues: HostFlagsModule (upval), p1 (copy)
		return HostFlagsModule().isSquadEnabled and (p1.identity.userId(p2) ~= nil and p1.experiments.policy("CanAccessParty", p2) ~= false)
	end)
end