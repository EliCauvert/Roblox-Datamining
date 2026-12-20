local JestGlobalsModule = require(script:FindFirstAncestor("AppChrome").Parent.Dev.JestGlobals)
local ResolveInsetBackgroundModule = require(script.Parent.resolveInsetBackground)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Insets = { left = 0, top = 47, right = 0, bottom = 34 }
local Insets1 = { left = 0, top = 0, right = 0, bottom = 0 }

local function resolve(List)
	-- upvalues: Insets (copy), ResolveInsetBackgroundModule (copy)
	local config = {
		isUsingDeviceSafeInsets = true,
		isTouch = true,
		isRevealingSceneBehind = false,
		shouldKeepInsetBackground = false,
		placement = "bottom",
		isNavBarVisible = true,
		railWidth = 72,
		contentRight = nil,
		insets = Insets
	}
	
	for i, value in List do
		config[i] = value
	end
	return ResolveInsetBackgroundModule(config)
end

DescribeFunction("resolveInsetBackground", function()
	-- upvalues: ItFunction (copy), resolve (copy), ExpectFunction (copy), Insets (copy), Insets1 (copy)
	ItFunction("paints over the insets under device safe insets", function()
		-- upvalues: resolve (upval), ExpectFunction (upval), Insets (upval)
		local ResolveResult = resolve({})
		ExpectFunction(ResolveResult.visible).toBe(true)
		ExpectFunction(ResolveResult.isRailOnly).toBe(false)
		ExpectFunction(ResolveResult.insets).toEqual(Insets)
	end)
	ItFunction("needs device safe insets, and an inset or touch input", function()
		-- upvalues: ExpectFunction (upval), resolve (upval), Insets1 (upval)
		ExpectFunction(resolve({ isUsingDeviceSafeInsets = false }).visible).toBe(false)
		ExpectFunction(resolve({ isTouch = false, insets = Insets1 }).visible).toBe(false)
		ExpectFunction(resolve({ isTouch = true, insets = Insets1 }).visible).toBe(true)
	end)
	ItFunction("leaves avatar pages their 3D scene, except the rail's strip", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ isRevealingSceneBehind = true }).visible).toBe(false)
		local ResolveResult = resolve({ isRevealingSceneBehind = true, placement = "rail" })
		ExpectFunction(ResolveResult.visible).toBe(true)
		ExpectFunction(ResolveResult.isRailOnly).toBe(true)
		ExpectFunction(ResolveResult.railWidth).toBe(72)
	end)
	ItFunction("paints nothing under a hidden rail unless a route keeps it", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ placement = "rail", isNavBarVisible = false }).visible).toBe(false)
		ExpectFunction(resolve({
			placement = "rail",
			isNavBarVisible = false,
			shouldKeepInsetBackground = true
		}).visible).toBe(true)
		ExpectFunction(resolve({ isNavBarVisible = false }).visible).toBe(true)
	end)
	ItFunction("ends the fill at the ContentRegion's trailing edge while a SupportRegion sits beside it", function()
		-- upvalues: ExpectFunction (upval), resolve (upval)
		ExpectFunction(resolve({ contentRight = 960 }).contentRight).toBe(960)
		ExpectFunction(resolve({}).contentRight).toBeNil()
		local ResolveResult = resolve({
			isRevealingSceneBehind = true,
			placement = "rail",
			contentRight = 960
		})
		ExpectFunction(ResolveResult.isRailOnly).toBe(true)
		ExpectFunction(ResolveResult.contentRight).toBeNil()
	end)
end)