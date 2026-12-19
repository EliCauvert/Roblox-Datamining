local JestGlobalsModule = require(script:FindFirstAncestor("SduiSharedContent").Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local PlayButtonInputsModule = require(script.Parent.playButtonInputs)

local function countTables(FromPropsResult, p1): number
	-- upvalues: countTables (copy)
	if typeof(FromPropsResult) ~= "table" or p1[FromPropsResult] then
		return 0
	end
	p1[FromPropsResult] = true
	local Total = 1
	
	for _, value in FromPropsResult do
		Total += countTables(value, p1)
	end
	return Total
end

ItFunction("SHOULD build no more tables per mount than lua-apps' SduiPlayButton (5)", function()
	-- upvalues: countTables (copy), PlayButtonInputsModule (copy), ExpectFunction (copy)
	local CountTablesResult = countTables(PlayButtonInputsModule.fromProps({
		universeId = 1,
		placeId = 2,
		analyticsContext = { analyticsData = {} },
		sduiContext = { appPage = "Home", dependencies = {} }
	}), {})
	ExpectFunction(CountTablesResult).toBeGreaterThan(0)
	ExpectFunction(CountTablesResult).toBeLessThanOrEqual(5)
end)