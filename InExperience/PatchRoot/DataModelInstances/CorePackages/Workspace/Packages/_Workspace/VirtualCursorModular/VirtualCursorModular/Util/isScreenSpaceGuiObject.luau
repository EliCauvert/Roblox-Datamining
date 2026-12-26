-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return function(p1)
	local LayerCollector = p1:FindFirstAncestorWhichIsA("LayerCollector")
	
	return LayerCollector ~= nil and LayerCollector:IsA("ScreenGui")
end