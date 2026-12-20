local Parent = script:FindFirstAncestor("Adaptivity").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterEachFunction = JestGlobalsModule.afterEach
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local ClipToDeviceSafeArea = Instance.new("ScreenGui").ClipToDeviceSafeArea

local function configuredGui(p1)
	-- upvalues: Jest (copy), Parent (copy)
	Jest.resetModules()
	Jest.mock(Parent.Adaptivity.Display.shouldUseDeviceSafeInsets, function()
		-- upvalues: p1 (copy)
		return p1
	end)
	local ScreenGui = Instance.new("ScreenGui")
	require(script.Parent.configureRootGui)(ScreenGui)
	
	return ScreenGui
end

DescribeFunction("configureRootGui", function()
	-- upvalues: AfterEachFunction (copy), Jest (copy), ItFunction (copy), configuredGui (copy), ExpectFunction (copy), ClipToDeviceSafeArea (copy)
	AfterEachFunction(function()
		-- upvalues: Jest (upval)
		Jest.resetModules()
	end)
	ItFunction("lets the gui draw into the device safe area when the root uses device safe insets", function()
		-- upvalues: configuredGui (upval), ExpectFunction (upval)
		local ConfiguredGuiResult = configuredGui(true)
		ExpectFunction(ConfiguredGuiResult.ClipToDeviceSafeArea).toBe(false)
		ConfiguredGuiResult:Destroy()
	end)
	ItFunction("sits above order-0 guis such as chat, as lua-apps' root gui does (AppContainer.lua:903-918)", function()
		-- upvalues: configuredGui (upval), ExpectFunction (upval)
		for _, value in { true, false } do
			local ConfiguredGuiResult = configuredGui(value)
			ExpectFunction(ConfiguredGuiResult.DisplayOrder).toBe(1)
			ConfiguredGuiResult:Destroy()
		end
	end)
	ItFunction("keeps the engine's clipping when the root does not use device safe insets", function()
		-- upvalues: configuredGui (upval), ExpectFunction (upval), ClipToDeviceSafeArea (upval)
		local ConfiguredGuiResult = configuredGui(false)
		ExpectFunction(ConfiguredGuiResult.ClipToDeviceSafeArea).toBe(ClipToDeviceSafeArea)
		ConfiguredGuiResult:Destroy()
	end)
end)