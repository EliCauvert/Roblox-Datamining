local Parent = script:FindFirstAncestor("Components").Parent.Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local v1 = require(Parent.Dev.GameTileDev.createTileTestHarness)(JestGlobalsModule)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local InstallHostFunction = v1.installHost
local TileInputsFunction = v1.tileInputs
local CreateFunction = v1.create
local CountNodesModule = require(Parent.Dev.PageRuntimeDev.countNodes)
DescribeFunction("GameTile hover shadow step", function()
	-- upvalues: ItFunction (copy), InstallHostFunction (copy), CreateFunction (copy), TileInputsFunction (copy), CountNodesModule (copy), ExpectFunction (copy), Jest (copy)
	ItFunction("SHOULD make at most the measure step's 3 signals on a hover, and no computed or effect for the step", function()
		-- upvalues: InstallHostFunction (upval), CreateFunction (upval), TileInputsFunction (upval), CountNodesModule (upval), ExpectFunction (upval)
		InstallHostFunction()
		local CreateResult = CreateFunction(TileInputsFunction({ enableLegacyHoverState = true }))
		local CreateResult1 = CreateFunction(TileInputsFunction())
		local CountNodesModuleResult = CountNodesModule(function()
			-- upvalues: CreateResult (copy)
			CreateResult.hoverStep(false)
		end)
		ExpectFunction(CountNodesModuleResult.signals + CountNodesModuleResult.computeds + CountNodesModuleResult.effects).toBe(0)
		local CountNodesModuleResult1 = CountNodesModule(function()
			-- upvalues: CreateResult1 (copy)
			CreateResult1.onMouseEnter()
			CreateResult1.hoverStep(false)
		end)
		local CountNodesModuleResult11 = CountNodesModule(function()
			-- upvalues: CreateResult (copy)
			CreateResult.onMouseEnter()
			CreateResult.hoverStep(false)
		end)
		ExpectFunction(CountNodesModuleResult11.signals - CountNodesModuleResult1.signals).toBeLessThanOrEqual(3)
		ExpectFunction(CountNodesModuleResult11.computeds - CountNodesModuleResult1.computeds).toBeLessThanOrEqual(0)
		ExpectFunction(CountNodesModuleResult11.effects - CountNodesModuleResult1.effects).toBeLessThanOrEqual(0)
	end)
	ItFunction("SHOULD hold the hover shadow's step only while a zooming tile is hovered", function()
		-- upvalues: InstallHostFunction (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval)
		InstallHostFunction()
		local CreateResult = CreateFunction(TileInputsFunction({ enableLegacyHoverState = true }))
		ExpectFunction(CreateResult.hoverStep(false)).toBeNil()
		CreateResult.onMouseEnter()
		ExpectFunction((CreateResult.hoverStep(false))).never.toBeNil()
		CreateResult.onMouseLeave()
		ExpectFunction(CreateResult.hoverStep(false)).toBeNil()
		local CreateResult1 = CreateFunction(TileInputsFunction())
		CreateResult1.onMouseEnter()
		ExpectFunction(CreateResult1.hoverStep(false)).toBeNil()
	end)
	ItFunction("SHOULD hold one PreRender-clock connection only on the hovered tile, none at rest", function()
		-- upvalues: InstallHostFunction (upval), Jest (upval), CreateFunction (upval), TileInputsFunction (upval), ExpectFunction (upval)
		InstallHostFunction()
		local BindableEvent = Instance.new("BindableEvent")
		local Count = 0
		local PreRender = {
			Connect = function(_, Callback)
				-- upvalues: Count (ref), BindableEvent (copy)
				Count += 1
				local EventConnection = BindableEvent.Event:Connect(Callback)
				
				return {
					Disconnect = function()
						-- upvalues: EventConnection (copy), Count (upval)
						if EventConnection.Connected then
							Count -= 1
							EventConnection:Disconnect()
						end
					end
				}
			end
		}
		local GetServiceFunction = game.GetService
		Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
			-- upvalues: PreRender (copy), GetServiceFunction (copy)
			return if p1 == "RunService" then { PreRender = PreRender } else GetServiceFunction(game, p1)
		end)
		local CreateResult = CreateFunction(TileInputsFunction({ enableLegacyHoverState = true }))
		local CreateResult1 = CreateFunction(TileInputsFunction({ enableLegacyHoverState = true }))
		local Frame = Instance.new("Frame")
		ExpectFunction(Count).toBe(0)
		CreateResult.onMouseEnter()
		CreateResult.hoverStep(false).attach(Frame)
		ExpectFunction(Count).toBe(1)
		ExpectFunction(CreateResult1.hoverStep(false)).toBeNil()
		CreateResult.onMouseLeave()
		ExpectFunction(Count).toBe(0)
		Frame:Destroy()
	end)
end)