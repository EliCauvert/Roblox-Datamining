-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local AvatarExperienceGifting = script:FindFirstAncestor("AvatarExperienceGifting")
local Parent = AvatarExperienceGifting.Parent
local ReactModule = require(Parent.React)
local GiftingModule = require(Parent.Gifting)
local BuildGiftItemModule = require(AvatarExperienceGifting.Utils.buildGiftItem)
local UseGiftEligibilityFunction = GiftingModule.Hooks.useGiftEligibility

return function(p1, p2)
	-- upvalues: ReactModule (copy), BuildGiftItemModule (copy), UseGiftEligibilityFunction (copy)
	return UseGiftEligibilityFunction(ReactModule.useMemo(function()
		-- upvalues: BuildGiftItemModule (upval), p1 (copy)
		local GiftItemModule = BuildGiftItemModule(p1)
		
		return if GiftItemModule == nil then nil else { GiftItemModule }
	end, { p1 }), p2)
end