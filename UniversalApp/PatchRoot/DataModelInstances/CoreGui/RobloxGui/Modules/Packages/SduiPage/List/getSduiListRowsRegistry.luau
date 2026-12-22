return require(script:FindFirstAncestor("SduiPage").Parent.Data.hostScopedRegistry)("SduiPage.listRowsRegistry", function(p1, _)
	return p1.getLazyMapper()
end)