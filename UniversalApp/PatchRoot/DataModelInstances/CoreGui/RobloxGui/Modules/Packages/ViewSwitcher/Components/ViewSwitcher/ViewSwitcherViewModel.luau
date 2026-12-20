local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent.Signals)
local FillBehaviorModule = require(Components.Parent.fillBehavior)

return function(p1)
	-- upvalues: SignalsModule (copy), GetRuntimeHostFunction (copy), FillBehaviorModule (copy)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy)
		return p1.inputs(p2).subtabs
	end)
	
	return {
		tabs = SignalsModule.createComputed(function(p2)
			-- upvalues: Computed (copy)
			local List = {}
			
			for _, value in Computed(p2) do
				table.insert(List, { id = value.id, text = value.text })
			end
			return List
		end),
		activeId = function(p3)
			-- upvalues: p1 (copy)
			return p1.inputs(p3).activeId
		end,
		fillBehavior = SignalsModule.createComputed(function(p3)
			-- upvalues: GetRuntimeHostFunction (upval), FillBehaviorModule (upval), p1 (copy)
			local PlatformScale = GetRuntimeHostFunction().getDisplayStore().getPlatformScale(p3)
			
			return FillBehaviorModule.resolveFillBehavior(p1.inputs(p3).width(p3) / (if PlatformScale == 0 then 1 else PlatformScale))
		end),
		onActivated = function(p3)
			-- upvalues: p1 (copy)
			p1.peekInputs().onActivated(p3)
		end
	}
end