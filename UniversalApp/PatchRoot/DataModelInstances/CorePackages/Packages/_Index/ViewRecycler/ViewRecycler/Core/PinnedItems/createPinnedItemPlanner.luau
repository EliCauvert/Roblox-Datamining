-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecycler").Flags).FFlagViewRecyclerReact084
local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local _ = require(ViewRecycler.Core.Virtualizer.ItemSequence)
local _ = require(ViewRecycler.Core.Layout)
local PlacementTypesModule = require(ViewRecycler.Core.Placement.PlacementTypes)
local ShallowTableModule = require(ViewRecycler.Internal.ShallowTable)
local _ = require(ViewRecycler.Core.Types)
local BuildPlacementPlanModule = require(ViewRecycler.Core.PinnedItems.buildPlacementPlan)
local StickyIndexResolverModule = require(ViewRecycler.Core.PinnedItems.StickyIndexResolver)
local Frozen = table.freeze({ "key" })

local function sameItem(Item, Item1) --[[ Line: 57 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ShallowTableModule (copy), Frozen (copy)
	return Item == Item1 or Item ~= nil and (Item1 ~= nil and ShallowTableModule.containsEqual(Item, Item1, Frozen))
end

local Callback: ((any) -> any)? = nil
local Callback1: ((any) -> any)? = nil

if FFlagViewRecyclerReact084 then
	Callback = function(PinnedEndItem)
		local EstimatedLength = if PinnedEndItem == nil then nil else PinnedEndItem.estimatedLength
		
		if EstimatedLength == nil then
			return 0
		else
			assert(EstimatedLength >= 0 and EstimatedLength < math.huge, "PinnedItems: estimated length must be finite and non-negative")
			
			return EstimatedLength
		end
	end
	
	Callback1 = function(p1)
		-- upvalues: Callback (ref)
		return if p1.item == nil then 0 else p1.measuredLength or Callback(p1.item)
	end
end
return function(p1, Options)
	-- upvalues: StickyIndexResolverModule (copy), FFlagViewRecyclerReact084 (copy), Callback (ref), ShallowTableModule (copy), Frozen (copy), Callback1 (ref), BuildPlacementPlanModule (copy), PlacementTypesModule (copy), sameItem (copy)
	local Options1 = Options
	local StickyIndexResolverModuleResult = StickyIndexResolverModule(p1, Options1.isItemStickyKey)
	
	if FFlagViewRecyclerReact084 then
		Callback(Options1.pinnedStartItem)
		Callback(Options1.pinnedEndItem)
	end
	local Data = {
		revision = 1,
		item = Options1.pinnedStartItem,
		measuredLength = if FFlagViewRecyclerReact084 then nil else nil,
		length = if FFlagViewRecyclerReact084 then nil else 0
	}
	local Data1 = {
		revision = 1,
		item = Options1.pinnedEndItem,
		measuredLength = if FFlagViewRecyclerReact084 then nil else nil,
		length = if FFlagViewRecyclerReact084 then nil else 0
	}
	
	local function setItem(p2, Item): boolean --[[ Line: 101 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: ShallowTableModule (upval), Frozen (upval), FFlagViewRecyclerReact084 (upval), Callback1 (upval), sameItem (upval)
		local Item1 = p2.item
		
		if sameItem(Item1, Item) then
			local v1 = nil
			
			if FFlagViewRecyclerReact084 then
				v1 = Callback1(p2)
				p2.item = Item
			end
			return if FFlagViewRecyclerReact084 then Callback1(p2) ~= v1 else false
		else
			p2.item = Item
			p2.revision += 1
			
			if FFlagViewRecyclerReact084 then
				p2.measuredLength = nil
			else
				p2.length = 0
			end
			return true
		end
	end
	
	local function getContentInsets()
		-- upvalues: FFlagViewRecyclerReact084 (upval), Callback1 (upval), Data (copy), Data1 (copy)
		return {
			start = if FFlagViewRecyclerReact084 then Callback1(Data) elseif Data.item == nil then 0 else Data.length,
			finish = if FFlagViewRecyclerReact084 then Callback1(Data1) elseif Data1.item == nil then 0 else Data1.length
		}
	end
	
	local function resolvedItem(p2, Position) --[[ Line: 132 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: FFlagViewRecyclerReact084 (upval), Callback1 (upval)
		local Item = p2.item
		
		return if Item == nil then nil else {
			key = Item.key,
			revision = p2.revision,
			length = if FFlagViewRecyclerReact084 then Callback1(p2) else p2.length,
			position = Position
		}
	end
	
	return {
		getContentInsets = getContentInsets,
		update = function(p2)
			-- upvalues: StickyIndexResolverModuleResult (copy), FFlagViewRecyclerReact084 (upval), Callback1 (upval), Data (copy), BuildPlacementPlanModule (upval), PlacementTypesModule (upval), Data1 (copy), resolvedItem (copy)
			StickyIndexResolverModuleResult.setItemSequence(p2.itemSequence)
			local CallbackResult = nil
			CallbackResult = if FFlagViewRecyclerReact084 then Callback1(Data) elseif Data.item == nil then 0 else Data.length
			local ResolveActiveResult, ResolveActiveResult2 = StickyIndexResolverModuleResult.resolveActive(function(p3): boolean
				-- upvalues: p2 (copy), CallbackResult (ref)
				return p2.layout.getItemLayout(p3).startOffset + p2.contentStartOffset - p2.scrollOffset < CallbackResult
			end)
			local Start = PlacementTypesModule.PinnedPosition.Start
			local ResolvedItemResult = resolvedItem(Data, Start)
			local Finish = PlacementTypesModule.PinnedPosition.Finish
			
			return BuildPlacementPlanModule({
				itemSequence = p2.itemSequence,
				layout = p2.layout,
				activeStickyIndex = ResolveActiveResult,
				nextStickyIndex = ResolveActiveResult2,
				scrollOffset = p2.scrollOffset,
				viewportLength = p2.viewportLength,
				contentStartOffset = p2.contentStartOffset,
				pinnedStartItem = ResolvedItemResult,
				pinnedEndItem = resolvedItem(Data1, Finish)
			})
		end,
		applyDataSourceChange = function(p2)
			-- upvalues: StickyIndexResolverModuleResult (copy)
			StickyIndexResolverModuleResult.applyDataSourceChange(p2)
		end,
		updatePinnedMeasurement = function(Start, Key, Revision, Length: number)
			-- upvalues: PlacementTypesModule (upval), Data (copy), Data1 (copy), FFlagViewRecyclerReact084 (upval), Callback1 (upval), getContentInsets (copy)
			assert(Length >= 0 and Length < math.huge, "PinnedItems: measured length must be finite and non-negative")
			local Data2 = if Start == PlacementTypesModule.PinnedPosition.Start then Data else Data1
			local Item = Data2.item
			
			if (if FFlagViewRecyclerReact084 then Item == nil else Item == nil or Item.key ~= Key) or (if FFlagViewRecyclerReact084 then Item.key else Data2.revision) ~= (if FFlagViewRecyclerReact084 then Key else Revision) or (if FFlagViewRecyclerReact084 then Data2.revision ~= Revision else Data2.length == Length) then
				if FFlagViewRecyclerReact084 then
					return nil, false
				else
					return nil
				end
			elseif not FFlagViewRecyclerReact084 then
				Data2.length = Length
				
				return (getContentInsets())
			else
				Data2.measuredLength = Length
				
				if Length == Callback1(Data2) then
					return nil, true
				else
					return getContentInsets(), true
				end
			end
		end,
		setOptions = function(Value)
			-- upvalues: FFlagViewRecyclerReact084 (upval), Callback (upval), Options1 (ref), StickyIndexResolverModuleResult (copy), Data (copy), ShallowTableModule (upval), Frozen (upval), Callback1 (upval), Data1 (copy), setItem (copy)
			if FFlagViewRecyclerReact084 then
				Callback(Value.pinnedStartItem)
				Callback(Value.pinnedEndItem)
			end
			Options1 = Value
			local SetPredicateResult = StickyIndexResolverModuleResult.setPredicate(Value.isItemStickyKey)
			local PinnedStartItem = Value.pinnedStartItem
			local SetItemResult: boolean = setItem(Data, PinnedStartItem)
			local SetItemResult1 = SetItemResult or SetPredicateResult
			local PinnedEndItem = Value.pinnedEndItem
			local SetItemResult2: boolean = setItem(Data1, PinnedEndItem)
			return SetItemResult2 or SetItemResult1
		end,
		setItemSequence = StickyIndexResolverModuleResult.setItemSequence,
		destroy = function() end
	}
end