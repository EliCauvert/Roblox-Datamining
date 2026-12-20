local Parent = script:FindFirstAncestor("SduiPage").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local Jest = JestGlobalsModule.jest
local config = { id = "ja-jp" }
Jest.mock(Parent.SduiBuilder.templateLocale, function()
	-- upvalues: Jest (copy), Parent (copy), config (copy)
	local RequireActualResult = Jest.requireActual(Parent.SduiBuilder.templateLocale)
	
	return table.freeze({
		toTemplateLocale = RequireActualResult.toTemplateLocale,
		currentLocaleId = function()
			-- upvalues: config (upval)
			return config.id
		end,
		current = function()
			-- upvalues: RequireActualResult (copy), config (upval)
			return RequireActualResult.toTemplateLocale(config.id)
		end,
		FALLBACK = RequireActualResult.FALLBACK
	})
end)
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local AllOnHostFlagsModule = require(Parent.Dev.HostDev.allOnHostFlags)
local InstallTestEnvironmentModule = require(Parent.Dev.SduiBuilderDev.installTestEnvironment)
local AfterEach = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local SduiTemplateRequestModule = require(Parent.SduiPage.sduiTemplateRequest)
local Callback = require(Parent.Dev.HostDev.fakeRuntimeHosts)(AfterEach)
DescribeFunction("SDUI template request", function()
	-- upvalues: ItFunction (copy), Callback (copy), AllOnHostFlagsModule (copy), DefaultHostFlagsModule (copy), InstallTestEnvironmentModule (copy), config (copy), SduiTemplateRequestModule (copy), ExpectFunction (copy)
	ItFunction("SHOULD send the device locale in the template spelling", function()
		-- upvalues: Callback (upval), AllOnHostFlagsModule (upval), DefaultHostFlagsModule (upval), InstallTestEnvironmentModule (upval), config (upval), SduiTemplateRequestModule (upval), ExpectFunction (upval)
		Callback({ flags = AllOnHostFlagsModule(DefaultHostFlagsModule()) })
		InstallTestEnvironmentModule()
		config.id = "ja-jp"
		ExpectFunction(SduiTemplateRequestModule.buildFields("TemplateRequestSurface", "DISPLAY_LOCATION_HOME_SORT_DETAIL").locale).toBe("ja_jp")
	end)
end)