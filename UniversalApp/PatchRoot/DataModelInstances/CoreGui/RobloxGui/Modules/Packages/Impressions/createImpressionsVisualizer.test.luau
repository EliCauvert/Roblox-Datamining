local Parent = script:FindFirstAncestor("Impressions").Parent
local DefaultHostFlagsModule = require(Parent.Dev.HostDev.defaultHostFlags)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local AfterAllFunction: (any) -> () = JestGlobalsModule.afterAll
local AfterEach = JestGlobalsModule.afterEach
local ExpectFunction = JestGlobalsModule.expect
local ItFunction: (any, any) -> () = JestGlobalsModule.it
local Jest = JestGlobalsModule.jest
local List = {}
local GetServiceFunction = game.GetService
local RunService = GetServiceFunction(game, "RunService")
local Count = 0
Jest.spyOn(game, "GetService").mockImplementation(function(_, p1)
	-- upvalues: List (ref), Count (ref), RunService (copy), GetServiceFunction (copy)
	return if p1 == "CollectionService" then {
		GetTagged = function(_, p2)
			-- upvalues: List (upval)
			return if p2 == "TestVisualizer" then List else {}
		end
	} elseif p1 == "RunService" then setmetatable({
		RenderStepped = {
			Connect = function(_, Callback)
				-- upvalues: Count (upval), RunService (upval)
				Count += 1
				
				return RunService.RenderStepped:Connect(Callback)
			end
		}
	}, { __index = RunService }) else GetServiceFunction(game, p1)
end)
local CreateImpressionsVisualizerModule = require(script.Parent.createImpressionsVisualizer)
local GetVisualizerSwitchModule = require(script.Parent.getVisualizerSwitch)
local Callback = FakeRuntimeHostsModule(AfterEach)
AfterAllFunction(function()
	-- upvalues: Jest (copy)
	Jest.restoreAllMocks()
end)

