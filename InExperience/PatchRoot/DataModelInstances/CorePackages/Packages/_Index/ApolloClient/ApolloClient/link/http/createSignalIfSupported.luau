-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return {
	createSignalIfSupported = function()
		local AbortController = _G.AbortController
		
		if typeof(AbortController) == "nil" then
			return { controller = false, signal = false }
		else
			local NewAbortController = AbortController.new()
			
			return {
				controller = NewAbortController,
				signal = NewAbortController.signal
			}
		end
	end
}