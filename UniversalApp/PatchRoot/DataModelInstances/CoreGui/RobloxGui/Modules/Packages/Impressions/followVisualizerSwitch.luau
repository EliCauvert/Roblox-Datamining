local Parent = script:FindFirstAncestor("Impressions").Parent
local HostScopedModule = require(Parent.Host.hostScoped)
local SignalsModule = require(Parent.Signals)
local GetVisualizerSwitchModule = require(script.Parent.getVisualizerSwitch)
local ImpressionsVisualizerFollowers = HostScopedModule("Impressions.VisualizerFollowers", function(_)
	-- upvalues: SignalsModule (copy), GetVisualizerSwitchModule (copy)
	local Set = {}
	local Flag = true
	
	return {
		set = Set,
		dispose = SignalsModule.createEffect(function(p1)
			-- upvalues: GetVisualizerSwitchModule (upval), Flag (ref), Set (copy)
			GetVisualizerSwitchModule.get().getIsEnabled(p1)
			
			if Flag then
				Flag = false
				
				return
			end
			for i in table.clone(Set) do
				i()
			end
		end)
	}
end)

return function(Key)
	-- upvalues: ImpressionsVisualizerFollowers (copy)
	local Set = ImpressionsVisualizerFollowers.get().set
	Set[Key] = true
	
	return function()
		-- upvalues: Set (copy), Key (copy)
		Set[Key] = nil
	end
end