local function _()
	-- upvalues: DefaultHostFlagsModule (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	
	return Copy
end

local function item(p1)
	return {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 1,
		BackgroundColor3 = Color3.new(0, 0, 0),
		BorderColor3 = Color3.new(0, 0, 0),
		BorderMode = Enum.BorderMode.Middle,
		GetAttribute = function(_, p2)
			-- upvalues: p1 (copy)
			return if p2 == "ITEMINDEX" then p1 else nil
		end,
		IsA = function(_, p2): boolean
			return p2 == "GuiObject"
		end
	}
end

ItFunction("does nothing and schedules nothing with the flag off", function()
	-- upvalues: Callback (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local ItemResult = item(1)
	List = { ItemResult }
	CreateImpressionsVisualizerModule({ impressionsTag = "TestVisualizer" }).onSendImpressions({ 1 })
	CallbackResult.advance(5)
	ExpectFunction(ItemResult.BackgroundTransparency).toBe(1)
	ExpectFunction(ItemResult.ZIndex).toBe(1)
end)
ItFunction("highlights a sent impression, fades it, and restores the original look on clear", function()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	local ItemResult = item(1)
	List = { ItemResult }
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({ impressionsTag = "TestVisualizer" })
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BackgroundTransparency).toBe(0)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(15)
	ExpectFunction(ItemResult.BorderMode).toBe(Enum.BorderMode.Outline)
	ExpectFunction(ItemResult.ZIndex).toBe(1)
	CallbackResult.advance(3.7)
	ExpectFunction(ItemResult.BackgroundTransparency).toBeCloseTo(0.65, 5)
	ExpectFunction(ItemResult.BorderSizePixel).toBeCloseTo(8, 5)
	ExpectFunction(ItemResult.ZIndex).toBe(1)
	ImpressionsVisualizerModule.onClearImpressions({ 1 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BackgroundTransparency).toBe(1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(0)
	ExpectFunction(ItemResult.ZIndex).toBe(1)
	ExpectFunction(ItemResult.BorderMode).toBe(Enum.BorderMode.Middle)
	ImpressionsVisualizerModule.destroy()
end)
ItFunction("restores every touched instance on clear-all", function()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	local ItemResult = item(1)
	List = { ItemResult }
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({ impressionsTag = "TestVisualizer" })
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.ZIndex).toBe(1)
	ImpressionsVisualizerModule.onClearAllImpressions()
	ExpectFunction(ItemResult.ZIndex).toBe(1)
	ExpectFunction(ItemResult.BackgroundTransparency).toBe(1)
	ImpressionsVisualizerModule.destroy()
end)
ItFunction("restores the highlighted instances on destroy", function()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	local ItemResult = item(1)
	List = { ItemResult }
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({ impressionsTag = "TestVisualizer" })
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(15)
	ImpressionsVisualizerModule.destroy()
	ExpectFunction(ItemResult.BorderSizePixel).toBe(0)
	ExpectFunction(ItemResult.BackgroundTransparency).toBe(1)
	CallbackResult.advance(1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(0)
end)
ItFunction("builds a live visualizer from the switch, not the flag, once it is set", function()
	-- upvalues: Callback (copy), item (copy), List (ref), GetVisualizerSwitchModule (copy), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local CallbackResult = Callback()
	local ItemResult = item(1)
	List = { ItemResult }
	GetVisualizerSwitchModule.get().setIsEnabled(true)
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({ impressionsTag = "TestVisualizer" })
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(15)
	ImpressionsVisualizerModule.destroy()
end)
ItFunction("stops stepping on destroy", function()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	local ItemResult = item(1)
	List = { ItemResult }
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({ impressionsTag = "TestVisualizer" })
	ImpressionsVisualizerModule.destroy()
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(1)
	ExpectFunction(ItemResult.BackgroundTransparency).toBe(1)
end)
ItFunction("writes only the instances its surface owns", function()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	local ItemResult = item(1)
	local ItemResult1 = item(1)
	List = { ItemResult, ItemResult1 }
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({
		impressionsTag = "TestVisualizer",
		ownsInstance = function(Frame): boolean
			-- upvalues: ItemResult (copy)
			return Frame == ItemResult
		end
	})
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(15)
	ExpectFunction(ItemResult1.BorderSizePixel).toBe(0)
	ExpectFunction(ItemResult1.BackgroundTransparency).toBe(1)
	ImpressionsVisualizerModule.destroy()
end)
ItFunction("suspends its step while its surface is inactive", function()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	local ItemResult = item(1)
	List = { ItemResult }
	local Flag = true
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({
		impressionsTag = "TestVisualizer",
		isActive = function()
			-- upvalues: Flag (ref)
			return Flag
		end
	})
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(15)
	Flag = false
	ItemResult.BorderSizePixel = 3
	CallbackResult.advance(5)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(3)
	Flag = true
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(15)
	ImpressionsVisualizerModule.destroy()
end)

local function highlightedPair(Callback1)
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	local ItemResult = item(1)
	local ItemResult1 = item(2)
	List = { ItemResult, ItemResult1 }
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({
		impressionsTag = "TestVisualizer",
		isOwnedByOther = function(Frame): boolean
			-- upvalues: Callback1 (copy), ItemResult (copy)
			return Callback1() and Frame == ItemResult
		end
	})
	ImpressionsVisualizerModule.onSendImpressions({ 1, 2 })
	CallbackResult.advance(0.1)
	ExpectFunction(ItemResult.BorderSizePixel).toBe(15)
	ExpectFunction(ItemResult1.BorderSizePixel).toBe(15)
	
	return ImpressionsVisualizerModule, ItemResult, ItemResult1
end

ItFunction("clear-all restores only the frames no other surface owns", function()
	-- upvalues: highlightedPair (copy), ExpectFunction (copy)
	local Flag = false
	local HighlightedPairResult, HighlightedPairResult2, HighlightedPairResult3 = highlightedPair(function()
		-- upvalues: Flag (ref)
		return Flag
	end)
	Flag = true
	HighlightedPairResult2.BorderSizePixel = 3
	HighlightedPairResult.onClearAllImpressions()
	ExpectFunction(HighlightedPairResult2.BorderSizePixel).toBe(3)
	ExpectFunction(HighlightedPairResult3.BorderSizePixel).toBe(0)
	HighlightedPairResult.destroy()
end)
ItFunction("destroy restores only the frames no other surface owns", function()
	-- upvalues: highlightedPair (copy), ExpectFunction (copy)
	local Flag = false
	local HighlightedPairResult, HighlightedPairResult2, HighlightedPairResult3 = highlightedPair(function()
		-- upvalues: Flag (ref)
		return Flag
	end)
	Flag = true
	HighlightedPairResult2.BorderSizePixel = 3
	HighlightedPairResult.destroy()
	ExpectFunction(HighlightedPairResult2.BorderSizePixel).toBe(3)
	ExpectFunction(HighlightedPairResult3.BorderSizePixel).toBe(0)
end)
ItFunction("SHOULD hold no more per-frame connections than lua-apps' visualizer (1)", function()
	-- upvalues: Callback (copy), DefaultHostFlagsModule (copy), item (copy), List (ref), Count (ref), CreateImpressionsVisualizerModule (copy), ExpectFunction (copy)
	local Copy = table.clone(DefaultHostFlagsModule())
	Copy.FFlagDebugEnableImpressionsVisualizer = true
	local CallbackResult = Callback({ flags = Copy })
	List = { (item(1)) }
	local Count1 = Count
	local ImpressionsVisualizerModule = CreateImpressionsVisualizerModule({ impressionsTag = "TestVisualizer" })
	ImpressionsVisualizerModule.onSendImpressions({ 1 })
	CallbackResult.advance(5)
	ExpectFunction(Count - Count1).toBeLessThanOrEqual(1)
	ImpressionsVisualizerModule.destroy()
end)