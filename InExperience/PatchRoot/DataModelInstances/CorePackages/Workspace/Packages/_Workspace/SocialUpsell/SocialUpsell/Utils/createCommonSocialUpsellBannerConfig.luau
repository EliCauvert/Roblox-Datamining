-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local FoundationModule = require(SocialUpsell.Parent.Foundation)
local _ = require(SocialUpsell.Types)
local SocialUpsellTypeModule = require(SocialUpsell.Enum.SocialUpsellType)
local IsCompactUpsellBannerModule = require(script.Parent.isCompactUpsellBanner)
local ShieldCheck = FoundationModule.Enums.IconName.ShieldCheck
local SpeechBubbleAlignCenter = FoundationModule.Enums.IconName.SpeechBubbleAlignCenter

local function getBannerIcon(p1) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SocialUpsellTypeModule (copy), IsCompactUpsellBannerModule (copy), ShieldCheck (copy), SpeechBubbleAlignCenter (copy)
	return if p1.image then nil elseif p1.icon then p1.icon elseif p1.type == SocialUpsellTypeModule.FacialAgeEstimation then if IsCompactUpsellBannerModule(p1) then ShieldCheck else SpeechBubbleAlignCenter elseif p1.type == SocialUpsellTypeModule.ConversationFacialAgeEstimation then nil else nil
end

return function(p1)
	-- upvalues: SocialUpsellTypeModule (copy), IsCompactUpsellBannerModule (copy), ShieldCheck (copy), SpeechBubbleAlignCenter (copy), getBannerIcon (copy)
	p1.icon = getBannerIcon(p1)
	
	return p1
end