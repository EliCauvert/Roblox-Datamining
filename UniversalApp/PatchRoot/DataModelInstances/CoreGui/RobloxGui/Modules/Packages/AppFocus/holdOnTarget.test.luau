local JestGlobalsModule = require(script:FindFirstAncestor("AppFocus").Parent.Dev.JestGlobals)
local HoldOnTargetModule = require(script.Parent.holdOnTarget)
local ExpectFunction = JestGlobalsModule.expect
local Jest = JestGlobalsModule.jest
JestGlobalsModule.it("SHOULD register the same event map for every arm of an action", function()
	-- upvalues: HoldOnTargetModule (copy), Jest (copy), ExpectFunction (copy)
	local List = {}
	local config = {
		registerEventMap = function(_, _, p1)
			-- upvalues: List (copy)
			table.insert(List, p1)
		end,
		deregisterEventMap = function() end,
		registerEventHandler = function() end,
		deregisterEventHandler = function() end
	}
	local config1 = {
		now = function(): number
			return 0
		end,
		delay = function()
			return function() end
		end
	}
	local config2 = {
		action = "HoldToPlay",
		target = Instance.new("Frame"),
		enabled = function(): boolean
			return true
		end,
		onHoldChanged = function() end,
		onIntent = function() end,
		onComplete = function() end
	}
	HoldOnTargetModule(config, config1, config2, Jest.fn())()
	HoldOnTargetModule(config, config1, config2, Jest.fn())()
	ExpectFunction(#List).toBe(2)
	ExpectFunction(List[1]).toBe(List[2])
end)