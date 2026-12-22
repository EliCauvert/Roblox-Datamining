local Parent = script:FindFirstAncestor("CollectionViews").Parent
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local DescribeFunction: (any, any) -> () = JestGlobalsModule.describe
local ExpectFunction = JestGlobalsModule.expect
local ItFunction = JestGlobalsModule.it
local CarouselWindowModule = require(script.Parent.carouselWindow)
local CreateItemViewModelsModule = require(script.Parent.createItemViewModels)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local FakeRuntimeHostsModule = require(Parent.Dev.HostDev.fakeRuntimeHosts)
local ScrollButtonsModule = require(script.Parent.scrollButtons)
local Callback = FakeRuntimeHostsModule(JestGlobalsModule.afterEach)
DescribeFunction("carouselWindow", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), CarouselWindowModule (copy)
	ItFunction("windows only while scrolling, not -1, and over two screens of columns", function()
		-- upvalues: ExpectFunction (upval), CarouselWindowModule (upval)
		ExpectFunction(CarouselWindowModule.isWindowed(nil, true, 5, 2)).toBe(true)
		ExpectFunction(CarouselWindowModule.isWindowed(nil, true, 4, 2)).toBe(false)
		ExpectFunction(CarouselWindowModule.isWindowed(-1, true, 20, 2)).toBe(false)
		ExpectFunction(CarouselWindowModule.isWindowed(nil, false, 20, 2)).toBe(false)
	end)
	ItFunction("mounts the visible columns plus 6, or the given extra, capped at the items", function()
		-- upvalues: ExpectFunction (upval), CarouselWindowModule (upval)
		ExpectFunction(CarouselWindowModule.getRenderCount(20, 2, nil)).toBe(8)
		ExpectFunction(CarouselWindowModule.getRenderCount(20, 2, 1)).toBe(3)
		ExpectFunction(CarouselWindowModule.getRenderCount(5, 2, nil)).toBe(5)
		ExpectFunction(CarouselWindowModule.getRenderCount(5, 0, nil)).toBe(0)
	end)
	ItFunction("starts at the item under the canvas offset (lua-apps: 180 wide, 20 gap)", function()
		-- upvalues: ExpectFunction (upval), CarouselWindowModule (upval)
		ExpectFunction(CarouselWindowModule.getWindowStart(0, 180, 20)).toBe(1)
		ExpectFunction(CarouselWindowModule.getWindowStart(400, 180, 20)).toBe(2)
		ExpectFunction(CarouselWindowModule.getWindowStart(850, 180, 20)).toBe(4)
		ExpectFunction(CarouselWindowModule.getWindowStart(500, 0, 0)).toBe(1)
	end)
end)
DescribeFunction("scrollButtons", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy), ScrollButtonsModule (copy)
	ItFunction("shows only while scrolling, the override winning, else with hover controls", function()
		-- upvalues: ExpectFunction (upval), ScrollButtonsModule (upval)
		ExpectFunction(ScrollButtonsModule.shouldShow(true, false, true)).toBe(false)
		ExpectFunction(ScrollButtonsModule.shouldShow(false, true, true)).toBe(true)
		ExpectFunction(ScrollButtonsModule.shouldShow(true, true, false)).toBe(false)
		ExpectFunction(ScrollButtonsModule.shouldShow(true, true, nil)).toBe(true)
		ExpectFunction(ScrollButtonsModule.shouldShow(false, true, nil)).toBe(false)
	end)
	ItFunction("clamps the page index to the last page", function()
		-- upvalues: ExpectFunction (upval), ScrollButtonsModule (upval)
		ExpectFunction(ScrollButtonsModule.clampIndex(-2, 10, 3)).toBe(0)
		ExpectFunction(ScrollButtonsModule.clampIndex(9, 10, 3)).toBe(7)
		ExpectFunction(ScrollButtonsModule.clampIndex(3, 2, 3)).toBe(0)
	end)
end)
DescribeFunction("endThreshold", function()
	-- upvalues: ItFunction (copy), ExpectFunction (copy)
	ItFunction("SHOULD fire once at the real content end, ahead of the canvas end, and re-arm on leaving", function()
		-- upvalues: ExpectFunction (upval)
		local List = {}
		local ScrollFrame = {
			CanvasPosition = Vector2.new(0, 0),
			AbsoluteCanvasSize = Vector2.new(1000, 0),
			AbsoluteWindowSize = Vector2.new(200, 0),
			GetPropertyChangedSignal = function()
				-- upvalues: List (copy)
				return {
					Connect = function(_, p1)
						-- upvalues: List (upval)
						table.insert(List, p1)
						
						return { Disconnect = function() end }
					end
				}
			end
		}
		
		local function _(X)
			-- upvalues: ScrollFrame (copy), List (copy)
			ScrollFrame.CanvasPosition = Vector2.new(X, 0)
			List[#List]()
		end
		
		local Count = 0
		require(script.Parent.endThreshold)().watch(ScrollFrame, 100, function()
			-- upvalues: Count (ref)
			Count += 1
		end, function(): number
			return 500
		end)
		ScrollFrame.CanvasPosition = Vector2.new(190, 0)
		List[#List]()
		ExpectFunction(Count).toBe(0)
		ScrollFrame.CanvasPosition = Vector2.new(210, 0)
		List[#List]()
		ScrollFrame.CanvasPosition = Vector2.new(260, 0)
		List[#List]()
		ExpectFunction(Count).toBe(1)
		ScrollFrame.CanvasPosition = Vector2.new(0, 0)
		List[#List]()
		ScrollFrame.CanvasPosition = Vector2.new(300, 0)
		List[#List]()
		ExpectFunction(Count).toBe(2)
	end)
end)
DescribeFunction("createItemViewModels", function()
	-- upvalues: CreateViewModelParentModule (copy), CreateItemViewModelsModule (copy), ItemListOfModule (copy), ItFunction (copy), Callback (copy), ExpectFunction (copy)
	local function buildCount(IsEager): number
		-- upvalues: CreateViewModelParentModule (upval), CreateItemViewModelsModule (upval), ItemListOfModule (upval)
		local Count = 0
		local ItemNames = {}
		
		for i = 1, 20 do
			table.insert(ItemNames, `item{i}`)
		end
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		CreateItemViewModelsModule(ViewModelParentModule, {
			items = function()
				-- upvalues: ItemListOfModule (upval), ItemNames (copy)
				return ItemListOfModule(ItemNames)
			end,
			identity = function(p1)
				return p1
			end,
			definition = function()
				-- upvalues: Count (ref)
				return {
					name = "Item",
					viewModel = function()
						-- upvalues: Count (upval)
						Count += 1
						
						return {}
					end
				}
			end,
			inputs = function(p1)
				return p1
			end,
			window = {
				first = function(): number
					return 1
				end,
				last = function(): number
					return 3
				end
			},
			isEager = IsEager
		})
		ViewModelParentModule2()
		
		return Count
	end
	
	ItFunction("builds only the windowed items' ViewModels, every item's with isEager", function()
		-- upvalues: Callback (upval), ExpectFunction (upval), buildCount (copy)
		Callback()
		ExpectFunction((buildCount(nil))).toBe(3)
		ExpectFunction((buildCount(true))).toBe(20)
	end)
end)