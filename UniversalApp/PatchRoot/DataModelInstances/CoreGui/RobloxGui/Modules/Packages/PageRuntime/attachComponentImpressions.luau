local AttachImpressionsModule = require(script:FindFirstAncestor("PageRuntime").Parent.Impressions.attachImpressions)

return function(p1, p2, p3)
	-- upvalues: AttachImpressionsModule (copy)
	local DataVersionFunction = p2.dataVersion
	local config = {
		scope = p1.scope,
		whileAttached = p1.whileAttached,
		isEntryActive = p1.isEntryActive
	}
	local config1 = {
		entryKey = p1.entryKey,
		debugName = p2.debugName,
		contentBounds = p1.chromeLayout.getContentBounds,
		paneBounds = p1.paneBounds
	}
	local Static = if DataVersionFunction == "static" then "static" else DataVersionFunction(p1.inputs)
	
	return if p3.container == nil then AttachImpressionsModule(config, config1, {
		container = nil,
		impressionsTag = p3.impressionsTag,
		dataVersion = Static,
		isTracking = p3.isTracking,
		area = p3.area,
		scroller = p3.scroller,
		requests = p3.requests,
		send = p3.send,
		visibilityObserver = p3.visibilityObserver
	}) else AttachImpressionsModule(config, config1, {
		impressionsTag = p3.impressionsTag,
		dataVersion = Static,
		isTracking = p3.isTracking,
		area = p3.area,
		container = p3.container,
		scroller = p3.scroller,
		requests = p3.requests,
		send = p3.send,
		visibilityObserver = p3.visibilityObserver
	})
end