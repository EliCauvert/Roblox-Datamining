local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local CollectionService = game:GetService("CollectionService")
local GuiService = game:GetService("GuiService")
local JestGlobalsModule = require(Parent.Dev.JestGlobals)
local ExpectFunction = JestGlobalsModule.expect
local Jest = JestGlobalsModule.jest
local Slots = {
	{
		id = "hat",
		text = "Hat",
		slotType = "Asset",
		content = {}
	},
	{
		id = "shirt",
		text = "Shirt",
		slotType = "Asset",
		content = {}
	}
}
local config = {
	React = require(Parent.React),
	ReactTestingLibrary = require(Parent.Dev.ReactTestingLibrary),
	MockProviders = require(AvatarWorkshop.TestUtils.MockProviders),
	OnScreenRender = require(AvatarWorkshop.TestUtils.OnScreenRender),
	ItemSlotsLayout = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayout),
	ItemSlotsLayoutContext = require(AvatarWorkshop.Components.Layouts.ItemSlotsLayoutContext),
	InventoryGridView = require(AvatarWorkshop.Components.Inventory.InventoryGrid.InventoryGridView)
}

local function makeItems(p1, p2)
	local List = {}
	
	for i = p1, p2 do
		table.insert(List, {
			isSelected = false,
			id = tostring(i),
			image = `rbxthumb://type=Asset&id={i}&w=150&h=150`,
			onActivated = function() end
		})
	end
	return List
end

