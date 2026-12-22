return require(script:FindFirstAncestor("SduiRenderer").Parent.Data.hostScopedRegistry)("SduiRenderer.componentViewRegistry", function(Callback)
	return Callback()
end)