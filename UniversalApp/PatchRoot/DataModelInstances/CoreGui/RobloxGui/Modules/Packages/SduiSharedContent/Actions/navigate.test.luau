local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local HoldUntilTestEndModule = require(Parent.Dev.HostDev.holdUntilTestEnd)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local NavigationStructureOfModule = require(Parent.AppShell.navigationStructureOf)
local AfterEach = JestGlobalsModule.afterEach
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local SduiNavigateActionModule = require(SduiSharedContent.Generated.Actions.SduiNavigateAction)
local Callback = FakeRuntimeHostsModule(AfterEach)
local Callback1 = HoldUntilTestEndModule(AfterEach)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy), NavigationStructureOfModule (copy), Callback1 (copy)
	v1 = Callback()
	FnResult = Jest.fn()
	NavigationStructureOfModule.register(v1, Callback1({
		canOpen = function(p1): boolean
			return p1 == "DebugSettings" or (p1 == "SearchLandingPage" or p1 == "AddFriendsWebView")
		end
	}))
end)

local function run(AppPage, ActionParams)
	-- upvalues: FnResult (ref), SduiNavigateActionModule (copy)
	SduiNavigateActionModule.handler({ actionType = "Navigate", actionParams = ActionParams }, {}, {
		appPage = AppPage,
		dependencies = { logger = { reportError = FnResult } }
	})
end

DescribeFunction("Navigate", function()
	-- upvalues: ItFunction (copy), run (copy), ExpectFunction (copy), FnResult (ref), v1 (ref)
	ItFunction("SHOULD report InvalidActionParams and open nothing without a destination the app can open", function()
		-- upvalues: run (upval), ExpectFunction (upval), FnResult (upval), v1 (upval)
		run("FlyoutSidePanel", nil)
		run("FlyoutSidePanel", {})
		run("FlyoutSidePanel", { destination = "NotARealPage" })
		run("FlyoutSidePanel", { destination = "DebugSettings" })
		ExpectFunction(FnResult.mock.calls).toEqual({
			{
				"InvalidActionParams",
				{ name = "Navigate", message = "Missing actionParams" },
				"FlyoutSidePanel"
			},
			{
				"InvalidActionParams",
				{
					name = "Navigate",
					message = "Missing actionParam: destination",
					propName = "destination"
				},
				"FlyoutSidePanel"
			},
			{
				"InvalidActionParams",
				{
					name = "Navigate",
					message = "Unknown destination: NotARealPage",
					propName = "destination"
				},
				"FlyoutSidePanel"
			},
			{
				"InvalidActionParams",
				{
					name = "Navigate",
					message = "Unknown destination: DebugSettings",
					propName = "destination"
				},
				"FlyoutSidePanel"
			}
		})
		ExpectFunction(v1.recorded.navigations).toEqual({})
	end)
	ItFunction("SHOULD open the AppPage the destination names, as lua-apps' AppPage[destination] does", function()
		-- upvalues: run (upval), ExpectFunction (upval), v1 (upval), FnResult (upval)
		run("FlyoutSidePanel", { destination = "SearchLandingPage" })
		run("FlyoutSidePanel", { destination = "AddFriends" })
		ExpectFunction(v1.recorded.navigations).toEqual({
			{ method = "navigate", route = "SearchLandingPage" },
			{ method = "navigate", route = "AddFriendsWebView" }
		})
		ExpectFunction(FnResult).never.toHaveBeenCalled()
	end)
end)