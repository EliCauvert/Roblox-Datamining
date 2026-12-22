local Parent = script:FindFirstAncestor("AppChrome").Parent
local TestMetricsModule = require(Parent.Dev.AppChromeDev.testMetrics)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ComputeChromeInsetsModule = require(script.Parent.computeChromeInsets)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local TestMetricsModuleResult = TestMetricsModule(nil)

local function inputOf(p1)
	-- upvalues: TestMetricsModuleResult (copy)
	return {
		isHeaderBarVisible = true,
		statusBarHeight = 0,
		viewportWidth = 1440,
		scope = false,
		headerBelowRowHeight = 0,
		subtabHeight = 0,
		screenTopHeight = 0,
		screenBottomHeight = 0,
		deviceBottomInset = 0,
		hasNavBar = true,
		isNavBarVisible = true,
		placement = "rail",
		isRailExpanded = false,
		isFloatingBar = false,
		metrics = TestMetricsModuleResult,
		isContained = p1.isContained == true,
		hasLeading = p1.hasLeading == true,
		hasTrailing = p1.hasTrailing == true
	}
end

DescribeFunction("contained layout insets", function()
	-- upvalues: TestMetricsModuleResult (copy), ItFunction (copy), ComputeChromeInsetsModule (copy), inputOf (copy), ExpectFunction (copy)
	local PanelMarginResult = TestMetricsModuleResult.panelMargin(false)
	local NavButtonHeightResult = TestMetricsModuleResult.navButtonHeight(false)
	ItFunction("leaves the panel margin on both sides of the capsule", function()
		-- upvalues: ComputeChromeInsetsModule (upval), inputOf (upval), ExpectFunction (upval), PanelMarginResult (copy), TestMetricsModuleResult (upval)
		local ChromeInsetsModule = ComputeChromeInsetsModule((inputOf({ isContained = true })))
		ExpectFunction(ChromeInsetsModule.left).toBe(2 * PanelMarginResult + TestMetricsModuleResult.containedNavWidth(false))
		ExpectFunction(ChromeInsetsModule.panel).toBe(PanelMarginResult)
	end)
	ItFunction("starts the capsule below the floating buttons that show", function()
		-- upvalues: ComputeChromeInsetsModule (upval), inputOf (upval), ExpectFunction (upval), PanelMarginResult (copy), NavButtonHeightResult (copy)
		local ChromeInsetsModule = ComputeChromeInsetsModule((inputOf({
			isContained = true,
			hasLeading = true,
			hasTrailing = true
		})))
		local ChromeInsetsModule1 = ComputeChromeInsetsModule((inputOf({ isContained = true, hasLeading = true })))
		local ChromeInsetsModule2 = ComputeChromeInsetsModule((inputOf({ isContained = true })))
		ExpectFunction(ChromeInsetsModule.navTop).toBe(PanelMarginResult + 2 * (NavButtonHeightResult + PanelMarginResult))
		ExpectFunction(ChromeInsetsModule1.navTop).toBe(PanelMarginResult + NavButtonHeightResult + PanelMarginResult)
		ExpectFunction(ChromeInsetsModule2.navTop).toBe(PanelMarginResult)
	end)
	ItFunction("changes nothing while off", function()
		-- upvalues: ComputeChromeInsetsModule (upval), inputOf (upval), ExpectFunction (upval), TestMetricsModuleResult (upval)
		local ChromeInsetsModule = ComputeChromeInsetsModule((inputOf({ hasLeading = true, hasTrailing = true })))
		ExpectFunction(ChromeInsetsModule.left).toBe(TestMetricsModuleResult.navigationRailWidth(false, false))
		ExpectFunction(ChromeInsetsModule.panel).toBe(0)
		ExpectFunction(ChromeInsetsModule.navTop).toBe(0)
	end)
	ItFunction("reserves the whole screenBottom height under a device bottom inset: the slot sits inside the panel", function()
		-- upvalues: inputOf (upval), ExpectFunction (upval), ComputeChromeInsetsModule (upval)
		local InputOfResult = inputOf({ isContained = true })
		InputOfResult.screenBottomHeight = 48
		InputOfResult.deviceBottomInset = 20
		local InputOfResult1 = inputOf({})
		InputOfResult1.screenBottomHeight = 48
		InputOfResult1.deviceBottomInset = 20
		ExpectFunction(ComputeChromeInsetsModule(InputOfResult).screenBottom).toBe(48)
		ExpectFunction(ComputeChromeInsetsModule(InputOfResult1).screenBottom).toBe(28)
	end)
	ItFunction("adds no panel or capsule offset when the nav is hidden", function()
		-- upvalues: inputOf (upval), ComputeChromeInsetsModule (upval), ExpectFunction (upval)
		local InputOfResult = inputOf({ isContained = true, hasLeading = true })
		InputOfResult.isNavBarVisible = false
		local ChromeInsetsModule = ComputeChromeInsetsModule(InputOfResult)
		ExpectFunction(ChromeInsetsModule.left).toBe(0)
		ExpectFunction(ChromeInsetsModule.panel).toBe(0)
		ExpectFunction(ChromeInsetsModule.navTop).toBe(0)
	end)
end)