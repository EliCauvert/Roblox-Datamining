local Parent = script:FindFirstAncestor("AppFrameworkDemo").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local DevPagesStringsModule = require(Parent.DevPages.DevPagesStrings)
local GetLocalizationStoreFunction = require(Parent.Localization.createLocalizationStore).getLocalizationStore
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local ConfiguredCreateDemoAppModule = require(Parent.AppFrameworkDemo.configuredCreateDemoApp)
local config = {
	registry = require(Parent.DevPages.DevPagesRoot),
	pageStrings = require(Parent.DevPages.DevPagesStrings)
}
DescribeFunction("createDemoApp", function()
	-- upvalues: ItFunction (copy), ConfiguredCreateDemoAppModule (copy), config (copy), GetRuntimeHostFunction (copy), ExpectFunction (copy), DevPagesStringsModule (copy), GetLocalizationStoreFunction (copy)
	ItFunction("makes its host the runtime host, registers the page strings and builds the app over it", function()
		-- upvalues: ConfiguredCreateDemoAppModule (upval), config (upval), GetRuntimeHostFunction (upval), ExpectFunction (upval), DevPagesStringsModule (upval), GetLocalizationStoreFunction (upval)
		local ConfiguredCreateDemoAppModuleResult = ConfiguredCreateDemoAppModule(false, config)
		ExpectFunction(GetRuntimeHostFunction().navigation).toBe(assert(ConfiguredCreateDemoAppModuleResult.app).shell.navigation)
		
		for i, value in assert(DevPagesStringsModule.load("en-us")) do
			ExpectFunction(GetLocalizationStoreFunction().getText(i)()).toBe(value)
		end
		ConfiguredCreateDemoAppModuleResult.destroy()
	end)
	ItFunction("builds a new host and app on every call", function()
		-- upvalues: ConfiguredCreateDemoAppModule (upval), config (upval), GetRuntimeHostFunction (upval), ExpectFunction (upval)
		local ConfiguredCreateDemoAppModuleResult = ConfiguredCreateDemoAppModule(false, config)
		local RuntimeHost = GetRuntimeHostFunction()
		ConfiguredCreateDemoAppModuleResult.destroy()
		local ConfiguredCreateDemoAppModuleResult1 = ConfiguredCreateDemoAppModule(true, config)
		ExpectFunction(GetRuntimeHostFunction()).never.toBe(RuntimeHost)
		ExpectFunction(ConfiguredCreateDemoAppModuleResult1.app).never.toBe(ConfiguredCreateDemoAppModuleResult.app)
		ConfiguredCreateDemoAppModuleResult1.destroy()
	end)
end)