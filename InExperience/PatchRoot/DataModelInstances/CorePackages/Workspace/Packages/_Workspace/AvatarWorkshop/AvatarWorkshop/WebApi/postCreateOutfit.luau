local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local FFlagAXAvatarWorkshopDecodeStringOutfitIdModule = require(AvatarWorkshop.Flags.FFlagAXAvatarWorkshopDecodeStringOutfitId)
local _ = require(AvatarWorkshop.Utils.createOutfitRequestFromAvatarState)
local OutfitsName: string = `{HttpModule.Url.AVATAR_URL}v4/outfits/create`

local function decodeOutfitId(p1)
	local Id = if p1 then p1.id else nil
	
	return if typeof(Id) == "number" then Id else nil
end

local function decodeOutfitIdFromString(p1)
	if typeof(p1) ~= "table" then
		return nil
	end
	local Id: string = p1.id
	
	if typeof(Id) == "string" then
		local Number = if string.match(Id, "^%d+$") then tonumber(Id) else nil
		
		return if Number and Number < 9007199254740992 then Number else nil
	else
		local Id1 = if p1 then p1.id else nil
		
		return if typeof(Id1) == "number" then Id1 else nil
	end
end

return function(Body, Network)
	-- upvalues: HttpClientModule (copy), OutfitsName (copy), FFlagAXAvatarWorkshopDecodeStringOutfitIdModule (copy), decodeOutfitIdFromString (copy), decodeOutfitId (copy)
	return HttpClientModule.asPromise(HttpClientModule.fetch({
		method = "POST",
		legacy = true,
		analyticsKey = "avatar.outfits.create.post",
		retry = false,
		network = Network,
		url = OutfitsName,
		body = Body,
		decode = if FFlagAXAvatarWorkshopDecodeStringOutfitIdModule then decodeOutfitIdFromString else decodeOutfitId
	}))
end