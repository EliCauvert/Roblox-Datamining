local Parent = script:FindFirstAncestor("MockSduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
require(Parent.Dev.HostDev.fakeRuntimeHosts)(JestGlobalsModule.afterEach)({
	flags = require(Parent.Dev.HostDev.allOnHostFlags)(require(Parent.Dev.HostDev.defaultHostFlags)())
})
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiClientPageScopeModule = require(Parent.SduiBuilder.getSduiClientPageScope)
require(Parent.AppSdui.Generated.SduiTypeRegistrations)()
local config = {
	appPage = "SetPageScopeFieldSurface",
	configKey = "SetPageScopeFieldPage",
	dataUpdatedTimestamp = 0,
	dependencies = { logger = { reportError = Jest.fn() } }
}
local HandlerFunction = GetSduiActionHandlerRegistryModule().get("SetPageScopeField").handler

local function _(ActionParams)
	-- upvalues: HandlerFunction (copy), config (copy)
	HandlerFunction({
		actionType = "SetPageScopeField",
		actionParams = ActionParams
	}, {}, config)
end

DescribeFunction("SetPageScopeField", function()
	-- upvalues: ItFunction (copy), GetSduiClientPageScopeModule (copy), HandlerFunction (copy), config (copy), ExpectFunction (copy)
	ItFunction("SHOULD write, seed only when unset, and clear the page scope field", function()
		-- upvalues: GetSduiClientPageScopeModule (upval), HandlerFunction (upval), config (upval), ExpectFunction (upval)
		local SetPageScopeFieldPage = GetSduiClientPageScopeModule("SetPageScopeFieldPage")
		HandlerFunction({
			actionType = "SetPageScopeField",
			actionParams = { fieldName = "selected", value = "tab-1" }
		}, {}, config)
		ExpectFunction(SetPageScopeFieldPage.get("selected")).toBe("tab-1")
		HandlerFunction({
			actionType = "SetPageScopeField",
			actionParams = {
				fieldName = "selected",
				value = "tab-2",
				setIfUnset = true
			}
		}, {}, config)
		ExpectFunction(SetPageScopeFieldPage.get("selected")).toBe("tab-1")
		HandlerFunction({
			actionType = "SetPageScopeField",
			actionParams = { fieldName = "selected" }
		}, {}, config)
		ExpectFunction(SetPageScopeFieldPage.get("selected")).toBeNil()
		HandlerFunction({
			actionType = "SetPageScopeField",
			actionParams = {
				fieldName = "selected",
				value = "tab-3",
				setIfUnset = true
			}
		}, {}, config)
		ExpectFunction(SetPageScopeFieldPage.get("selected")).toBe("tab-3")
	end)
end)