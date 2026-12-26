-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
local AutoScrollModule = require(script.Parent.AutoScroll)
local AutoScrollTargetModule = require(ViewRecycler.Core.Enums.AutoScrollTarget)
local PaginationEdgesModule = require(script.Parent.PaginationEdges)
local ReachedThresholdModule = require(script.Parent.ReachedThreshold)
local ScrollAlignmentModule = require(ViewRecycler.Core.Enums.ScrollAlignment)
local _ = require(ViewRecycler.Core.Types)
local InitialScrollPositionModule = require(script.Parent.InitialScrollPosition)

local function validate(p1) --[[ Line: 43 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: AutoScrollModule (copy), ReachedThresholdModule (copy)
	AutoScrollModule.validate(p1.autoScrollOnChange)
	
	if p1.autoScrollThreshold ~= nil then
		ReachedThresholdModule.validate(p1.autoScrollThreshold, "Virtualizer: autoScrollThreshold")
	end
	if p1.startReachedThreshold ~= nil then
		ReachedThresholdModule.validate(p1.startReachedThreshold, "Virtualizer: startReachedThreshold")
	end
end

return function(p1)
	-- upvalues: AutoScrollModule (copy), ReachedThresholdModule (copy), InitialScrollPositionModule (copy), PaginationEdgesModule (copy), ScrollAlignmentModule (copy), AutoScrollTargetModule (copy), validate (copy)
	validate(p1)
	local v1 = p1
	local InitialScrollPositionModuleResult = InitialScrollPositionModule()
	local NewAutoScroll = AutoScrollModule.create()
	local NewPaginationEdges = PaginationEdgesModule.create()
	
	local function settleInitialEnd(OnDataSourceChangeResult, ItemCount: number) --[[ Line: 62 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: v1 (ref), ScrollAlignmentModule (upval), NewAutoScroll (copy), AutoScrollTargetModule (upval)
		if OnDataSourceChangeResult ~= nil and ItemCount > 0 and v1.initialScrollAlignment == ScrollAlignmentModule.End then
			NewAutoScroll.settleAt(AutoScrollTargetModule.End)
		end
		return OnDataSourceChangeResult
	end
	
	local function followThreshold(ViewportLength)
		-- upvalues: ReachedThresholdModule (upval), v1 (ref)
		return ReachedThresholdModule.resolve(v1.autoScrollThreshold, ViewportLength, 1)
	end
	
	return {
		configure = function(p2)
			-- upvalues: AutoScrollModule (upval), ReachedThresholdModule (upval), v1 (ref), validate (upval)
			validate(p2)
			v1 = p2
		end,
		contentLengthChanged = function(p2)
			-- upvalues: NewAutoScroll (copy)
			return NewAutoScroll.getSettleOffset(p2.contentLength, p2.viewportLength)
		end,
		dataChanged = function(p2, p3)
			-- upvalues: InitialScrollPositionModuleResult (copy), v1 (ref), NewAutoScroll (copy), AutoScrollModule (upval), followThreshold (copy), ScrollAlignmentModule (upval), AutoScrollTargetModule (upval), settleInitialEnd (copy)
			local OnDataSourceChangeResult = InitialScrollPositionModuleResult.onDataSourceChange(p2.itemCount, v1.initialScrollAlignment, p2.getScrollOffsetForItem)
			local OnDataSourceChangedResult = NewAutoScroll.onDataSourceChanged(AutoScrollModule.resolveTarget(v1.autoScrollOnChange, p3, followThreshold(p3.viewportLength)))
			
			if OnDataSourceChangedResult ~= false then
				return AutoScrollModule.getTargetOffset(OnDataSourceChangedResult, p2.scrollState.contentLength, p2.scrollState.viewportLength)
			end
			local ItemCount: number = p2.itemCount
			return settleInitialEnd(OnDataSourceChangeResult, ItemCount)
		end,
		dataReplaced = function(p2)
			-- upvalues: InitialScrollPositionModuleResult (copy), v1 (ref), ScrollAlignmentModule (upval), NewAutoScroll (copy), AutoScrollTargetModule (upval), settleInitialEnd (copy)
			local OnDataSourceReplacedResult = InitialScrollPositionModuleResult.onDataSourceReplaced(p2.itemCount, v1.initialScrollAlignment, p2.getScrollOffsetForItem)
			local ItemCount: number = p2.itemCount
			return settleInitialEnd(OnDataSourceReplacedResult, ItemCount)
		end,
		viewportChanged = function(p2)
			-- upvalues: InitialScrollPositionModuleResult (copy), v1 (ref), ScrollAlignmentModule (upval), NewAutoScroll (copy), AutoScrollTargetModule (upval), settleInitialEnd (copy)
			local ScrollState = p2.scrollState
			
			if p2.itemCount == 0 or ScrollState.contentLength > 0 then
				local OnViewportChangedResult = InitialScrollPositionModuleResult.onViewportChanged(p2.itemCount, v1.initialScrollAlignment, p2.getScrollOffsetForItem)
				local ItemCount: number = p2.itemCount
				if settleInitialEnd(OnViewportChangedResult, ItemCount) == nil then
					return NewAutoScroll.getSettleOffset(ScrollState.contentLength, ScrollState.viewportLength)
				else
					return OnViewportChangedResult
				end
			else
				return nil
			end
		end,
		observe = function(p2)
			-- upvalues: NewAutoScroll (copy), ReachedThresholdModule (upval), v1 (ref), AutoScrollModule (upval)
			NewAutoScroll.onScrollOffsetChanged(p2, ReachedThresholdModule.resolve(v1.autoScrollThreshold, p2.viewportLength, 1), AutoScrollModule.followedEdge(v1.autoScrollOnChange))
		end,
		pin = NewAutoScroll.pin,
		checkEdges = function(p2, p3: number, RearmAfterStructureChange)
			-- upvalues: v1 (ref), NewPaginationEdges (copy), ReachedThresholdModule (upval)
			if not v1.startReachedEnabled and not v1.endReachedEnabled then
				return false, false
			end
			local ViewportLength: number = p2.viewportLength
			
			if ViewportLength <= 0 or p3 > 0 and p2.contentLength == 0 then
				return false, false
			else
				local CheckResult = NewPaginationEdges.check({
					scrollOffset = p2.scrollOffset,
					viewportLength = ViewportLength,
					contentLength = p2.contentLength,
					startThreshold = ReachedThresholdModule.resolve(v1.startReachedThreshold, ViewportLength, 0),
					atEnd = p2.atEnd,
					canReachStart = v1.startReachedEnabled,
					canReachEnd = v1.endReachedEnabled,
					rearmAfterStructureChange = RearmAfterStructureChange
				})
				
				return CheckResult.startReached, CheckResult.endReached
			end
		end,
		reachesEdges = function()
			-- upvalues: v1 (ref)
			return v1.startReachedEnabled or v1.endReachedEnabled
		end
	}
end