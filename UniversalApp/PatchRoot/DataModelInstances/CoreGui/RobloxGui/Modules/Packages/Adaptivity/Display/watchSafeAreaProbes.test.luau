local JestGlobalsModule = require(script:FindFirstAncestor("Adaptivity").Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local WatchSafeAreaProbesModule = require(script.Parent.watchSafeAreaProbes)
local CoreGui = game:GetService("CoreGui")

local function probeModes()
	-- upvalues: CoreGui (copy)
	local t = {}
	
	for _, ScreenGui in CoreGui:GetChildren() do
		if ScreenGui.ClassName == "ScreenGui" and string.sub(ScreenGui.Name, 1, 1) == "_" and string.find(ScreenGui.Name, "TestGui") then
			t[ScreenGui.ScreenInsets] = true
		end
	end
	return t
end

DescribeFunction("watchSafeAreaProbes", function()
	-- upvalues: ItFunction (copy), probeModes (copy), WatchSafeAreaProbesModule (copy), ExpectFunction (copy)
	ItFunction("probes every area createSafeAreaInsets reads and removes its probes on cleanup", function()
		-- upvalues: probeModes (upval), WatchSafeAreaProbesModule (upval), ExpectFunction (upval)
		local ProbeModesResult = probeModes()
		local WatchSafeAreaProbesModuleResult: () -> () = WatchSafeAreaProbesModule(function() end)
		local ProbeModesResult1 = probeModes()
		ExpectFunction(ProbeModesResult1[Enum.ScreenInsets.None]).toBe(true)
		ExpectFunction(ProbeModesResult1[Enum.ScreenInsets.DeviceSafeInsets]).toBe(true)
		ExpectFunction(ProbeModesResult1[Enum.ScreenInsets.CoreUISafeInsets]).toBe(true)
		WatchSafeAreaProbesModuleResult()
		ExpectFunction((probeModes())).toEqual(ProbeModesResult)
	end)
end)