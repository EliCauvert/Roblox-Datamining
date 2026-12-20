return require(script:FindFirstAncestor("SduiRenderer").Parent.Data.hostScopedRegistry)("SduiRenderer.nodeDefinitionRegistry", function(Callback)
	return Callback()
end)