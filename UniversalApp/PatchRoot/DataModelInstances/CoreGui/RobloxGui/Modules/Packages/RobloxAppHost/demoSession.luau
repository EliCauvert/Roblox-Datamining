local SignalsModule = require(script:FindFirstAncestor("RobloxAppHost").Parent.Signals)
local Signal, Signal2 = SignalsModule.createSignal({})
local Signal1, Signal2_1 = SignalsModule.createSignal({})
local Signal3, Signal2_2 = SignalsModule.createSignal(true)
local Signal4, Signal2_3 = SignalsModule.createSignal(0)

return {
	groups = Signal,
	setGroups = function(p1)
		-- upvalues: Signal2 (copy)
		Signal2(p1)
	end,
	templateWide = Signal1,
	setTemplateWide = function(p1)
		-- upvalues: Signal2_1 (copy)
		Signal2_1(p1)
	end,
	fixtures = Signal3,
	setFixtures = function(p1)
		-- upvalues: Signal2_2 (copy)
		Signal2_2(p1)
	end,
	reloads = Signal4,
	reload = function()
		-- upvalues: Signal2_3 (copy)
		Signal2_3(function(p1: number): number
			return p1 + 1
		end)
	end
}