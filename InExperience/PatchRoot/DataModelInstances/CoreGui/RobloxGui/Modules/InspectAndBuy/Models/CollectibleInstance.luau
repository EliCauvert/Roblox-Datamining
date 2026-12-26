-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	new = function()
		return {}
	end,
	fromGetCollectibleItemInstances = function(p1)
		return {
			collectibleInstanceId = p1.collectibleInstanceId,
			collectibleItemId = p1.collectibleItemId,
			collectibleProductId = p1.collectibleProductId,
			serialNumber = p1.serialNumber,
			instanceState = p1.instanceState,
			saleState = p1.saleState,
			price = p1.price
		}
	end
}