local function Page(p3)
	-- upvalues: config (copy), makeItems (copy)
	local React = config.React
	local UseStateResult, UseStateResult2 = React.useState((makeItems(1, 20)))
	p3.reportState(#UseStateResult, (React.useContext(config.ItemSlotsLayoutContext)))
	local OnEndReachedFunction = p3.onEndReached
	local MaxPages = p3.maxPages
	
	return React.createElement(config.InventoryGridView, {
		isLoadingInitialPage = false,
		isLoadingNextPage = false,
		isEmpty = false,
		hasFetchError = false,
		hasNextPageError = false,
		fallbackNumColumns = 4,
		minItemWidth = 220,
		minColumns = 3,
		lastMeasuredGridWidth = 1000,
		rowGap = 8,
		columnGap = 8,
		contentPaddingY = 16,
		items = UseStateResult,
		tileShape = p3.tileShape,
		onGridWidthChanged = function() end,
		onEndReached = React.useCallback(function()
			-- upvalues: OnEndReachedFunction (copy), UseStateResult2 (copy), MaxPages (copy), makeItems (upval)
			OnEndReachedFunction()
			UseStateResult2(function(Tbl)
				-- upvalues: MaxPages (upval), makeItems (upval)
				if MaxPages * 20 <= #Tbl then
					return Tbl
				end
				local Copy = table.clone(Tbl)
				
				for _, value in makeItems(#Tbl + 1, #Tbl + 20) do
					table.insert(Copy, value)
				end
				return Copy
			end)
		end, { OnEndReachedFunction, MaxPages }),
		onRetry = function() end
	})
end

local function _(Object, p4)
	-- upvalues: CollectionService (copy)
	local TestidName: string = `data-testid={p4}`
	
	for _, descendant in Object:GetDescendants() do
		if CollectionService:HasTag(descendant, TestidName) then
			return descendant
		end
	end
	return nil
end

local function findCard(Container, p5)
	-- upvalues: CollectionService (copy)
	local Object = nil
	
	for _, descendant in Container:GetDescendants() do
		if CollectionService:HasTag(descendant, "data-testid=InventoryGridView") then
			Object = descendant
			break
		end
	end
	assert(Object, "the grid is on screen")
	local ScrollingFrame = Object:FindFirstChildWhichIsA("ScrollingFrame", true)
	assert(ScrollingFrame, "the grid scrolls")
	local Text: string = `id={p5}&`
	local Gui = nil
	
	for _, ImageLabel in ScrollingFrame:GetDescendants() do
		if ImageLabel:IsA("ImageLabel") and string.find(ImageLabel.Image, Text, 1, true) then
			Gui = ImageLabel
			while Gui and Gui ~= ScrollingFrame do
				if Gui:IsA("GuiObject") and Gui.Selectable then
					return Gui
				end
				Gui = Gui.Parent
			end
		end
	end
	return nil
end

local function settle(p6, p7)
	for _ = 1, p7 or 3 do
		p6.ReactTestingLibrary.act(function()
			task.wait()
		end)
	end
end

local _ = function(Object)
	-- upvalues: CollectionService (copy)
	local Object1 = nil
	
	for _, descendant in Object:GetDescendants() do
		if CollectionService:HasTag(descendant, "data-testid=InventoryGridView") then
			Object1 = descendant
			break
		end
	end
	assert(Object1, "the grid is on screen")
	local ScrollingFrame = Object1:FindFirstChildWhichIsA("ScrollingFrame", true)
	assert(ScrollingFrame, "the grid scrolls")
	local Frame = nil
	
	for _, descendant1 in Object:GetDescendants() do
		if CollectionService:HasTag(descendant1, "data-testid=slot-row") then
			Frame = descendant1
			break
		end
	end
	assert(Frame, "the slot row is on screen")
	
	return math.max(ScrollingFrame.AbsolutePosition.Y, Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y), ScrollingFrame.AbsolutePosition.Y + ScrollingFrame.AbsoluteWindowSize.Y
end

local _ = function(Object, Frame: Frame, p8)
	-- upvalues: CollectionService (copy)
	local Object1 = nil
	
	for _, descendant in Object:GetDescendants() do
		if CollectionService:HasTag(descendant, "data-testid=InventoryGridView") then
			Object1 = descendant
			break
		end
	end
	assert(Object1, "the grid is on screen")
	local ScrollingFrame = Object1:FindFirstChildWhichIsA("ScrollingFrame", true)
	assert(ScrollingFrame, "the grid scrolls")
	local Frame1 = nil
	
	for _, descendant1 in Object:GetDescendants() do
		if CollectionService:HasTag(descendant1, "data-testid=slot-row") then
			Frame1 = descendant1
			break
		end
	end
	assert(Frame1, "the slot row is on screen")
	local Largest = math.max(ScrollingFrame.AbsolutePosition.Y, Frame1.AbsolutePosition.Y + Frame1.AbsoluteSize.Y)
	local NewY = ScrollingFrame.AbsolutePosition.Y + ScrollingFrame.AbsoluteWindowSize.Y
	local Y = Frame.AbsolutePosition.Y
	local NewY1 = Y + Frame.AbsoluteSize.Y
	
	if Y < Largest - 1 or NewY + 1 < NewY1 then
		error(`{p8} spans {Y}..{NewY1}, outside the visible band {Largest}..{NewY}`)
	end
end

return {
	EDGE_TOLERANCE = 1,
	PAGE_SIZE = 20,
	PAGE_COUNT = 3,
	loadModules = function()
		-- upvalues: config (copy)
		return config
	end,
	renderPage = function(p9, TileShape, p10)
		-- upvalues: Jest (copy), Slots (copy), Page (copy)
		local React = p9.React
		local FnResult = Jest.fn()
		local v1 = 0
		local v2 = nil
		
		return {
			container = p9.OnScreenRender.render(React.createElement(p9.MockProviders, {}, React.createElement(p9.ItemSlotsLayout, {
				testId = "slot-row",
				slots = Slots,
				activeSlotIds = {},
				onSlotActivated = function() end
			}, {
				Page = React.createElement(Page, {
					tileShape = TileShape,
					maxPages = p10 or 3,
					onEndReached = FnResult,
					reportState = function(Count, UseContextResult)
						-- upvalues: v1 (ref), v2 (ref)
						v1 = Count
						v2 = UseContextResult
					end
				})
			})), 1000, 600).container,
			onEndReached = FnResult,
			getItemCount = function()
				-- upvalues: v1 (ref)
				return v1
			end,
			getLayoutContext = function()
				-- upvalues: v2 (ref)
				return v2
			end
		}
	end,
	walk = function(p9, p10, p11, p12, Callback: (any) -> ())
		-- upvalues: findCard (copy), settle (copy), GuiService (copy), CollectionService (copy)
		local v1: number = if p11 <= p12 then 1 else -1
		local Object = nil
		local Frame = nil
		for i = p11, p12, v1 do
			local Card = findCard(p10.container, i)
			
			if Card == nil then
				settle(p9, 10)
				Card = findCard(p10.container, i)
			end
			if Card == nil then
				error(`card {i} was never rendered (items loaded: {p10.getItemCount()})`)
			end
			p9.ReactTestingLibrary.act(function()
				-- upvalues: GuiService (upval), Card (copy)
				GuiService.SelectedCoreObject = Card
			end)
			settle(p9)
			local Container = p10.container
			local CardName: string = `card {i}`
			Object = nil
			
			for _, descendant in Container:GetDescendants() do
				if CollectionService:HasTag(descendant, "data-testid=InventoryGridView") then
					Object = descendant
					break
				end
			end
			assert(Object, "the grid is on screen")
			local ScrollingFrame = Object:FindFirstChildWhichIsA("ScrollingFrame", true)
			assert(ScrollingFrame, "the grid scrolls")
			Frame = nil
			
			for _, descendant1 in Container:GetDescendants() do
				if CollectionService:HasTag(descendant1, "data-testid=slot-row") then
					Frame = descendant1
					break
				end
			end
			assert(Frame, "the slot row is on screen")
			local Largest = math.max(ScrollingFrame.AbsolutePosition.Y, Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y)
			local NewY = ScrollingFrame.AbsolutePosition.Y + ScrollingFrame.AbsoluteWindowSize.Y
			local Y = Card.AbsolutePosition.Y
			local NewY1 = Y + Card.AbsoluteSize.Y
			
			if Y < Largest - 1 or NewY + 1 < NewY1 then
				error(`{CardName} spans {Y}..{NewY1}, outside the visible band {Largest}..{NewY}`)
			end
			if Callback then
				Callback(i)
			end
		end
	end,
	settle = settle,
	selectObject = function(p13, Frame: Frame)
		-- upvalues: GuiService (copy), settle (copy)
		p13.ReactTestingLibrary.act(function()
			-- upvalues: GuiService (upval), Frame (copy)
			GuiService.SelectedCoreObject = Frame
		end)
		settle(p13)
	end,
	findCard = findCard,
	findSlotCard = function(Object, ChildName)
		-- upvalues: CollectionService (copy)
		local Object1 = nil
		
		for _, descendant in Object:GetDescendants() do
			if CollectionService:HasTag(descendant, "data-testid=slot-row") then
				Object1 = descendant
				break
			end
		end
		assert(Object1, "the slot row is on screen")
		local ChildName1 = Object1:FindFirstChild(ChildName, true)
		
		if not ChildName1 then
			return nil
		end
		if ChildName1:IsA("GuiObject") and ChildName1.Selectable then
			return ChildName1
		end
		for _, Gui in ChildName1:GetDescendants() do
			if Gui:IsA("GuiObject") and Gui.Selectable then
				return Gui
			end
		end
		return nil
	end,
	getGridScrollingFrame = function(Object)
		-- upvalues: CollectionService (copy)
		local Object1 = nil
		
		for _, descendant in Object:GetDescendants() do
			if CollectionService:HasTag(descendant, "data-testid=InventoryGridView") then
				Object1 = descendant
				break
			end
		end
		assert(Object1, "the grid is on screen")
		local ScrollingFrame = Object1:FindFirstChildWhichIsA("ScrollingFrame", true)
		assert(ScrollingFrame, "the grid scrolls")
		
		return ScrollingFrame
	end,
	getSlotRow = function(Object)
		-- upvalues: CollectionService (copy)
		local v2 = nil
		
		for _, descendant in Object:GetDescendants() do
			if CollectionService:HasTag(descendant, "data-testid=slot-row") then
				v2 = descendant
				break
			end
		end
		assert(v2, "the slot row is on screen")
		
		return v2
	end,
	expectSlotRowShown = function(Object)
		-- upvalues: CollectionService (copy), ExpectFunction (copy)
		local Frame = nil
		
		for _, descendant in Object:GetDescendants() do
			if CollectionService:HasTag(descendant, "data-testid=slot-row") then
				Frame = descendant
				break
			end
		end
		assert(Frame, "the slot row is on screen")
		ExpectFunction(Frame.Position.Y.Offset).toBe(0)
		ExpectFunction(Frame.AbsoluteSize.Y > 0).toBe(true)
	end
}