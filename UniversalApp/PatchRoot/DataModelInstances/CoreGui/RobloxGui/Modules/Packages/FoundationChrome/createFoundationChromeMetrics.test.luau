local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local TokenScaleAtPreferenceModule = require(Parent.Dev.AdaptivityDev.tokenScaleAtPreference)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local CreateFoundationChromeMetricsModule = require(script.Parent.createFoundationChromeMetrics)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
ItFunction("tracks the token scale and the text size offset in a computed", function()
	-- upvalues: Callback (copy), CreateFoundationChromeMetricsModule (copy), SignalsModule (copy), TokenScaleAtPreferenceModule (copy), ExpectFunction (copy)
	local _, CallbackResult2 = Callback()
	CallbackResult2.setTokenScale(1)
	CallbackResult2.setTextSizeOffset(0)
	local FoundationChromeMetricsModule = CreateFoundationChromeMetricsModule(CallbackResult2)
	local Computed = SignalsModule.createComputed(function(p1)
		-- upvalues: FoundationChromeMetricsModule (copy)
		return {
			header = FoundationChromeMetricsModule.headerBarHeight(1280, p1),
			navigationBar = FoundationChromeMetricsModule.navigationBarHeight(false, p1),
			hasRail = FoundationChromeMetricsModule.navigationRailWidth(false, p1)
		}
	end)
	local ComputedResult = Computed(false)
	CallbackResult2.setTokenScale(1.5)
	local ComputedResult1 = Computed(false)
	local IsKenScaleAtPreferenceModuleAbove = TokenScaleAtPreferenceModule(1.5) > 1
	ExpectFunction(ComputedResult.header < ComputedResult1.header).toBe(IsKenScaleAtPreferenceModuleAbove)
	ExpectFunction(ComputedResult.hasRail < ComputedResult1.hasRail).toBe(IsKenScaleAtPreferenceModuleAbove)
	CallbackResult2.setTokenScale(1)
	CallbackResult2.setTextSizeOffset(6)
	ExpectFunction(Computed(false).navigationBar).toBeGreaterThan(ComputedResult.navigationBar)
end)
ItFunction("keeps the header slot geometry's required row, center room and trailing room in agreement", function()
	-- upvalues: Callback (copy), CreateFoundationChromeMetricsModule (copy), ExpectFunction (copy)
	local _, CallbackResult2 = Callback()
	CallbackResult2.setTokenScale(1)
	local SlotGeometryResult = CreateFoundationChromeMetricsModule(CallbackResult2).headerRow.slotGeometry(false)
	
	for _, value in { 0, 40, 152 } do
		for _, value1 in { 0, 78, 400 } do
			for _, value2 in { 0, 84, 328 } do
				local RequiredResult = SlotGeometryResult.required(value, value1, value2)
				
				if value1 > 0 then
					ExpectFunction({
						value,
						value1,
						value2,
						value1 <= SlotGeometryResult.room(RequiredResult, value, value2)
					}).toEqual({ value, value1, value2, true })
				end
				ExpectFunction({
					value,
					value1,
					value2,
					value2 <= SlotGeometryResult.trailingRoom(RequiredResult, value, value1)
				}).toEqual({ value, value1, value2, true })
			end
		end
	end
end)