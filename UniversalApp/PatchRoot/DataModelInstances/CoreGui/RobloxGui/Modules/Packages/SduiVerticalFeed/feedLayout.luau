return table.freeze({
	selectionOrderBase = -1000,
	feedSpacing = function(p1, p2)
		return {
			gapBetweenFeedItems = p1.gapBetweenFeedItems or p2.Gap.Large,
			samePoolFeedItemGap = p1.samePoolFeedItemGap or p2.Gap.Large,
			gapAfterFirstFeedItem = p1.gapAfterFirstFeedItem
		}
	end,
	selectionBehaviors = function(p1, p2)
		local SelectionBehaviorLeft = p1.selectionBehaviorLeft
		
		if SelectionBehaviorLeft == nil then
			SelectionBehaviorLeft = if p2 == "rail" then Enum.SelectionBehavior.Escape else Enum.SelectionBehavior.Stop
		end
		return SelectionBehaviorLeft, p1.selectionBehaviorRight or Enum.SelectionBehavior.Stop
	end,
	stickyGapOf = function(p1, p2: number, p3)
		return if p1 and p2 ~= nil and p2 > 0 then math.max(p2, p3 or 0) else nil
	end,
	topMarginOf = function(p1, p2: number, p3)
		return if p1 or p2 == nil or p2 <= 0 then nil else math.max(p2, p3 or 0)
	end,
	topInsetOf = function(p1, p2: number, p3: number, p4)
		local Largest = if p1 and p2 ~= nil and p2 > 0 then math.max(p2, p4 or 0) else nil
		
		if not Largest then
			if not p1 and p3 ~= nil and p3 > 0 then
				return (math.max(p3, p4 or 0))
			end
			Largest = nil
		end
		return Largest
	end
})