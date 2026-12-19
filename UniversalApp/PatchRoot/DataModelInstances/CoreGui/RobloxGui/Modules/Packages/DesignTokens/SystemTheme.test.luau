local Parent = script:FindFirstAncestor("DesignTokens").Parent
local DeliverSignalsModule = require(Parent.Dev.HostDev.deliverSignals)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local BeforeAllFunction: (any) -> () = JestGlobalsModule.beforeAll
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local Tbl = {}
local v1 = nil
local Count = 0
Jest.mock(Parent.MessageBus.messageBus, function()
	-- upvalues: Tbl (copy), v1 (ref), Count (ref)
	return {
		getMessageId = function(p1, p2): string
			return `{p1}.{p2}`
		end,
		subscribe = function(_, Callback: (any) -> (), p1)
			-- upvalues: Tbl (upval), v1 (upval), Count (upval)
			local config = { isOpen = true, callback = Callback }
			table.insert(Tbl, config)
			
			if p1 ~= nil and p1.isSticky == true and v1 ~= nil then
				Callback(v1)
			end
			return function()
				-- upvalues: config (copy), Count (upval)
				config.isOpen = false
				Count += 1
			end
		end
	}
end)
local SystemThemeModule = require(script.Parent.SystemTheme)
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
local GetServiceFunction = game.GetService
local t = {}
BeforeAllFunction(function()
	-- upvalues: Jest (copy), t (ref), GetServiceFunction (copy)
	Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
		-- upvalues: t (upval), GetServiceFunction (upval)
		local Entry = t[p1]
		
		return if Entry == nil then GetServiceFunction(game, p1) else Entry
	end)
end)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)
AfterEachFunction(function()
	-- upvalues: t (ref), Tbl (copy), v1 (ref), Count (ref)
	t = {}
	table.clear(Tbl)
	v1 = nil
	Count = 0
end)

local function publish(p1)
	-- upvalues: v1 (ref), Tbl (copy)
	v1 = p1
	
	for _, value in table.clone(Tbl) do
		if value.isOpen then
			value.callback(p1)
		end
	end
end

ItFunction("hands on a reply published after the subscription, never one published before it", function()
	-- upvalues: Callback (copy), publish (copy), SystemThemeModule (copy), ExpectFunction (copy), Count (ref)
	Callback({})
	publish({ SystemTheme = "dark" })
	local List = {}
	local OnSetThemeResult: () -> () = SystemThemeModule.get().onSetTheme(function(p2)
		-- upvalues: List (copy)
		table.insert(List, p2)
	end)
	ExpectFunction(List).toEqual({})
	publish({ SystemTheme = "light" })
	ExpectFunction(List).toEqual({ "light" })
	OnSetThemeResult()
	OnSetThemeResult()
	publish({ SystemTheme = "dark" })
	ExpectFunction(List).toEqual({ "light" })
	ExpectFunction(Count).toBe(1)
end)
ItFunction("setTheme says whether the engine was asked: true for an engine theme value, false for a name with none", function()
	-- upvalues: Callback (copy), SystemThemeModule (copy), ExpectFunction (copy)
	Callback({})
	local GetResult = SystemThemeModule.get()
	ExpectFunction(GetResult.setTheme("dark")).toBe(true)
	ExpectFunction(GetResult.setTheme("noSuchTheme")).toBe(false)
end)
ItFunction("ends the subscriptions still open when the host's value is disposed", function()
	-- upvalues: Callback (copy), SystemThemeModule (copy), ExpectFunction (copy), Count (ref)
	Callback({})
	local GetResult = SystemThemeModule.get()
	GetResult.onSetTheme(function() end)
	GetResult.onSetTheme(function() end)()
	ExpectFunction(Count).toBe(1)
	GetResult.dispose()
	ExpectFunction(Count).toBe(2)
end)
ItFunction("follows the engine's OnLuaThemeUpdated for a device theme only, never for another value", function()
	-- upvalues: t (ref), Callback (copy), SystemThemeModule (copy), ExpectFunction (copy), DeliverSignalsModule (copy)
	local BindableEvent = Instance.new("BindableEvent")
	t.SystemThemeService = {
		isSystemThemeAvailable = function(): boolean
			return true
		end,
		getSystemTheme = function()
			return { Name = "systemLight" }
		end,
		OnLuaThemeUpdated = BindableEvent.Event
	}
	Callback({})
	local GetResult = SystemThemeModule.get()
	ExpectFunction(GetResult.systemTheme(false)).toBe("systemLight")
	BindableEvent:Fire({ Name = "systemDark" })
	DeliverSignalsModule()
	ExpectFunction(GetResult.systemTheme(false)).toBe("systemDark")
	BindableEvent:Fire({ Name = "light" })
	DeliverSignalsModule()
	ExpectFunction(GetResult.systemTheme(false)).toBe("systemDark")
	BindableEvent:Fire({ Name = "systemLight" })
	DeliverSignalsModule()
	ExpectFunction(GetResult.systemTheme(false)).toBe("systemLight")
	BindableEvent:Destroy()
end)