local Parent = script:FindFirstAncestor("DesignTokens").Parent
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local GetStoreModule = require(script.Parent.Parent.Parent.getStore)
local UseColorModeModule = require(script.Parent.useColorMode)
local UseThemeNameModule = require(script.Parent.useThemeName)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsModule(AfterEachFunction)
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy)
	ReactTestingLibraryModule.cleanup()
end)

local function _(GetTheme)
	-- upvalues: Callback (copy), SignalsModule (copy)
	Callback({
		getTheme = GetTheme,
		createDisplayStore = function()
			-- upvalues: SignalsModule (upval)
			return {
				getDevice = SignalsModule.createSignal("Desktop"),
				getTokenScale = SignalsModule.createSignal(1)
			}
		end
	})
end

local _ = function()
	-- upvalues: GetStoreModule (copy)
	return GetStoreModule().getTokens(false).Config.Theme.Name
end

local function hookValues()
	-- upvalues: UseThemeNameModule (copy), UseColorModeModule (copy), ReactTestingLibraryModule (copy), TypedReactModule (copy)
	local v1 = ""
	local v2 = "Dark"
	ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
		-- upvalues: UseThemeNameModule (upval), UseColorModeModule (upval), v1 (ref), v2 (ref)
		local UseThemeNameModuleResult = UseThemeNameModule()
		local UseColorModeModuleResult = UseColorModeModule()
		v1 = UseThemeNameModuleResult
		v2 = UseColorModeModuleResult
		
		return nil
	end))
	
	return function()
		-- upvalues: v1 (ref), v2 (ref)
		return v1, v2
	end
end

DescribeFunction("host theme", function()
	-- upvalues: ItFunction (copy), Callback (copy), SignalsModule (copy), hookValues (copy), ExpectFunction (copy), GetStoreModule (copy), ReactTestingLibraryModule (copy)
	ItFunction("is Default and Dark with no source", function()
		-- upvalues: Callback (upval), SignalsModule (upval), hookValues (upval), ExpectFunction (upval), GetStoreModule (upval)
		Callback({
			getTheme = nil,
			createDisplayStore = function()
				-- upvalues: SignalsModule (upval)
				return {
					getDevice = SignalsModule.createSignal("Desktop"),
					getTokenScale = SignalsModule.createSignal(1)
				}
			end
		})
		local v1, v2 = hookValues()()
		ExpectFunction(v1).toBe("Default")
		ExpectFunction(v2).toBe("Dark")
		ExpectFunction(GetStoreModule().getTokens(false).Config.Theme.Name).toBe("Foundation")
	end)
	ItFunction("builds the tokens and the hooks at the source's theme, following it", function()
		-- upvalues: SignalsModule (upval), Callback (upval), hookValues (upval), ExpectFunction (upval), GetStoreModule (upval), ReactTestingLibraryModule (upval)
		local Classic, Classic2 = SignalsModule.createSignal({ name = "Classic", colorMode = "Light" })
		Callback({
			getTheme = Classic,
			createDisplayStore = function()
				-- upvalues: SignalsModule (upval)
				return {
					getDevice = SignalsModule.createSignal("Desktop"),
					getTokenScale = SignalsModule.createSignal(1)
				}
			end
		})
		local HookValuesResult = hookValues()
		local HookValuesResultResult, HookValuesResultResult2 = HookValuesResult()
		ExpectFunction(HookValuesResultResult).toBe("Classic")
		ExpectFunction(HookValuesResultResult2).toBe("Light")
		ExpectFunction(GetStoreModule().getTokens(false).Config.Theme.Name).toBe("Classic")
		ReactTestingLibraryModule.act(function()
			-- upvalues: Classic2 (copy)
			Classic2({ name = "Default", colorMode = "Dark" })
		end)
		local HookValuesResultResult1, HookValuesResultResult2_1 = HookValuesResult()
		ExpectFunction(HookValuesResultResult1).toBe("Default")
		ExpectFunction(HookValuesResultResult2_1).toBe("Dark")
		ExpectFunction(GetStoreModule().getTokens(false).Config.Theme.Name).toBe("Foundation")
	end)
	ItFunction("draws Default for a name Foundation lacks", function()
		-- upvalues: SignalsModule (upval), Callback (upval), ExpectFunction (upval), GetStoreModule (upval), hookValues (upval)
		Callback({
			getTheme = SignalsModule.createSignal({ name = "NotATheme", colorMode = "Dark" }),
			createDisplayStore = function()
				-- upvalues: SignalsModule (upval)
				return {
					getDevice = SignalsModule.createSignal("Desktop"),
					getTokenScale = SignalsModule.createSignal(1)
				}
			end
		})
		ExpectFunction(GetStoreModule().getTokens(false).Config.Theme.Name).toBe("Foundation")
		ExpectFunction((hookValues()())).toBe("Default")
	end)
end)