local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local FFlagAvatarInventoryCurrentAvatarV4 = require(Parent.SharedFlags).FFlagAvatarInventoryCurrentAvatarV4
local _ = require(script.Parent.AvatarInventoryStoreTypes)

local function parseCurrentAvatarResponse(p1)
	if typeof(p1) ~= "table" then
		error("AvatarInventory: the current avatar response isn't an object")
	end
	return {
		playerAvatarType = p1.playerAvatarType or "R15",
		bodyColor3s = p1.bodyColor3s or {},
		scales = p1.scales or {},
		assets = p1.assets or {},
		emotes = p1.emotes or {}
	}
end

local function parseCurrentAvatarV4Response(p1)
	if typeof(p1) ~= "table" then
		error("AvatarInventory: the current avatar response isn't an object")
	end
	local AvatarModel = p1.avatarModel
	
	if typeof(AvatarModel) ~= "table" then
		error("AvatarInventory: the current avatar response has no avatarModel")
	end
	local BodyColors = AvatarModel.bodyColors or {}
	local AvatarConfigurations = p1.avatarConfigurations
	
	return {
		playerAvatarType = AvatarModel.playerAvatarType or "R15",
		bodyColor3s = {
			headColor3 = BodyColors.headColor,
			torsoColor3 = BodyColors.torsoColor,
			rightArmColor3 = BodyColors.rightArmColor,
			leftArmColor3 = BodyColors.leftArmColor,
			rightLegColor3 = BodyColors.rightLegColor,
			leftLegColor3 = BodyColors.leftLegColor
		},
		scales = AvatarModel.scales or {},
		assets = AvatarModel.assets or {},
		emotes = if AvatarConfigurations then AvatarConfigurations.emotes or {} else {}
	}
end

return function(p1)
	-- upvalues: HttpModule (copy), HttpClientModule (copy), FFlagAvatarInventoryCurrentAvatarV4 (copy), parseCurrentAvatarV4Response (copy), parseCurrentAvatarResponse (copy)
	local P2 = p1 or {}
	local Replaced = string.gsub(P2.baseUrl or HttpModule.Url.AVATAR_URL, "/$", "")
	
	return HttpClientModule.asPromise((HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "avatar.avatar.get",
		network = P2.network,
		url = if FFlagAvatarInventoryCurrentAvatarV4 then `{Replaced}/v4/avatar?selectionTypes=AvatarModel&selectionTypes=Emotes` else `{Replaced}/v2/avatar/avatar`,
		decode = if FFlagAvatarInventoryCurrentAvatarV4 then parseCurrentAvatarV4Response else parseCurrentAvatarResponse
	})))
end