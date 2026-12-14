local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local Url = require(Parent.Http).Url
local _ = require(Parent.LuauPolyfill)
local FFlagAXCreateMakeupLookOutfitsV4 = require(Parent.AvatarExperienceFlags).FFlagAXCreateMakeupLookOutfitsV4

local function toCreateOutfitRequestV4(Input)
	local BodyColor3s = Input.bodyColor3s
	
	return {
		outfitDefinition = {
			updateOutfitModel = {
				name = Input.name,
				bodyColors = {
					headColor = BodyColor3s.headColor3,
					torsoColor = BodyColor3s.torsoColor3,
					leftArmColor = BodyColor3s.leftArmColor3,
					rightArmColor = BodyColor3s.rightArmColor3,
					leftLegColor = BodyColor3s.leftLegColor3,
					rightLegColor = BodyColor3s.rightLegColor3
				},
				assets = Input.assets,
				scale = Input.scale,
				playerAvatarType = Input.playerAvatarType,
				outfitType = Input.outfitType
			}
		}
	}
end

return function(Callback, Input)
	-- upvalues: Url (copy), HttpService (copy), FFlagAXCreateMakeupLookOutfitsV4 (copy), toCreateOutfitRequestV4 (copy)
	local OutfitsName: string = `{Url.AVATAR_URL}v3/outfits/create`
	local Json = HttpService:JSONEncode(Input)
	
	if FFlagAXCreateMakeupLookOutfitsV4 then
		OutfitsName = `{Url.AVATAR_URL}v4/outfits/create`
		Json = HttpService:JSONEncode((toCreateOutfitRequestV4(Input)))
	end
	local POST, POST2 = Callback(OutfitsName, "POST", { postBody = Json })
	
	return POST, POST2
end