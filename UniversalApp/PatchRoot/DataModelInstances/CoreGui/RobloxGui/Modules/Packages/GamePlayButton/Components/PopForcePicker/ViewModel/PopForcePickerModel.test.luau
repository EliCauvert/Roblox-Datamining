local JestGlobalsModule = require(script:FindFirstAncestor("GamePlayButton").Parent.Dev.JestGlobals)
local PopForcePickerModelModule = require(script.Parent.PopForcePickerModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it

local function _(List)
	local List1 = {}
	
	for _, value in List do
		table.insert(List1, value.popCode)
	end
	return List1
end

DescribeFunction("PopForcePickerModel", function()
	-- upvalues: ItFunction (copy), PopForcePickerModelModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD sort by lowest ping then code and keep unreachable PoPs last", function()
		-- upvalues: PopForcePickerModelModule (upval), ExpectFunction (upval)
		local Roster = PopForcePickerModelModule.buildRoster({
			{ popCode = "b", rttMs = 30 },
			{ popCode = "a", rttMs = 30 },
			{ popCode = "b", rttMs = 20 },
			{ popCode = "z", rttMs = -1 },
			{ popCode = "c", rttMs = 1e999 }
		}, "")
		local List = {}
		
		for _, value in Roster do
			table.insert(List, value.popCode)
		end
		ExpectFunction(List).toEqual({ "b", "a", "c", "z" })
		ExpectFunction(PopForcePickerModelModule.formatPing(Roster[3].rttMs)).toBe("Ping unavailable")
		ExpectFunction(PopForcePickerModelModule.formatPing(20.4)).toBe("20 ms")
	end)
	ItFunction("SHOULD append a pinned PoP missing from the snapshot and show the closest five plus the pinned one", function()
		-- upvalues: PopForcePickerModelModule (upval), ExpectFunction (upval)
		local List = {}
		
		for i = 1, 7 do
			table.insert(List, { popCode = `p{i}`, rttMs = i })
		end
		local Gone = PopForcePickerModelModule.buildRoster(List, "gone")
		ExpectFunction(#Gone).toBe(8)
		ExpectFunction(Gone[8].popCode).toBe("gone")
		local List1 = {}
		
		for _, value in PopForcePickerModelModule.getVisibleRoster(Gone, "gone", false) do
			table.insert(List1, value.popCode)
		end
		ExpectFunction(List1).toEqual({
			"p1", "p2", "p3", "p4", "p5", "gone"
		})
		ExpectFunction(#PopForcePickerModelModule.getVisibleRoster(Gone, "gone", true)).toBe(8)
	end)
end)