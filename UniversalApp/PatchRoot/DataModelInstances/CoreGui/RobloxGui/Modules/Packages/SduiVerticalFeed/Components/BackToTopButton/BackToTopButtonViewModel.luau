local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)

return function(p1)
	-- upvalues: Parent (copy), GetInputStoreModule (copy)
	return {
		text = require(Parent.Localization.createLocalizationStore).getLocalizationStore().getText("Feature.GamePage.Action.BackToTop"),
		layoutOrder = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).layoutOrder
		end,
		onActivated = function(Callback: (any, any) -> ())
			-- upvalues: Parent (upval), p1 (copy), GetInputStoreModule (upval)
			local BackToTopClickEventFunction: (any) -> () = require(Parent.DiscoveryAnalytics.Events.BackToTopAnalytics).backToTopClickEvent
			local PeekInputsResult = p1.peekInputs()
			local Current = PeekInputsResult.scrollingFrameRef.current
			
			if Current then
				Callback(Current, GetInputStoreModule())
				BackToTopClickEventFunction(PeekInputsResult.pageContext)
				
				return
			end
		end
	}
end