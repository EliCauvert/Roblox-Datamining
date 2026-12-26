-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

return {
	computeContentTopOffset = function(p1: number, p2, p3): number
		return if p1 <= 0 then 0 else math.max(0, p1 / p2 - p3)
	end,
	computeInitialScrollY = function(p1: number, p2, p3, p4): number
		return (math.max(0, (if p1 <= 0 then 0 else math.max(0, p1 / p2 - p3)) - p4))
	end,
	computeInitialScrollYForSize = function(Vector, p1): number
		local FullBleedAspectRatio = p1.fullBleedAspectRatio
		local HeaderBarHeight = p1.headerBarHeight
		local FullBleedOverlapOffset = p1.fullBleedOverlapOffset
		local HasFullBleed = p1.hasFullBleed
		local BannerBottomVisiblePercent = p1.bannerBottomVisiblePercent
		local XRatio = Vector.X / FullBleedAspectRatio
		local Largest = nil
		
		if BannerBottomVisiblePercent == nil then
			local X: number = Vector.X
			Largest = math.max(0, (if X <= 0 then 0 else math.max(0, X / FullBleedAspectRatio - HeaderBarHeight)) - FullBleedOverlapOffset)
		else
			Largest = math.max(0, (math.floor(XRatio - BannerBottomVisiblePercent * XRatio)))
		end
		local X: number = Vector.X
		local Largest1 = math.max(0, (if X <= 0 then 0 else math.max(0, X / FullBleedAspectRatio - HeaderBarHeight)) - (if HasFullBleed then FullBleedOverlapOffset else 0))
		
		if Largest1 == 0 then
			Largest1 = HeaderBarHeight
		end
		return (math.min(Largest, (math.max(0, math.min(Largest1, Vector.Y * 0.75) - HeaderBarHeight))))
	end,
	computeCanvasPaddingTop = function(p1, p2, p3, p4): number
		local Largest = math.max(0, p1 - (if p2 then p3 else 0))
		
		if Largest == 0 then
			Largest = p4
		end
		return Largest
	end,
	getNoBannerFadeParams = function(Scale: number): number
		return (math.max(60, Scale * 1.5))
	end,
	getHeaderFadeParams = function(A: number, B: number, C: number)
		local Largest = math.max(0, A - C)
		local Enabled: boolean = B > 0 and B < A
		
		return Largest, if Enabled then math.max(1, B - Largest) else math.max(1, (A - Largest) / 3)
	end,
	shouldShowStickyBar = function(p1, p2, p3, p4): boolean
		return p2 < p1 or p3 + p4 <= p1
	end
}