local Parent = script:FindFirstAncestor("Sessionization").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local AnalyticsRouteNamesOfModule = require(script.Parent.analyticsRouteNamesOf)

local function _(Key, Name, Detail)
	return {
		key = Key,
		route = Key,
		identity = { name = Name },
		detail = Detail
	}
end

DescribeFunction("analyticsRouteNamesOf", function()
	-- upvalues: ItFunction (copy), SignalsModule (copy), AnalyticsRouteNamesOfModule (copy), ExpectFunction (copy)
	ItFunction("lists the identity names root first, and keeps the list while the names stay", function()
		-- upvalues: SignalsModule (upval), AnalyticsRouteNamesOfModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({
			{
				key = "Home",
				route = "Home",
				detail = nil,
				identity = { name = "Home" }
			},
			{
				key = "HomeSortDetail",
				route = "HomeSortDetail",
				detail = "a",
				identity = { name = "GamesList" }
			}
		})
		local AnalyticsRouteNamesOfModuleResult = AnalyticsRouteNamesOfModule(Signal)
		ExpectFunction(AnalyticsRouteNamesOfModuleResult(false)).toEqual({ "Home", "GamesList" })
		local AnalyticsRouteNamesOfModuleResultResult = AnalyticsRouteNamesOfModuleResult(false)
		Signal2({
			{
				key = "Home",
				route = "Home",
				detail = nil,
				identity = { name = "Home" }
			},
			{
				key = "HomeSortDetail",
				route = "HomeSortDetail",
				detail = "b",
				identity = { name = "GamesList" }
			}
		})
		ExpectFunction(AnalyticsRouteNamesOfModuleResult(false)).toBe(AnalyticsRouteNamesOfModuleResultResult)
		Signal2({
			{
				key = "Home",
				route = "Home",
				detail = nil,
				identity = { name = "Home" }
			}
		})
		ExpectFunction(AnalyticsRouteNamesOfModuleResult(false)).toEqual({ "Home" })
	end)
	ItFunction("builds at most one list per read after a change, and none while nothing reads", function()
		-- upvalues: SignalsModule (upval), AnalyticsRouteNamesOfModule (upval), ExpectFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal({
			{
				key = "Home",
				route = "Home",
				detail = nil,
				identity = { name = "Home" }
			}
		})
		local Count = 0
		local AnalyticsRouteNamesOfModuleResult: (any) -> () = AnalyticsRouteNamesOfModule(function(p1)
			-- upvalues: Count (ref), Signal (copy)
			Count += 1
			
			return Signal(p1)
		end)
		
		for i = 1, 5 do
			local Text = "Detail" .. i
			Signal2({
				{
					key = "Home",
					route = "Home",
					detail = nil,
					identity = { name = "Home" }
				},
				{
					detail = nil,
					key = Text,
					route = Text,
					identity = { name = "Detail" .. i }
				}
			})
		end
		local Count1: number = Count
		AnalyticsRouteNamesOfModuleResult(false)
		local Count2: number = Count
		AnalyticsRouteNamesOfModuleResult(false)
		ExpectFunction(Count1).toBeLessThanOrEqual(1)
		ExpectFunction(Count - Count1).toBeLessThanOrEqual(1)
		ExpectFunction(Count).toBe(Count2)
	end)
end)