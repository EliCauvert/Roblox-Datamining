local SocialSdui = script:FindFirstAncestor("SocialSdui")
local Parent = SocialSdui.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BeforeEachFunction: (any) -> () = JestGlobalsModule.beforeEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)
local v1 = nil
local FnResult = nil
BeforeEachFunction(function()
	-- upvalues: v1 (ref), Callback (copy), FnResult (ref), Jest (copy)
	v1 = Callback({})
	FnResult = Jest.fn()
end)

local function run(OpenProfile, ActionType, ActionParams)
	-- upvalues: FnResult (ref), Jest (copy)
	OpenProfile.handler({ actionType = ActionType, actionParams = ActionParams }, {}, {
		appPage = "Home",
		dependencies = {
			logger = { reportError = FnResult, reportCounter = Jest.fn() }
		}
	})
end

local function dialogCalls()
	-- upvalues: v1 (ref)
	local List = {}
	
	for _, call in v1.calls do
		if call.method == "showDialog" then
			table.insert(List, call)
		end
	end
	return List
end

local function expectSurface(Surface)
	-- upvalues: dialogCalls (copy), ExpectFunction (copy)
	local DialogCallsResult = dialogCalls()
	ExpectFunction(#DialogCallsResult).toBe(1)
	ExpectFunction(DialogCallsResult[1].arguments[1].route).toBe("PortPlaceholder")
	ExpectFunction(DialogCallsResult[1].arguments[1].routeParameters).toEqual({ surface = Surface })
end

local config = {
	OpenAddConnectionsPage = require(SocialSdui.Generated.Actions.SduiOpenAddConnectionsPageAction),
	OpenProfile = require(SocialSdui.Generated.Actions.SduiOpenProfileAction),
	OpenProfileFramesEditor = require(SocialSdui.Generated.Actions.SduiOpenProfileFramesEditorAction)
}
DescribeFunction("social actions", function()
	-- upvalues: ItFunction (copy), run (copy), config (copy), ExpectFunction (copy), FnResult (ref), expectSurface (copy), dialogCalls (copy)
	ItFunction("SHOULD open the add connections page placeholder", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(config.OpenAddConnectionsPage, "OpenAddConnectionsPage", nil)
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("CoHubAddConnections")
	end)
	ItFunction("SHOULD open the Profile placeholder for a profile", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(config.OpenProfile, "OpenProfile", { profileId = "1", profileType = "User" })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("ProfilePlatform")
	end)
	ItFunction("SHOULD report a missing actionParams on OpenProfile and open nothing", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(config.OpenProfile, "OpenProfile", nil)
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", { name = "OpenProfile", message = "Missing actionParams" }, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD report a missing profileType on OpenProfile and open nothing", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), dialogCalls (upval)
		run(config.OpenProfile, "OpenProfile", { profileId = "1" })
		ExpectFunction(FnResult).toHaveBeenCalledWith("InvalidActionParams", {
			name = "OpenProfile",
			message = "Missing actionParam: profileType",
			propName = "profileType"
		}, "Home")
		ExpectFunction(#dialogCalls()).toBe(0)
	end)
	ItFunction("SHOULD open the profile frames editor placeholder with or without a promptId", function()
		-- upvalues: run (upval), config (upval), ExpectFunction (upval), FnResult (upval), expectSurface (upval)
		run(config.OpenProfileFramesEditor, "OpenProfileFramesEditor", { promptId = "p1" })
		ExpectFunction(FnResult).never.toHaveBeenCalled()
		expectSurface("EditProfileImageProfilePlatform")
	end)
end)