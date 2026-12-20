local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local Parent = SduiBuilder.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiEnvironmentModule = require(SduiBuilder.SduiEnvironment)
local GetSduiServiceDependenciesStoreModule = require(SduiBuilder.getSduiServiceDependenciesStore)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
DescribeFunction("SduiEnvironment", function()
	-- upvalues: ItFunction (copy), Callback (copy), SduiEnvironmentModule (copy), ExpectFunction (copy), GetSduiServiceDependenciesStoreModule (copy)
	ItFunction("SHOULD default to functions that return nothing", function()
		-- upvalues: Callback (upval), SduiEnvironmentModule (upval), ExpectFunction (upval)
		Callback()
		local SduiAppFunctions = SduiEnvironmentModule.getSduiAppFunctions()
		ExpectFunction(SduiAppFunctions.getDependencies("Home")).toBeNil()
		ExpectFunction(SduiAppFunctions.getImageData("icons/any")).toBeNil()
	end)
	ItFunction("SHOULD use the installed functions, and drop them with the host", function()
		-- upvalues: Callback (upval), SduiEnvironmentModule (upval), ExpectFunction (upval), GetSduiServiceDependenciesStoreModule (upval)
		Callback()
		local config = { logger = {} }
		SduiEnvironmentModule.setSduiAppFunctions({
			getDependencies = function()
				-- upvalues: config (copy)
				return config
			end,
			getImageData = function()
				return nil
			end
		})
		ExpectFunction(GetSduiServiceDependenciesStoreModule().getDependencies("Home")).toBe(config)
		Callback()
		ExpectFunction(SduiEnvironmentModule.getSduiAppFunctions().getDependencies("Home")).never.toBe(config)
	end)
end)
DescribeFunction("stores", function()
	-- upvalues: ItFunction (copy), Callback (copy), InstallTestEnvironmentModule (copy), ExpectFunction (copy), GetSduiServiceDependenciesStoreModule (copy)
	ItFunction("SHOULD return nil when the app functions have no dependencies", function()
		-- upvalues: Callback (upval), InstallTestEnvironmentModule (upval), ExpectFunction (upval), GetSduiServiceDependenciesStoreModule (upval)
		Callback()
		local _, InstallTestEnvironmentModuleResult2 = InstallTestEnvironmentModule()
		ExpectFunction(GetSduiServiceDependenciesStoreModule().getDependencies("Home")).toBeNil()
		ExpectFunction(#InstallTestEnvironmentModuleResult2).toBe(0)
	end)
end)