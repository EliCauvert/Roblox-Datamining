-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Moments = script:FindFirstAncestor("Moments")
local MomentsCommonModule = require(Moments.Parent.MomentsCommon)
local _ = require(Moments.Components.Comments.Sheet.getCommentsVideoLift)
local TweenService = game:GetService("TweenService")
local GetFitSizeFunction = MomentsCommonModule.Utils.getFitSize
local Quad = Enum.EasingStyle.Quad

local function getDisplayedHeight(p1) --[[ Line: 39 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: GetFitSizeFunction (copy)
	local Resolution = p1.resolution
	
	return if p1.scaleType == Enum.ScaleType.Fit and Resolution ~= nil then p1.itemSize.Y * GetFitSizeFunction(p1.itemSize, Resolution).Y.Scale else p1.itemSize.Y
end

return function(p1)
	-- upvalues: GetFitSizeFunction (copy), TweenService (copy), Quad (copy), getDisplayedHeight (copy)
	local Lift = p1.lift
	local ItemSize = p1.itemSize
	
	if Lift.progress <= 0 or ItemSize.X <= 0 or ItemSize.Y <= 0 then
		return nil
	end
	local NewBandTop = Lift.bandTop + p1.padding
	local BandBottomDelta = Lift.bandBottom - p1.padding - NewBandTop
	
	if BandBottomDelta <= 0 then
		return nil
	else
		local Smallest = math.min(BandBottomDelta / getDisplayedHeight(p1), 1)
		local NewBandTopDelta = NewBandTop + BandBottomDelta / 2 - (p1.itemTop + ItemSize.Y / 2)
		local Value = TweenService:GetValue(math.min(Lift.progress, 1), Quad, Enum.EasingDirection.In)
		
		return {
			scale = 1 + (Smallest - 1) * Value,
			offsetY = NewBandTopDelta * Value,
			cornerRadius = if Smallest < 1 then p1.cornerRadius * Value else 0
		}
	end
end