local Parent = script:FindFirstAncestor("Localization").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local BuildLocalizationStoreModule = require(script.Parent.buildLocalizationStore)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local GetServiceFunction = game.GetService
local List = {}
local RobloxLocaleId = "pt-br"
local v1 = nil
AfterEachFunction(function()
	-- upvalues: RobloxLocaleId (ref)
	RobloxLocaleId = "pt-br"
end)

local function _()
	-- upvalues: List (copy), DeliverSignalsModule (copy)
	for _, value in List do
		value()
	end
	DeliverSignalsModule()
end

BeforeAllFunction(function()
	-- upvalues: Jest (copy), RobloxLocaleId (ref), List (copy), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: RobloxLocaleId (upval), List (upval), v1 (upval), GetServiceFunction (upval)
		if p1 == "LocalizationService" then
			local config = {
				RobloxLocaleId = RobloxLocaleId,
				GetPropertyChangedSignal = function()
					-- upvalues: List (upval)
					return {
						Connect = function(_, p2)
							-- upvalues: List (upval)
							table.insert(List, p2)
							
							return { Disconnect = function() end }
						end
					}
				end
			}
			v1 = config
			
			return config
		else
			return GetServiceFunction(game, p1)
		end
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
ItFunction("layers server over pages over bundled per language, bumps only the language changed", function()
	-- upvalues: BuildLocalizationStoreModule (copy), SignalsModule (copy), ExpectFunction (copy), List (copy), DeliverSignalsModule (copy)
	local config = {
		["en-us"] = { Title = "Home", Greeting = "Hello" },
		["pt-br"] = { Greeting = "Olá" }
	}
	local LocalizationStoreModule = BuildLocalizationStoreModule(function(p1)
		-- upvalues: config (copy)
		return config[p1]
	end)
	local List1 = {}
	LocalizationStoreModule.registerSource("pages", function(p1)
		-- upvalues: List1 (copy)
		table.insert(List1, p1)
		
		return if p1 == "en-us" then { Title = "Home (page)" } else nil
	end)
	local List2 = {}
	local Effect: () -> () = SignalsModule.createEffect(function(p1)
		-- upvalues: List2 (copy), LocalizationStoreModule (copy)
		table.insert(List2, `{LocalizationStoreModule.getText("Greeting")(p1)}|{LocalizationStoreModule.getText("Title")(p1)}`)
	end)
	ExpectFunction(List2).toEqual({ "Olá|Home (page)" })
	ExpectFunction(List1).toEqual({ "pt-br", "pt", "en-us" })
	LocalizationStoreModule.addStrings("de-de", { Greeting = "Hallo" })
	
	for _, value in List do
		value()
	end
	DeliverSignalsModule()
	ExpectFunction(#List2).toBe(1)
	LocalizationStoreModule.addStrings("pt", { Greeting = "Oi", Title = "Início" })
	
	for _, value1 in List do
		value1()
	end
	DeliverSignalsModule()
	ExpectFunction(List2[2]).toBe("Olá|Início")
	LocalizationStoreModule.addStrings("pt-br", { Greeting = "Oi!" })
	
	for _, value2 in List do
		value2()
	end
	DeliverSignalsModule()
	ExpectFunction(List2[3]).toBe("Oi!|Início")
	ExpectFunction(#List2).toBe(3)
	Effect()
	LocalizationStoreModule.dispose()
end)
ItFunction("addStrings before the first read merges at once; after it, waits for the next language change", function()
	-- upvalues: BuildLocalizationStoreModule (copy), SignalsModule (copy), ExpectFunction (copy), DeliverSignalsModule (copy), List (copy)
	local LocalizationStoreModule = BuildLocalizationStoreModule(function(p1)
		return if p1 == "en-us" then { Greeting = "Hello" } else nil
	end)
	LocalizationStoreModule.addStrings("pt-br", { Greeting = "Oi" })
	local List1 = {}
	local Effect: () -> () = SignalsModule.createEffect(function(p1)
		-- upvalues: List1 (copy), LocalizationStoreModule (copy)
		table.insert(List1, LocalizationStoreModule.getText("Greeting")(p1))
	end)
	ExpectFunction(List1).toEqual({ "Oi" })
	LocalizationStoreModule.addStrings("pt-br", { Greeting = "Olá" })
	DeliverSignalsModule()
	ExpectFunction(List1).toEqual({ "Oi" })
	
	for _, value in List do
		value()
	end
	DeliverSignalsModule()
	ExpectFunction(List1).toEqual({ "Oi", "Olá" })
	Effect()
	LocalizationStoreModule.dispose()
end)
ItFunction("removeStrings on the server layer after the first read changes nothing", function()
	-- upvalues: BuildLocalizationStoreModule (copy), Callback (copy), SignalsModule (copy), DeliverSignalsModule (copy), ExpectFunction (copy)
	local LocalizationStoreModule = BuildLocalizationStoreModule(function()
		return { Greeting = "Hello" }
	end)
	local CallbackResult = Callback()
	LocalizationStoreModule.addStrings("pt-br", { Greeting = "Oi" })
	local List = {}
	local Effect: () -> () = SignalsModule.createEffect(function(p1)
		-- upvalues: List (copy), LocalizationStoreModule (copy)
		table.insert(List, LocalizationStoreModule.getText("Greeting")(p1))
	end)
	LocalizationStoreModule.removeStrings("server")
	DeliverSignalsModule()
	ExpectFunction(List).toEqual({ "Oi" })
	ExpectFunction(CallbackResult.takeReportedErrors()).toEqual({
		"Server strings can only be removed before the first read; overrides apply at app start or on a language change."
	})
	local v2 = nil
	
	for _, call in CallbackResult.calls do
		if call.hostInterface == "analytics" and call.method == "reportError" then
			v2 = call
		end
	end
	ExpectFunction(v2.arguments[2]).toEqual({ source = "localization" })
	Effect()
	LocalizationStoreModule.dispose()
end)
ItFunction("the host's bundled language shows over the page's English; a key it lacks shows the page's English", function()
	-- upvalues: RobloxLocaleId (ref), BuildLocalizationStoreModule (copy), SignalsModule (copy), ExpectFunction (copy)
	RobloxLocaleId = "de-de"
	local LocalizationStoreModule = BuildLocalizationStoreModule(function(p1)
		return if p1 == "de-de" then { Greeting = "Hallo" } else nil
	end)
	LocalizationStoreModule.registerSource("pages", function(p1)
		return if p1 == "en-us" then { Greeting = "Hello", Title = "Home" } else nil
	end)
	local List = {}
	local Effect: () -> () = SignalsModule.createEffect(function(p1)
		-- upvalues: List (copy), LocalizationStoreModule (copy)
		table.insert(List, `{LocalizationStoreModule.getText("Greeting")(p1)}|{LocalizationStoreModule.getText("Title")(p1)}`)
	end)
	ExpectFunction(List).toEqual({ "Hallo|Home" })
	Effect()
	LocalizationStoreModule.dispose()
end)
ItFunction("getStringsVersion creates its one shared computed on the first read, and it follows locale and strings changes", function()
	-- upvalues: BuildLocalizationStoreModule (copy), SignalsModule (copy), ExpectFunction (copy), List (copy), DeliverSignalsModule (copy), v1 (ref)
	local LocalizationStoreModule = BuildLocalizationStoreModule(function(p1)
		return if p1 == "pt-br" then { Greeting = "Oi" } else nil
	end)
	local CreateComputedFunction = SignalsModule.createComputed
	local Count = 0
	
	function SignalsModule.createComputed(...)
		-- upvalues: Count (ref), CreateComputedFunction (copy)
		Count += 1
		
		return CreateComputedFunction(...)
	end
	
	local Success, Result = pcall(function()
		-- upvalues: LocalizationStoreModule (copy), ExpectFunction (upval), Count (ref), SignalsModule (upval), List (upval), DeliverSignalsModule (upval), v1 (upval)
		LocalizationStoreModule.getText("Greeting")(false)
		ExpectFunction(Count).toBe(0)
		local List1 = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: List1 (copy), LocalizationStoreModule (upval)
			table.insert(List1, LocalizationStoreModule.getStringsVersion(p1))
		end)
		LocalizationStoreModule.getStringsVersion(false)
		LocalizationStoreModule.getStringsVersion(false)
		ExpectFunction(Count).toBe(1)
		LocalizationStoreModule.addStrings("pt-br", { Greeting = "Oi!" })
		
		for _, value in List do
			value()
		end
		DeliverSignalsModule()
		ExpectFunction(#List1).toBe(2)
		ExpectFunction(List1[2]).never.toBe(List1[1])
		v1.RobloxLocaleId = "de-de"
		
		for _, value1 in List do
			value1()
		end
		DeliverSignalsModule()
		ExpectFunction(#List1).toBe(3)
		ExpectFunction(Count).toBe(1)
		Effect()
	end)
	SignalsModule.createComputed = CreateComputedFunction
	
	if not Success then
		error(Result, 0)
	end
	LocalizationStoreModule.dispose()
end)