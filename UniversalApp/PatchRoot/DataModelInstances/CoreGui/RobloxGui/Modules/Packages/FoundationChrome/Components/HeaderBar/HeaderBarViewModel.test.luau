local Parent = script:FindFirstAncestor("FoundationChrome").Parent
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local SignalsModule = require(Parent.Signals)
local HeaderBarViewModelModule = require(script.Parent.HeaderBarViewModel)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)

local function _(p1)
	return function()
		-- upvalues: p1 (copy)
		return p1
	end
end

local function build(HasThemeArt, Enabled)
	-- upvalues: Callback (copy), SignalsModule (copy), CountNodesModule (copy), HeaderBarViewModelModule (copy)
	Callback()
	local Count = 0
	local Signal, Signal2 = SignalsModule.createSignal({ visible = true, hasThemeArt = HasThemeArt })
	local config = { travel = 0 }
	
	local function v12()
		-- upvalues: config (copy)
		return config
	end
	
	local function HeaderFrameOf()
		-- upvalues: v12 (copy)
		return v12
	end
	
	local t = {}
	local T = if Enabled == false then {} else { header = {} }
	local config1 = { surface = { Color3 = Color3.new(0, 0, 0) } }
	local v1 = false
	
	local function v18()
		-- upvalues: v1 (copy)
		return v1
	end
	
	local v2 = false
	
	local function v20()
		-- upvalues: v2 (copy)
		return v2
	end
	
	local config2 = {
		headerKey = "Home",
		hasWidgets = true,
		chrome = {
			headerBarOf = function()
				-- upvalues: Signal (copy)
				return Signal
			end,
			headerFrameOf = HeaderFrameOf,
			headerFitOf = function()
				-- upvalues: t (copy)
				return t
			end,
			headerArtOf = function()
				-- upvalues: Count (ref)
				Count += 1
				local config = {
					art = {
						image = "classic.png",
						gradientColor = Color3.new(1, 1, 1)
					},
					frame = { x = 0, y = 0, width = 10, height = 10 }
				}
				
				return function()
					-- upvalues: config (copy)
					return config
				end
			end,
			themeArt = function()
				-- upvalues: T (copy)
				return T
			end,
			backgroundFills = function()
				-- upvalues: config1 (copy)
				return config1
			end,
			isReturnAffordanceShown = function()
				-- upvalues: v18 (copy)
				return v18
			end,
			isReturnAffordanceClose = function()
				-- upvalues: v20 (copy)
				return v20
			end
		}
	}
	local config3 = {
		peekInputs = function()
			-- upvalues: config2 (copy)
			return config2
		end,
		whileAttached = function() end
	}
	local v3 = nil
	
	return CountNodesModule(function()
		-- upvalues: HeaderBarViewModelModule (upval), config3 (copy), v3 (ref)
		local HeaderBarViewModelModuleResult = HeaderBarViewModelModule(config3)
		HeaderBarViewModelModuleResult.art(false)
		v3 = HeaderBarViewModelModuleResult
	end), function()
		-- upvalues: Count (ref)
		return Count
	end, v3, function(HasThemeArt)
		-- upvalues: Signal2 (copy)
		Signal2({ visible = true, hasThemeArt = HasThemeArt })
	end
end

DescribeFunction("HeaderBarViewModel art", function()
	-- upvalues: ItFunction (copy), build (copy), ExpectFunction (copy)
	ItFunction("creates no art computed and asks for no art layer when the bar does not opt in", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult, BuildResult2 = build(false)
		local BuildResult1, BuildResult2_1 = build(true)
		ExpectFunction(BuildResult2()).toBe(0)
		ExpectFunction(BuildResult2_1()).toBe(1)
		ExpectFunction(BuildResult1.computeds - BuildResult.computeds).toBe(2)
	end)
	ItFunction("creates no art computed under a theme with no header art, even for a bar that opts in", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local BuildResult, BuildResult2 = build(true, false)
		local BuildResult1 = build(true)
		ExpectFunction(BuildResult2()).toBe(0)
		ExpectFunction(BuildResult1.computeds - BuildResult.computeds).toBe(2)
	end)
	ItFunction("draws art for a bar that opts in after it was made, and none again when it stops", function()
		-- upvalues: build (upval), ExpectFunction (upval)
		local _, BuildResult2, BuildResult3, BuildResult4 = build(false)
		ExpectFunction(BuildResult3.art(false)).toBeNil()
		ExpectFunction(BuildResult2()).toBe(0)
		BuildResult4(true)
		ExpectFunction(BuildResult3.art(false).image).toBe("classic.png")
		BuildResult4(false)
		ExpectFunction(BuildResult3.art(false)).toBeNil()
	end)
end)