-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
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

return function(p1)
	-- upvalues: HttpModule (copy), HttpClientModule (copy), parseCurrentAvatarResponse (copy)
	local p2 = p1 or {}
	local FetchResult = HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "avatar.avatar.get",
		network = p2.network,
		url = `{string.gsub(p2.baseUrl or HttpModule.Url.AVATAR_URL, "/$", "")}/v2/avatar/avatar`,
		decode = parseCurrentAvatarResponse
	})
	
	return HttpClientModule.asPromise(FetchResult)
end