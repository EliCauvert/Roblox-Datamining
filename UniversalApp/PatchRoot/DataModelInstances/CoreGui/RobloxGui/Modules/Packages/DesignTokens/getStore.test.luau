local Parent = script:FindFirstAncestor("DesignTokens").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local SignalsModule = require(Parent.Signals)
local GetStoreModule = require(script.Parent.getStore)
local TokensAtModule = require(script.Parent.tokensAt)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)

local function installHostAt(p1)
	-- upvalues: SignalsModule (copy), Callback (copy)
	local Signal, Signal2 = SignalsModule.createSignal(1)
	local config = {
		getTheme = SignalsModule.createSignal({ name = "Default", colorMode = "Dark" }),
		getDevice = SignalsModule.createSignal(p1),
		getTokenScale = Signal
	}
	Callback({
		createDisplayStore = function()
			-- upvalues: config (copy)
			return config
		end
	})
	
	return Signal2
end

ItFunction("is Foundation's tokens at the display inputs and follows a token-scale change, one store per host", function()
	-- upvalues: installHostAt (copy), GetStoreModule (copy), TokensAtModule (copy), ExpectFunction (copy)
	local Console: (any) -> () = installHostAt("Console")
	local StoreModule = GetStoreModule()
	local Tokens = StoreModule.getTokens(false)
	local Console1 = TokensAtModule({ name = "Default", colorMode = "Dark" }, "Console", 1)
	ExpectFunction(Tokens.Config.UI.Scale).toBe(Console1.Config.UI.Scale)
	ExpectFunction(Tokens.Size.Size_400).toBe(Console1.Size.Size_400)
	ExpectFunction(GetStoreModule()).toBe(StoreModule)
	Console(1.25)
	local Console2 = TokensAtModule({ name = "Default", colorMode = "Dark" }, "Console", 1.25)
	ExpectFunction(StoreModule.getTokens(false).Size.Size_400).toBe(Console2.Size.Size_400)
	ExpectFunction(StoreModule.getTokens(false).Config.UI.Scale).toBe(Console2.Config.UI.Scale)
	installHostAt("Desktop")
	ExpectFunction(GetStoreModule()).never.toBe(StoreModule)
end)