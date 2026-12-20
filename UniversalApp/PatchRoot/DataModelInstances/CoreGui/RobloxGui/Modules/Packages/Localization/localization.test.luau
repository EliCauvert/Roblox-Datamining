local Parent = script:FindFirstAncestor("Localization").Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local HostScopeModule = require(Parent.Host.HostScope)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local BuildLocalizationStoreModule = require(script.Parent.buildLocalizationStore)
local GetLocalizationStoreFunction = require(script.Parent.createLocalizationStore).getLocalizationStore
local SignalsModule = require(Parent.Signals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
local GetServiceFunction = game.GetService
local v1 = nil
BeforeAllFunction(function()
	-- upvalues: Jest (copy), v1 (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: v1 (upval), GetServiceFunction (upval)
		return if p1 == "LocalizationService" and v1 ~= nil then v1 else GetServiceFunction(game, p1)
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function bundledTable(p1)
	return if p1 == "en-us" then {
		Greeting = "Hello {name}",
		Only = "English",
		Shared = "en-us"
	} elseif p1 == "pt" then { Shared = "pt" } elseif p1 == "pt-br" then { Greeting = "Olá {name}" } elseif p1 == "de-de" then { Greeting = "Hallo {name}" } else nil
end

local function createStore(RobloxLocaleId)
	-- upvalues: v1 (ref), BuildLocalizationStoreModule (copy), bundledTable (copy), DeliverSignalsModule (copy)
	local BindableEvent = Instance.new("BindableEvent")
	local config = {
		RobloxLocaleId = RobloxLocaleId,
		GetPropertyChangedSignal = function()
			-- upvalues: BindableEvent (copy)
			return BindableEvent.Event
		end
	}
	v1 = config
	
	return BuildLocalizationStoreModule(function(p1)
		-- upvalues: bundledTable (upval)
		return (bundledTable(p1))
	end), function(RobloxLocaleId)
		-- upvalues: config (copy), BindableEvent (copy), DeliverSignalsModule (upval)
		config.RobloxLocaleId = RobloxLocaleId
		BindableEvent:Fire()
		DeliverSignalsModule()
	end
end

DescribeFunction("LocalizationStore.getText", function()
	-- upvalues: ItFunction (copy), createStore (copy), ExpectFunction (copy), Callback (copy), SignalsModule (copy)
	ItFunction("falls back exact > base language > en-us and fills args", function()
		-- upvalues: createStore (upval), ExpectFunction (upval)
		local PtBr = createStore("pt-br")
		ExpectFunction(PtBr.getText("Greeting", { name = "Ana" })(false)).toBe("Olá Ana")
		ExpectFunction(PtBr.getText("Shared")(false)).toBe("pt")
		ExpectFunction(PtBr.getText("Only")(false)).toBe("English")
		ExpectFunction(PtBr.getText("Greeting", { other = 1 })(false)).toBe("Olá {name}")
		PtBr.dispose()
	end)
	ItFunction("returns the key and warns when no relevant table has the key", function()
		-- upvalues: Callback (upval), createStore (upval), ExpectFunction (upval)
		local CallbackResult = Callback()
		local PtBr = createStore("pt-br")
		local Logs = CallbackResult.recorded.logs
		ExpectFunction((PtBr.getText("Missing.Key", { name = "x" })(false))).toBe("Missing.Key")
		ExpectFunction(#Logs).toBe(1)
		ExpectFunction(Logs[1].level).toBe("Warning")
		ExpectFunction(Logs[1].tag).toBe("Localization")
		ExpectFunction(Logs[1].message).toContain("translation key \"Missing.Key\"")
		ExpectFunction(Logs[1].message).toContain("Tried these languages: pt-br, pt, en-us")
		PtBr.dispose()
	end)
	ItFunction("swaps the tables on a locale switch and updates the getters", function()
		-- upvalues: createStore (upval), SignalsModule (upval), ExpectFunction (upval)
		local PtBr, PtBr2 = createStore("pt-br")
		local List = {}
		local Effect: () -> () = SignalsModule.createEffect(function(p1)
			-- upvalues: List (copy), PtBr (copy)
			table.insert(List, `{PtBr.getLocaleId(p1)}:{PtBr.getText("Greeting", { name = "A" })(p1)}`)
		end)
		PtBr2("de-de")
		ExpectFunction(List).toEqual({ "pt-br:Olá A", "de-de:Hallo A" })
		ExpectFunction(PtBr.getText("Shared")(false)).toBe("en-us")
		Effect()
		PtBr.dispose()
	end)
end)
DescribeFunction("getLocalizationStore", function()
	-- upvalues: ItFunction (copy), Callback (copy), v1 (ref), GetLocalizationStoreFunction (copy), ExpectFunction (copy), HostScopeModule (copy), DeliverSignalsModule (copy)
	ItFunction("stops following the engine locale once the host scope ends", function()
		-- upvalues: Callback (upval), v1 (upval), GetLocalizationStoreFunction (upval), ExpectFunction (upval), HostScopeModule (upval), DeliverSignalsModule (upval)
		Callback()
		local BindableEvent = Instance.new("BindableEvent")
		local config = {
			RobloxLocaleId = "pt-br",
			GetPropertyChangedSignal = function()
				-- upvalues: BindableEvent (copy)
				return BindableEvent.Event
			end
		}
		v1 = config
		local LocalizationStore = GetLocalizationStoreFunction()
		ExpectFunction(LocalizationStore.getLocaleId(false)).toBe("pt-br")
		HostScopeModule.disposeAll(function() end)
		config.RobloxLocaleId = "de-de"
		BindableEvent:Fire()
		DeliverSignalsModule()
		ExpectFunction(LocalizationStore.getLocaleId(false)).toBe("pt-br")
	end)
end)