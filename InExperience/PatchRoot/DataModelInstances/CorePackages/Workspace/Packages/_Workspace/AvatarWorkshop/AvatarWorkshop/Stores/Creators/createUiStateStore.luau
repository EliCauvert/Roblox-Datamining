local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local CreateSignalFunction = require(AvatarWorkshop.Parent.Signals).createSignal
local FFlagAvatarWorkshopSwitchToR15PromptModule = require(AvatarWorkshop.Flags.FFlagAvatarWorkshopSwitchToR15Prompt)

return function()
	-- upvalues: CreateSignalFunction (copy), FFlagAvatarWorkshopSwitchToR15PromptModule (copy)
	local Signal, Signal2 = CreateSignalFunction(0)
	local Signal1, Signal2_1 = CreateSignalFunction(nil)
	local PreviewAnimationRequest = nil
	local Signal3, Signal2_2 = CreateSignalFunction(false)
	local GetR15Prompt = nil
	local SetR15Prompt = nil
	
	if FFlagAvatarWorkshopSwitchToR15PromptModule then
		GetR15Prompt, SetR15Prompt = CreateSignalFunction(nil)
	end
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
		setIsRespawnDialogOpen = Signal2_2,
		getR15Prompt = GetR15Prompt,
		setR15Prompt = SetR15Prompt
	}
end