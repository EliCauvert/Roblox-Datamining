local Parent = script:FindFirstAncestor("LayoutCore").Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local FakeRuntimeHostsWithDisplayModule = require(Parent.Dev.AdaptivityDev.fakeRuntimeHostsWithDisplay)
local MenuMaxHeightModule = require(script.Parent.menuMaxHeight)
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Callback = FakeRuntimeHostsWithDisplayModule(JestGlobalsModule.afterEach)
ItFunction("gives each menu its margin rule at two viewport heights", function()
	-- upvalues: Callback (copy), GetStoreModule (copy), MenuMaxHeightModule (copy), ExpectFunction (copy)
	local _, CallbackResult2 = Callback({ viewport = Vector2.new(1280, 720) })
	local list = {
		{
			name = "FilterPill",
			maxHeight = MenuMaxHeightModule(24),
			rule = function(p1: number): number
				return (math.max(p1 - 24, 0))
			end
		},
		{
			name = "GameSortDropDown",
			maxHeight = MenuMaxHeightModule(24),
			rule = function(p1: number): number
				return (math.max(p1 - 24, 0))
			end
		},
		{
			name = "PopForcePicker",
			maxHeight = MenuMaxHeightModule(function(p1)
				-- upvalues: GetStoreModule (upval)
				return GetStoreModule().getTokens(p1).Margin.Medium * 2
			end),
			rule = function(p1): number
				-- upvalues: GetStoreModule (upval)
				return (math.max(1, p1 - GetStoreModule().getTokens(false).Margin.Medium * 2))
			end
		}
	}
	
	local function heights()
		-- upvalues: list (copy), CallbackResult2 (copy)
		local t = {}
		
		for _, value in list do
			t[value.name] = {
				derived = value.maxHeight(false),
				rule = value.rule(CallbackResult2.getViewportSize(false).Y)
			}
		end
		return t
	end
	
	local function asRule(List)
		local t = {}
		
		for i, value in List do
			t[i] = { derived = value.rule, rule = value.rule }
		end
		return t
	end
	
	local HeightsResult = heights()
	ExpectFunction(HeightsResult).toEqual((asRule(HeightsResult)))
	CallbackResult2.setViewportSize(Vector2.new(1000, 400))
	local HeightsResult1 = heights()
	ExpectFunction(HeightsResult1).toEqual((asRule(HeightsResult1)))
	ExpectFunction(HeightsResult1.FilterPill.derived).toBe(376)
	ExpectFunction(HeightsResult.PopForcePicker.derived - HeightsResult1.PopForcePicker.derived).toBe(320)
end)