local Parent = script:FindFirstAncestor("CollectionViewsDev").Parent.Parent
local WaitForLayoutModule = require(Parent.Dev.LayoutCoreDev.waitForLayout)
local ItemListOfModule = require(Parent.CollectionViews.itemListOf)
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local FoundationModule = require(Parent.Foundation)
local CreateViewModelParentModule = require(Parent.PageRuntime.createViewModelParent)
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local SignalsModule = require(Parent.Signals)
local RunService = game:GetService("RunService")
local Frozen = table.freeze({
	name = "PagedCarouselItem",
	viewModel = function(_)
		return {}
	end
})

local function pageCarousel(Callback: (any) -> (), ViewModel, Callback1, p1: number)
	-- upvalues: RunService (copy)
	local Current = ViewModel.scrollerRef().current
	local X = ViewModel.itemSize(false)(false).X
	local v1 = ViewModel.gutter(false)(false)
	local NewX = X + v1
	local X1 = Current.AbsolutePosition.X
	local Floored = math.floor((Current.AbsoluteWindowSize.X + v1) / NewX)
	local List = {}
	
	local function check(SettledName)
		-- upvalues: Current (copy), p1 (copy), X1 (copy), NewX (copy), Callback1 (copy), X (copy), List (copy)
		local X2: number = Current.AbsolutePosition.X
		local NewX1 = X2 + Current.AbsoluteWindowSize.X
		
		for i = 1, p1 do
			local NewX2 = X1 - Current.CanvasPosition.X + (i - 1) * NewX
			local CallbackResult = Callback1(i)
			
			if CallbackResult == nil and (X2 + 1 < NewX2 + X and NewX2 < NewX1 - 1) then
				table.insert(List, `{SettledName}: item {i} is shown but not mounted`)
			elseif CallbackResult ~= nil then
				local NewX3 = (CallbackResult.AbsolutePosition.X - X1 + Current.CanvasPosition.X) / NewX + 1
				
				if math.abs(NewX3 - i) > 0.25 then
					table.insert(List, `{SettledName}: item {i} drawn at slot {math.floor(NewX3 + 0.5)}`)
				end
			end
		end
	end
	
	check("mount")
	local Largest = 0
	
	for i, value in {
		"right", "right", "right", "right", "right", "left"
	} do
		Callback(function()
			-- upvalues: value (copy), ViewModel (copy)
			if value == "right" then
				ViewModel.onScrollRight()
				
				return
			else
				ViewModel.onScrollLeft()
			end
		end)
		
		if value == "right" then
			Largest = math.min(Largest + Floored, p1 - Floored)
		else
			Largest = math.max(Largest - Floored, 0)
		end
		local Smallest = math.min(Largest * NewX, Current.AbsoluteCanvasSize.X - Current.AbsoluteWindowSize.X)
		RunService.Heartbeat:Wait()
		check(`{value} {i} settled`)
		
		if math.abs(Current.CanvasPosition.X - Smallest) > 0.01 then
			table.insert(List, `{value} {i}: canvas at {Current.CanvasPosition.X}, expected {Smallest}`)
		end
	end
	return List
end

return {
	pagedCarouselProblems = function(p2, p3)
		-- upvalues: CreateViewModelParentModule (copy), CollectionCarouselModule (copy), SignalsModule (copy), ItemListOfModule (copy), Frozen (copy), TypedReactModule (copy), FoundationModule (copy), WaitForLayoutModule (copy), pageCarousel (copy)
		local config = {
			[1] = 1,
			[2] = 2,
			[3] = 3,
			[4] = 4,
			[5] = 5,
			[6] = 6,
			[7] = 7,
			[8] = 8,
			[9] = 9,
			[10] = 10,
			[11] = 11,
			[12] = 12,
			[13] = 13,
			[14] = 14,
			[15] = 15,
			[16] = 16
		}
		local ViewModelParentModule, ViewModelParentModule2 = CreateViewModelParentModule()
		local ItemInputs = p3.itemInputs or function()
			return {}
		end
		local ViewModel = ViewModelParentModule.createChild(CollectionCarouselModule.definition(), SignalsModule.createComputed(function()
			-- upvalues: ItemListOfModule (upval), config (copy), p3 (copy), Frozen (upval), ItemInputs (copy)
			return {
				columnCount = 3,
				shouldShowScrollButtonsOverride = true,
				items = ItemListOfModule(config),
				itemIdentity = function(_, p4): string
					return `item-{p4}`
				end,
				itemDefinition = p3.itemDefinition or Frozen,
				itemInputs = ItemInputs,
				getItemHeight = function(p4: number): number
					return p4 * 0.6
				end
			}
		end))(false)
		local RenderResult = p2.render(TypedReactModule.createElement(FoundationModule.FoundationProvider, nil, {
			Root = TypedReactModule.createElement("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.fromOffset(500, 400)
			}, {
				Carousel = TypedReactModule.createElement(CollectionCarouselModule.react(), { viewModel = ViewModel, renderItem = p3.renderItem })
			})
		}))
		WaitForLayoutModule(RenderResult.container)
		local UIListLayout = ViewModel.scrollerRef().current:FindFirstChildWhichIsA("UIListLayout", true)
		
		local function itemAt(LayoutOrder)
			-- upvalues: UIListLayout (copy)
			for _, Gui in UIListLayout.Parent:GetChildren() do
				if Gui:IsA("GuiObject") and Gui.LayoutOrder == LayoutOrder then
					return Gui
				end
			end
			return nil
		end
		
		local List = if itemAt(1) == nil then { "mount: no item with LayoutOrder 1 under the row" } else pageCarousel(p2.act, ViewModel, itemAt, 16)
		RenderResult.unmount()
		ViewModelParentModule2()
		
		return List
	end,
	pageCarousel = pageCarousel
}