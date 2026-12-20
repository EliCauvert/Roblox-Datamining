return table.freeze({
	enabledById = function(p1)
		return table.freeze({
			demoList = p1.demoList,
			mockRootDiscovery = p1.mockRootDiscovery,
			mockRootDetail = p1.mockRootDetail,
			mockSubtabs = p1.mockSubtabs,
			mockAsyncFocus = p1.mockAsyncFocus
		})
	end
})