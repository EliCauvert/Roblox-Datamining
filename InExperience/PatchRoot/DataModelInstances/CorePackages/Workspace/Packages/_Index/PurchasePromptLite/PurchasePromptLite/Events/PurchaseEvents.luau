-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local BindableEvent = Instance.new("BindableEvent")

return {
	purchaseCompletedEvent = BindableEvent.Event,
	firePurchaseCompleted = function()
		-- upvalues: BindableEvent (copy)
		BindableEvent:Fire()
	end
}