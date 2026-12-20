local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetFocusManagerFunction = require(Parent.AppFocus.createFocusManager).getFocusManager
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local SignalsModule = require(Parent.Signals)
local TraversalModule = require(Parent.AppFocus.traversal)
local ShowMoreClickEventFunction = require(Parent.DiscoveryAnalytics.Events.showMoreClickEvent).showMoreClickEvent
local GuiService = game:GetService("GuiService")

local function _(p1, p2: number, p3: number): number?
	if p2 <= 0 then
		return nil
	end
	local Ceiled = math.ceil(p1 / p2)
	
	if p3 ~= nil and p3 > 0 then
		Ceiled = math.min(Ceiled, p3)
	end
	return Ceiled
end

return table.freeze({
	name = "CollectionGridReveal",
	transparent = true,
	viewModel = function(p1)
		-- upvalues: Parent (copy), SignalsModule (copy), GetFocusManagerFunction (copy), TraversalModule (copy), FindAnalyticsFieldInAncestorsModule (copy), GuiService (copy), ShowMoreClickEventFunction (copy)
		local ChildNodeFunction = require(Parent.SduiRenderer.createSduiNode).childNode
		local PeekInputsResult = p1.peekInputs()
		local Sources = PeekInputsResult.sources
		local Rows = PeekInputsResult.rows
		local GridContext = PeekInputsResult.gridContext
		
		local function _(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).sduiContext
		end
		
		local _ = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).analyticsContext
		end
		
		local _ = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).maxNumRows
		end
		
		local _ = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).initialFeedVisibleRows
		end
		
		local _ = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).visibleRowsPerReveal
		end
		
		local _ = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).startRow
		end
		
		local _ = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).revealRowsComponent
		end
		
		local _ = function(p2)
			-- upvalues: GridContext (copy)
			return GridContext.inputs(p2).entryLayout
		end
		
		local RevealConfiguredFunction = Rows.revealConfigured
		local HasRevealRowsConfigFunction = Rows.hasRevealRowsConfig
		local IsFeedThresholdInvalidFunction = Rows.isFeedThresholdInvalid
		local RevealRowsFunction = Rows.revealRows
		
		local _ = function(p2): number?
			-- upvalues: Sources (copy), GridContext (copy)
			local ItemCountResult = Sources.itemCount(p2)
			local ItemsPerRowResult: number = Sources.itemsPerRow(p2)
			local MaxNumRows: number = GridContext.inputs(p2).maxNumRows
			
			if ItemsPerRowResult <= 0 then
				return nil
			end
			local Ceiled = math.ceil(ItemCountResult / ItemsPerRowResult)
			
			if MaxNumRows ~= nil and MaxNumRows > 0 then
				Ceiled = math.min(Ceiled, MaxNumRows)
			end
			return Ceiled
		end
		
		local _ = function(p2): boolean
			-- upvalues: RevealRowsFunction (copy), Sources (copy), GridContext (copy)
			local v1 = false
			
			if RevealRowsFunction(p2) ~= nil then
				local ItemCountResult = Sources.itemCount(p2)
				local ItemsPerRowResult: number = Sources.itemsPerRow(p2)
				local MaxNumRows: number = GridContext.inputs(p2).maxNumRows
				local v2 = nil
				
				if ItemsPerRowResult <= 0 then
					v2 = nil
				else
					local Ceiled = math.ceil(ItemCountResult / ItemsPerRowResult)
					
					if MaxNumRows ~= nil and MaxNumRows > 0 then
						Ceiled = math.min(Ceiled, MaxNumRows)
					end
					v2 = Ceiled
				end
				v1 = v2 ~= nil
			end
			return v1
		end
		
		local _ = function(p2)
			-- upvalues: Sources (copy), RevealRowsFunction (copy), GridContext (copy)
			local GridResult = Sources.grid(p2)
			local v1 = false
			
			if RevealRowsFunction(p2) ~= nil then
				local ItemCountResult = Sources.itemCount(p2)
				local ItemsPerRowResult: number = Sources.itemsPerRow(p2)
				local MaxNumRows: number = GridContext.inputs(p2).maxNumRows
				local v2 = nil
				
				if ItemsPerRowResult <= 0 then
					v2 = nil
				else
					local Ceiled = math.ceil(ItemCountResult / ItemsPerRowResult)
					
					if MaxNumRows ~= nil and MaxNumRows > 0 then
						Ceiled = math.min(Ceiled, MaxNumRows)
					end
					v2 = Ceiled
				end
				v1 = v2 ~= nil
			end
			return if v1 and GridResult then GridResult.shownRowCount(p2) else nil
		end
		
		local Computed = SignalsModule.createComputed(function(p2)
			-- upvalues: Sources (copy), RevealRowsFunction (copy), GridContext (copy)
			local GridResult = Sources.grid(p2)
			local v1 = false
			
			if RevealRowsFunction(p2) ~= nil then
				local ItemCountResult = Sources.itemCount(p2)
				local ItemsPerRowResult: number = Sources.itemsPerRow(p2)
				local MaxNumRows: number = GridContext.inputs(p2).maxNumRows
				local v2 = nil
				
				if ItemsPerRowResult <= 0 then
					v2 = nil
				else
					local Ceiled = math.ceil(ItemCountResult / ItemsPerRowResult)
					
					if MaxNumRows ~= nil and MaxNumRows > 0 then
						Ceiled = math.min(Ceiled, MaxNumRows)
					end
					v2 = Ceiled
				end
				v1 = v2 ~= nil
			end
			return v1 and (GridResult ~= nil and GridResult.hasMoreRows(p2))
		end)
		
		local _ = function(p2)
			-- upvalues: Computed (copy), Sources (copy), RevealRowsFunction (copy), GridContext (copy)
			if not Computed(p2) then
				return nil
			end
			local GridResult = Sources.grid(p2)
			local v1 = false
			
			if RevealRowsFunction(p2) ~= nil then
				local ItemCountResult = Sources.itemCount(p2)
				local ItemsPerRowResult: number = Sources.itemsPerRow(p2)
				local MaxNumRows: number = GridContext.inputs(p2).maxNumRows
				local v2 = nil
				
				if ItemsPerRowResult <= 0 then
					v2 = nil
				else
					local Ceiled = math.ceil(ItemCountResult / ItemsPerRowResult)
					
					if MaxNumRows ~= nil and MaxNumRows > 0 then
						Ceiled = math.min(Ceiled, MaxNumRows)
					end
					v2 = Ceiled
				end
				v1 = v2 ~= nil
			end
			return if v1 and GridResult then GridResult.shownRowCount(p2) else nil
		end
		
		local _ = function()
			-- upvalues: GetFocusManagerFunction (upval)
			return GetFocusManagerFunction().service
		end
		
		local function noTargets()
			return {}
		end
		
		p1.whileAttached(function(p2)
			-- upvalues: RevealConfiguredFunction (copy), HasRevealRowsConfigFunction (copy), IsFeedThresholdInvalidFunction (copy), GridContext (copy), Parent (upval), Sources (copy), Computed (copy), RevealRowsFunction (copy), GetFocusManagerFunction (upval), TraversalModule (upval), noTargets (copy)
			p2.effectOnChange(function(p3)
				-- upvalues: RevealConfiguredFunction (upval), HasRevealRowsConfigFunction (upval), IsFeedThresholdInvalidFunction (upval), GridContext (upval)
				if RevealConfiguredFunction(p3) and (HasRevealRowsConfigFunction(p3) and IsFeedThresholdInvalidFunction(p3)) then
					return true, GridContext.inputs(p3).initialFeedVisibleRows, GridContext.inputs(p3).startRow
				else
					return false, nil, nil
				end
			end, function(p3, InitialFeedVisibleRows, StartRow)
				-- upvalues: Parent (upval)
				if p3 then
					require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError("SduiCollectionGridRevealRowsInvalidFeedThreshold", "Unable to reveal CollectionGrid rows because the grid starts after the feed threshold", {
						initialFeedVisibleRows = InitialFeedVisibleRows,
						startRow = StartRow
					})
				end
				return nil
			end)
			p2.effectOnChange(function(p3)
				-- upvalues: RevealConfiguredFunction (upval), Sources (upval), Computed (upval), RevealRowsFunction (upval), GridContext (upval)
				if not RevealConfiguredFunction(p3) then
					return false, nil, nil, false
				end
				local GridResult = Sources.grid(p3)
				local HasContainerFrameResult = Sources.containerFrame(p3) ~= nil or GridResult ~= nil and GridResult.hasBoundBands(p3)(p3)
				local v1 = true
				local ShownRowCountResult = nil
				
				if Computed(p3) then
					local GridResult1 = Sources.grid(p3)
					local v2 = false
					
					if RevealRowsFunction(p3) ~= nil then
						local ItemCountResult = Sources.itemCount(p3)
						local ItemsPerRowResult: number = Sources.itemsPerRow(p3)
						local MaxNumRows: number = GridContext.inputs(p3).maxNumRows
						local v3 = nil
						
						if ItemsPerRowResult <= 0 then
							v3 = nil
						else
							local Ceiled = math.ceil(ItemCountResult / ItemsPerRowResult)
							
							if MaxNumRows ~= nil and MaxNumRows > 0 then
								Ceiled = math.min(Ceiled, MaxNumRows)
							end
							v3 = Ceiled
						end
						v2 = v3 ~= nil
					end
					ShownRowCountResult = if v2 and GridResult1 then GridResult1.shownRowCount(p3) else nil
				else
					ShownRowCountResult = nil
				end
				return v1, ShownRowCountResult, GridContext.inputs(p3).entryLayout, HasContainerFrameResult
			end, function(p3, p4, p5, p6)
				if p3 and p5 ~= nil and p6 then
					p5.setOccupiedRows(p4)
				end
				return nil
			end)
			p2.effectOnChange(RevealConfiguredFunction, function(p3)
				-- upvalues: GridContext (upval)
				return if p3 then function()
					-- upvalues: GridContext (upval)
					local EntryLayout = GridContext.inputs(false).entryLayout
					
					if EntryLayout ~= nil then
						EntryLayout.setOccupiedRows(nil)
					end
				end else nil
			end)
			p2.effectOnChange(function(p3)
				-- upvalues: Sources (upval), GetFocusManagerFunction (upval), RevealConfiguredFunction (upval)
				return Sources.containerFrame(p3), GetFocusManagerFunction().service, RevealConfiguredFunction(p3)
			end, function(p3, p4, p5)
				-- upvalues: TraversalModule (upval), noTargets (upval)
				return if p5 and p3 and p4 then TraversalModule.redirectOnEntry(p4, p3, { targets = noTargets }) else nil
			end)
		end)
		
		local _ = function(p2)
			-- upvalues: FindAnalyticsFieldInAncestorsModule (upval), GridContext (copy)
			return FindAnalyticsFieldInAncestorsModule("collectionId", GridContext.inputs(p2).analyticsContext)
		end
		
		local _ = function(p2)
			-- upvalues: FindAnalyticsFieldInAncestorsModule (upval), GridContext (copy)
			return FindAnalyticsFieldInAncestorsModule("collectionPosition", GridContext.inputs(p2).analyticsContext)
		end
		
		local function onActivated()
			-- upvalues: Parent (upval), GridContext (copy), Sources (copy), RevealRowsFunction (copy), GuiService (upval), FindAnalyticsFieldInAncestorsModule (upval), ShowMoreClickEventFunction (upval)
			local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
			local VisibleRowsPerReveal = GridContext.inputs(false).visibleRowsPerReveal
			local GridResult = Sources.grid(false)
			local v1 = false
			
			if RevealRowsFunction(false) ~= nil then
				local ItemCountResult = Sources.itemCount(false)
				local ItemsPerRowResult: number = Sources.itemsPerRow(false)
				local MaxNumRows: number = GridContext.inputs(false).maxNumRows
				local v2 = nil
				
				if ItemsPerRowResult <= 0 then
					v2 = nil
				else
					local Ceiled = math.ceil(ItemCountResult / ItemsPerRowResult)
					
					if MaxNumRows ~= nil and MaxNumRows > 0 then
						Ceiled = math.min(Ceiled, MaxNumRows)
					end
					v2 = Ceiled
				end
				v1 = v2 ~= nil
			end
			local ShownRowCountResult = if v1 and GridResult then GridResult.shownRowCount(false) else nil
			local ItemCountResult1 = Sources.itemCount(false)
			local ItemsPerRowResult1: number = Sources.itemsPerRow(false)
			local MaxNumRows1: number = GridContext.inputs(false).maxNumRows
			local TotalNumberOfRows = nil
			
			if ItemsPerRowResult1 <= 0 then
				TotalNumberOfRows = nil
			else
				local Ceiled = math.ceil(ItemCountResult1 / ItemsPerRowResult1)
				
				if MaxNumRows1 ~= nil and MaxNumRows1 > 0 then
					Ceiled = math.min(Ceiled, MaxNumRows1)
				end
				TotalNumberOfRows = Ceiled
			end
			if ShownRowCountResult == nil or TotalNumberOfRows == nil or VisibleRowsPerReveal == nil then return end
			local GridResult1 = Sources.grid(false)
			
			if GridResult1 == nil then return end
			local OnRevealMoreResult = GridResult1.onRevealMore(GuiService.SelectedCoreObject ~= nil)
			local New = if OnRevealMoreResult then OnRevealMoreResult.new else ShownRowCountResult
			local CollectionId = FindAnalyticsFieldInAncestorsModule("collectionId", GridContext.inputs(false).analyticsContext)
			local CollectionPosition = FindAnalyticsFieldInAncestorsModule("collectionPosition", GridContext.inputs(false).analyticsContext)
			local SduiContext = GridContext.inputs(false).sduiContext
			
			if typeof(CollectionId) == "string" and typeof(CollectionPosition) == "number" then
				ShowMoreClickEventFunction(SduiContext.appPage or (SduiContext.routeName or ""), {
					topicId = CollectionId,
					sortIndex = CollectionPosition,
					previousVisibleRows = ShownRowCountResult,
					newVisibleRows = New,
					visibleRowsPerReveal = VisibleRowsPerReveal,
					totalNumberOfRows = TotalNumberOfRows
				})
				
				return
			else
				DiscoveryEventErrorAnalyticsModule.reportError("SduiCollectionGridRevealRowsMissingAnalytics", "Revealed CollectionGrid rows without valid collection analytics", { topicId = CollectionId, sortIndex = CollectionPosition })
			end
		end
		
		return {
			revealMoreButton = ChildNodeFunction(p1, (SignalsModule.createComputed(function(p2)
				-- upvalues: GridContext (copy), Computed (copy), onActivated (copy)
				local RevealRowsComponent = GridContext.inputs(p2).revealRowsComponent
				
				return if RevealRowsComponent == nil or not Computed(p2) then nil else {
					debugName = "SduiCollectionGridRevealRows.RevealRowsComponent",
					config = RevealRowsComponent,
					sduiContext = GridContext.inputs(p2).sduiContext,
					extraLocalProps = { layoutOrder = 2, zIndex = 1, onActivated = onActivated }
				}
			end)))
		}
	end
})