-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SignalsModule = require(script:FindFirstAncestor("PeopleReactView").Parent.Signals)
local PeoplePageVirtualizedGridBuffer = game:DefineFastInt("PeoplePageVirtualizedGridBuffer", 200)

return function()
	-- upvalues: SignalsModule (copy), PeoplePageVirtualizedGridBuffer (copy)
	local Signal, Signal2 = SignalsModule.createSignal(1)
	local Signal1, Signal2_1 = SignalsModule.createSignal(0)
	
	return {
		getMinVirtualizedIndex = Signal,
		getMaxVirtualizedIndex = Signal1,
		getNumVirtualizedItems = SignalsModule.createComputed(function(p1): number
			-- upvalues: Signal1 (copy), Signal (copy)
			return Signal1(p1) - Signal(p1) + 1
		end),
		calculateVirtualizedGridLimits = function(p1: number, p2, _, p3, Scale, p4)
			-- upvalues: PeoplePageVirtualizedGridBuffer (upval), Signal2 (copy), Signal2_1 (copy)
			local NewFloored = math.floor((p1 - PeoplePageVirtualizedGridBuffer) / (p3 + p4)) * Scale + 1
			local NewFlooredDelta = NewFloored + math.ceil((p2 + 2 * PeoplePageVirtualizedGridBuffer) / (p3 + p4)) * Scale - 1
			Signal2((math.max(1, NewFloored)))
			Signal2_1(NewFlooredDelta)
		end
	}
end