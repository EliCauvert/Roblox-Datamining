local Parent = script:FindFirstAncestor("Adaptivity").Parent
local CreateSettleWithActModule = require(Parent.Dev.HostDev.createSettleWithAct)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local FoundationModule = require(Parent.Foundation)
local TypedFoundationHooksReactModule = require(Parent.TypedFoundationHooksReact.TypedFoundationHooksReact)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ReactTestingLibraryModule = require(Parent.Dev.ReactTestingLibrary)
local UsePreferredTextSizeModule = require(Parent.Adaptivity.View.React.usePreferredTextSize)
local AfterEachFunction: (any) -> () = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Callback = FakeRuntimeHostsWithDisplayModule(AfterEachFunction)
local UseTextSizeOffsetFunction = TypedFoundationHooksReactModule.useTextSizeOffset
local PreferredTextSize = UserGameSettings.PreferredTextSize
AfterEachFunction(function()
	-- upvalues: ReactTestingLibraryModule (copy), UserGameSettings (copy), PreferredTextSize (copy)
	ReactTestingLibraryModule.cleanup()
	UserGameSettings.PreferredTextSize = PreferredTextSize
end)
DescribeFunction("the display store's text size offset", function()
	-- upvalues: ItFunction (copy), UserGameSettings (copy), Callback (copy), UseTextSizeOffsetFunction (copy), UsePreferredTextSizeModule (copy), TypedReactModule (copy), FoundationModule (copy), ReactTestingLibraryModule (copy), ExpectFunction (copy), CreateSettleWithActModule (copy)
	ItFunction("SHOULD equal the FoundationProvider's offset, and follow the user's preference", function()
		-- upvalues: UserGameSettings (upval), Callback (upval), UseTextSizeOffsetFunction (upval), UsePreferredTextSizeModule (upval), TypedReactModule (upval), FoundationModule (upval), ReactTestingLibraryModule (upval), ExpectFunction (upval), CreateSettleWithActModule (upval)
		UserGameSettings.PreferredTextSize = Enum.PreferredTextSize.Medium
		local _, CallbackResult2 = Callback()
		local v1 = nil
		local v2 = nil
		
		local function Probe()
			-- upvalues: UseTextSizeOffsetFunction (upval), v1 (ref)
			v1 = UseTextSizeOffsetFunction()
			
			return nil
		end
		
		ReactTestingLibraryModule.render(TypedReactModule.createElement(function()
			-- upvalues: UsePreferredTextSizeModule (upval), v2 (ref), TypedReactModule (upval), FoundationModule (upval), Probe (copy)
			local UsePreferredTextSizeModuleResult = UsePreferredTextSizeModule()
			v2 = UsePreferredTextSizeModuleResult
			
			return TypedReactModule.createElement(FoundationModule.FoundationProvider, {
				preferences = { preferredTextSize = UsePreferredTextSizeModuleResult }
			}, { Probe = TypedReactModule.createElement(Probe) })
		end))
		ExpectFunction(v2).toBe(Enum.PreferredTextSize.Medium)
		ExpectFunction(CallbackResult2.getTextSizeOffset(false)).toBe(v1)
		UserGameSettings.PreferredTextSize = Enum.PreferredTextSize.Largest
		CreateSettleWithActModule(ReactTestingLibraryModule.act)(function()
			-- upvalues: ExpectFunction (upval), v2 (ref)
			ExpectFunction(v2).toBe(Enum.PreferredTextSize.Largest)
		end)
		ExpectFunction(v2).toBe(Enum.PreferredTextSize.Largest)
		ExpectFunction(CallbackResult2.getTextSizeOffset(false)).toBe(v1)
	end)
end)