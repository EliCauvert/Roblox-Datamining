local Foundation = script:FindFirstAncestor("Foundation")
local _ = require(Foundation.Components.Card)
local CardMediaPlacementModule = require(Foundation.Enums.CardMediaPlacement)
local MediaScrimTypeModule = require(Foundation.Enums.MediaScrimType)
local CardMediaLayoutModule = require(Foundation.Components.Card.cardMediaLayout)
local Scrim = { type = MediaScrimTypeModule.RightToLeft }

return function(p1, p2)
	-- upvalues: CardMediaLayoutModule (copy), CardMediaPlacementModule (copy), Scrim (copy), MediaScrimTypeModule (copy)
	local ResolveResult = CardMediaLayoutModule.resolve(p1)
	
	if ResolveResult ~= nil and ResolveResult.placement == CardMediaPlacementModule.Bottom then
		return nil, false
	end
	local IsPlacementMatch: boolean = ResolveResult ~= nil and ResolveResult.placement == CardMediaPlacementModule.Background
	
	if not IsPlacementMatch or typeof(p1) ~= "table" then
		return if p2 then nil else p1, IsPlacementMatch
	elseif p2 then
		return {
			image = p1.image,
			placement = CardMediaPlacementModule.Background,
			scrim = Scrim
		}, IsPlacementMatch
	elseif p1.scrim == nil or p1.scrim.type ~= MediaScrimTypeModule.RightToLeft then
		return p1, IsPlacementMatch
	else
		return {
			image = p1.image,
			placement = CardMediaPlacementModule.Background
		}, IsPlacementMatch
	end
end