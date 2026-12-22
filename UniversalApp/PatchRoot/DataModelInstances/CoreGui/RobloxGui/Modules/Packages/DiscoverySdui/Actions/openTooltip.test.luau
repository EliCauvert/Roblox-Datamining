local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local FnResult = Jest.fn()
Jest.mock(Parent.AppShell.reportShellError, function()
	-- upvalues: FnResult (copy)
	return FnResult
end)
local FnResult1 = Jest.fn()
Jest.mock(Parent.Tooltip.toggle, function()
	-- upvalues: FnResult1 (copy)
	return FnResult1
end)
local FreezeFunction = require(Parent.SduiBuilder.sduiContextRouteInfo).freeze
local CreateSduiRouteInfoModule = require(Parent.SduiPage.createSduiRouteInfo)
local SduiOpenTooltipActionModule = require(DiscoverySdui.Generated.Actions.SduiOpenTooltipAction)
local FreezeResult = FreezeFunction({ appPage = "Home" }, CreateSduiRouteInfoModule({
	appPage = "Home",
	routeName = "Home",
	configKey = "Home",
	surfaceKey = "Home",
	localAnalyticsData = {}
}, 0, 0))
AfterEachFunction(function()
	-- upvalues: FnResult (copy), FnResult1 (copy)
	FnResult.mockClear()
	FnResult1.mockReset()
end)
DescribeFunction("OpenTooltip", function()
	-- upvalues: ItFunction (copy), SduiOpenTooltipActionModule (copy), FreezeResult (copy), ExpectFunction (copy), FnResult (copy), FnResult1 (copy)
	ItFunction("SHOULD report a shell error and toggle nothing without a guiObject", function()
		-- upvalues: SduiOpenTooltipActionModule (upval), FreezeResult (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval)
		SduiOpenTooltipActionModule.handler({ actionParams = { tooltipTitle = "Title" } }, {}, FreezeResult, nil)
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD report a shell error and toggle nothing when the guiObject is not a GuiBase2d", function()
		-- upvalues: SduiOpenTooltipActionModule (upval), FreezeResult (upval), ExpectFunction (upval), FnResult (upval), FnResult1 (upval)
		SduiOpenTooltipActionModule.handler(nil, {}, FreezeResult, Instance.new("Folder"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
		ExpectFunction(FnResult1).never.toHaveBeenCalled()
	end)
	ItFunction("SHOULD toggle the Tooltip around the guiObject, title and text defaulting to empty", function()
		-- upvalues: FnResult1 (upval), SduiOpenTooltipActionModule (upval), FreezeResult (upval), ExpectFunction (upval), FnResult (upval)
		FnResult1.mockReturnValue(true)
		local Frame = Instance.new("Frame")
		SduiOpenTooltipActionModule.handler(nil, {}, FreezeResult, Frame)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		ExpectFunction(FnResult1).toHaveBeenCalledWith(Frame, { title = "", text = "" })
	end)
	ItFunction("SHOULD report a shell error when no Tooltip owns the guiObject", function()
		-- upvalues: FnResult1 (upval), SduiOpenTooltipActionModule (upval), FreezeResult (upval), ExpectFunction (upval), FnResult (upval)
		FnResult1.mockReturnValue(false)
		SduiOpenTooltipActionModule.handler(nil, {}, FreezeResult, Instance.new("Frame"))
		ExpectFunction(FnResult).toHaveBeenCalledTimes(1)
	end)
end)