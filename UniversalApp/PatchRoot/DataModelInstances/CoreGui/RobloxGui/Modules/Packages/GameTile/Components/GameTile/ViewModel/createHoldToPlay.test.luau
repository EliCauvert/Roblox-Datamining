local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local SignalsModule = require(Parent.Signals)
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
local PlayIntentTelemetryModule = require(Parent.DiscoveryAnalytics.Generated.PlayIntentTelemetry)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local InstallHostFunction = v1.installHost
local TileInputsFunction = v1.tileInputs
local CreateFunction = v1.create
local LaunchesFunction = v1.launches
local EventsFunction = v1.events
local SelectedTileFunction = v1.selectedTile
DescribeFunction("GameTile hold to play", function()
	-- upvalues: ItFunction (copy), SelectedTileFunction (copy), ExpectFunction (copy), LaunchesFunction (copy), EventsFunction (copy), PlayIntentTelemetryModule (copy), SignalsModule (copy), InstallHostFunction (copy), v1 (copy), CreateFunction (copy), TileInputsFunction (copy), CountNodesModule (copy)
	ItFunction("SHOULD not launch when ButtonA is released at 0.5 s", function()
		-- upvalues: SelectedTileFunction (upval), ExpectFunction (upval), LaunchesFunction (upval), EventsFunction (upval), PlayIntentTelemetryModule (upval)
		local SelectedTileResult, _, SelectedTileResult3 = SelectedTileFunction()
		local HoldResult: () -> () = SelectedTileResult3.hold(Enum.KeyCode.ButtonA)
		SelectedTileResult.advance(0.5)
		HoldResult()
		SelectedTileResult.advance(1)
		ExpectFunction(#LaunchesFunction(SelectedTileResult)).toBe(0)
		ExpectFunction(#EventsFunction(SelectedTileResult, PlayIntentTelemetryModule.eventNames.gamePlayIntent)).toBe(0)
	end)
	ItFunction("SHOULD end a hold in progress when the ViewModel detaches", function()
		-- upvalues: SignalsModule (upval), SelectedTileFunction (upval), ExpectFunction (upval), LaunchesFunction (upval)
		local Signal, Signal2 = SignalsModule.createSignal(true)
		local SelectedTileResult, _, SelectedTileResult3 = SelectedTileFunction(nil, { attached = Signal })
		local HoldResult: () -> () = SelectedTileResult3.hold(Enum.KeyCode.ButtonA)
		SelectedTileResult.advance(0.5)
		Signal2(false)
		SelectedTileResult.advance(1)
		HoldResult()
		ExpectFunction(#LaunchesFunction(SelectedTileResult)).toBe(0)
	end)
	ItFunction("SHOULD register no hold and no PlayButton on an idle tile, only after selection or hover", function()
		-- upvalues: InstallHostFunction (upval), v1 (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval), LaunchesFunction (upval)
		local InstallHostResult = InstallHostFunction()
		local Count = 0
		local Count1 = 0
		v1.setFocusManager({
			holdOnTarget = function()
				-- upvalues: Count (ref), Count1 (ref)
				Count += 1
				Count1 += 1
				
				return function()
					-- upvalues: Count1 (upval)
					Count1 -= 1
				end
			end
		})
		local CreateResult = CreateFunction(TileInputsFunction())
		ExpectFunction(Count).toBe(0)
		ExpectFunction(CreateResult.playButton(false)).toBeNil()
		ExpectFunction(#LaunchesFunction(InstallHostResult)).toBe(0)
		CreateResult.onMouseEnter()
		CreateResult.onMouseLeave()
		CreateResult.onSelectionGained()
		ExpectFunction(Count).toBe(0)
		CreateResult.onGuiObjectChanged(Instance.new("Frame"))
		ExpectFunction(Count).toBe(1)
		ExpectFunction(Count1).toBe(1)
		CreateResult.onSelectionLost()
		ExpectFunction(Count1).toBe(0)
	end)
	ItFunction("SHOULD select with at most lua-apps' 7 effects and 7 subscriptions, and ours (1 effect, 1 hold registration) as a regression guard", function()
		-- upvalues: InstallHostFunction (upval), v1 (upval), CreateFunction (upval), TileInputsFunction (upval), CountNodesModule (upval), ExpectFunction (upval)
		local InstallHostResult = InstallHostFunction()
		local Count = 0
		v1.setFocusManager({
			holdOnTarget = function()
				-- upvalues: Count (ref)
				Count += 1
				
				return function() end
			end
		})
		local CreateResult = CreateFunction(TileInputsFunction())
		CreateResult.onGuiObjectChanged(Instance.new("Frame"))
		CreateResult.onSelectionGained()
		InstallHostResult.advance(0)
		CreateResult.onSelectionLost()
		Count = 0
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: CreateResult (copy)
			CreateResult.onSelectionGained()
		end)
		InstallHostResult.advance(0)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(7)
		ExpectFunction(Count).toBeLessThanOrEqual(7)
		ExpectFunction(CountNodesModuleResult.effects).toBeLessThanOrEqual(1)
		ExpectFunction(CountNodesModuleResult.signals + CountNodesModuleResult.computeds).toBeLessThanOrEqual(0)
		ExpectFunction(Count).toBeLessThanOrEqual(1)
	end)
end)