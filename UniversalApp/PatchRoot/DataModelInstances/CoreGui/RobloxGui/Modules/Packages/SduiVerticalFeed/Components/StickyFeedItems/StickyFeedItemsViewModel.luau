local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local SignalsModule = require(Parent.Signals)
local BuildFeedItemsModule = require(Parent.SduiVerticalFeed.buildFeedItems)
local CreateFeedRowsModule = require(Components.Parent.createFeedRows)

return function(p1)
	-- upvalues: SignalsModule (copy), BuildFeedItemsModule (copy), CreateFeedRowsModule (copy)
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: p1 (copy), BuildFeedItemsModule (upval)
		local Props = p1.inputs(p2).getProps(p2)
		
		if Props == nil then
			return nil
		else
			local FeedItemsModule = BuildFeedItemsModule({
				componentType = "StickyHeader",
				configs = Props.stickyItems,
				sduiContext = Props.sduiContext,
				debugName = Props.debugName or "StickyHeader",
				extraLocalProps = Props.extraLocalProps,
				impressionsTag = Props.impressionsTag,
				selectionBehaviorLeft = Props.selectionBehaviorLeft,
				selectionBehaviorRight = Props.selectionBehaviorRight
			})
			
			return if #FeedItemsModule == 0 then nil else FeedItemsModule
		end
	end)
	local FeedRowsModule = CreateFeedRowsModule(p1, Computed, function(p2)
		-- upvalues: p1 (copy)
		local Props = p1.inputs(p2).getProps(p2)
		assert(Props ~= nil, "sticky items exist only while the feed gives props")
		
		return Props.sduiContext
	end, function()
		return nil
	end)
	
	return {
		header = function(p2)
			-- upvalues: p1 (copy), Computed (copy), FeedRowsModule (copy)
			local Props = p1.inputs(p2).getProps(p2)
			
			return if Props == nil or Computed(p2) == nil then nil else {
				rows = FeedRowsModule(p2),
				contentTag = Props.contentTag,
				paddingTop = Props.paddingTop,
				paddingBottom = Props.paddingBottom,
				contentLayout = { Padding = UDim.new(0, Props.gapBetweenItems or 0) }
			}
		end
	}
end