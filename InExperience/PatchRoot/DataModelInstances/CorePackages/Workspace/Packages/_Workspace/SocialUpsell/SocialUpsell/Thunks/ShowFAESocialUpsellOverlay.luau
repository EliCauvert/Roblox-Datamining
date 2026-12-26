-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local SetCentralOverlayFunction = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local SocialUpsellTypeModule = require(SocialUpsell.Enum.SocialUpsellType)
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType

return function(Data)
	-- upvalues: SetCentralOverlayFunction (copy), CentralOverlayType (copy), SocialUpsellTypeModule (copy)
	return function(p1)
		-- upvalues: SetCentralOverlayFunction (upval), CentralOverlayType (upval), Data (copy), SocialUpsellTypeModule (upval)
		p1:dispatch(SetCentralOverlayFunction(CentralOverlayType.SocialUpsellOverlay, {
			data = Data,
			upsellType = SocialUpsellTypeModule.FacialAgeEstimation
		}))
	end
end