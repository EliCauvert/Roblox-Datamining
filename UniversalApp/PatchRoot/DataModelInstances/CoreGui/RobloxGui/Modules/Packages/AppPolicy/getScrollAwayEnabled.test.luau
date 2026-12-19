local JestGlobalsModule = require(script:FindFirstAncestor("AppPolicy").Parent.Dev.JestGlobals)
local GetScrollAwayEnabledModule = require(script.Parent.getScrollAwayEnabled)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function fakeExperiments(p1, List)
	return {
		policy = function(p2)
			-- upvalues: p1 (copy)
			return p1[p2]
		end,
		logExposure = function() end,
		policyUserId = function()
			return nil
		end,
		variant = function(p2, p3)
			-- upvalues: List (copy)
			table.insert(List, `{p2}/{p3}`)
			
			return nil
		end
	}
end

DescribeFunction("getScrollAwayEnabled", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), GetScrollAwayEnabledModule (copy), fakeExperiments (copy)
	ItFunction("follows the scroll-away policy and reads no IXP variant", function()
		-- upvalues: ExpectFunction (upval), GetScrollAwayEnabledModule (upval), fakeExperiments (upval)
		local t = {}
		ExpectFunction(GetScrollAwayEnabledModule((fakeExperiments({}, t)))).toBe(false)
		ExpectFunction(GetScrollAwayEnabledModule((fakeExperiments({ AppIaScrollAwayEnabled = true }, t)))).toBe(true)
		ExpectFunction(#t).toBe(0)
	end)
end)