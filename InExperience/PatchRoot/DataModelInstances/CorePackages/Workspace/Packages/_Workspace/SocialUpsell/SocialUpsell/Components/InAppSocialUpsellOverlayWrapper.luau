-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local SocialUpsellTypeModule = require(SocialUpsell.Enum.SocialUpsellType)
local UpsellEntrySurfaceTypeModule = require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
local FAEUpsellOverlayModule = require(SocialUpsell.Components.FAEUpsellOverlay)
local FFlagEnableAEGIS2CommsFAEUpsell = require(Parent.SharedFlags).FFlagEnableAEGIS2CommsFAEUpsell
local Data = {
	isInExperience = false,
	upsellEntrySurface = UpsellEntrySurfaceTypeModule.Unknown,
	upsellType = SocialUpsellTypeModule.Unknown
}

return function(p1)
	-- upvalues: ReactModule (copy), CryoModule (copy), Data (copy), FFlagEnableAEGIS2CommsFAEUpsell (copy), SocialUpsellTypeModule (copy), FAEUpsellOverlayModule (copy)
	return (ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), Data (upval), p1 (copy), FFlagEnableAEGIS2CommsFAEUpsell (upval), SocialUpsellTypeModule (upval), ReactModule (upval), FAEUpsellOverlayModule (upval)
		local Element = nil
		local UnionResult = CryoModule.Dictionary.union(Data, p1.data or {})
		UnionResult.containerRef = p1.containerRef
		
		if not FFlagEnableAEGIS2CommsFAEUpsell then
			UnionResult.isInExperience = false
		end
		if p1.upsellType == SocialUpsellTypeModule.FacialAgeEstimation then
			Element = ReactModule.createElement(FAEUpsellOverlayModule, UnionResult)
		end
		return Element
	end, { p1.upsellType, p1.data }))
end