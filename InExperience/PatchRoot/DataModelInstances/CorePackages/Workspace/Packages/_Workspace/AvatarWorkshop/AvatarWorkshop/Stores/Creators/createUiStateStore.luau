-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local CreateSignalFunction = require(script:FindFirstAncestor("AvatarWorkshop").Parent.Signals).createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction(0)
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	local PreviewAnimationRequest = nil
	local Signal3, Signal2_2 = CreateSignalFunction(false)
	
	return {
		getLastMeasuredGridWidth = Signal,
		setLastMeasuredGridWidth = Signal2,
		getPreviewAnimationRequest = Signal1,
		setPreviewAnimationRequest = function(p1, Value)
			-- upvalues: PreviewAnimationRequest (ref), Signal2_1 (copy)
			PreviewAnimationRequest = Value
			Signal2_1(p1)
		end,
		clearPreviewAnimationRequest = function(PreviewAnimationRequest1)
			-- upvalues: PreviewAnimationRequest (ref), Signal2_1 (copy)
			if PreviewAnimationRequest == PreviewAnimationRequest1 then
				PreviewAnimationRequest = nil
				Signal2_1(nil)
			end
		end,
		getIsRespawnDialogOpen = Signal3,
		setIsRespawnDialogOpen = Signal2_2
	}
end