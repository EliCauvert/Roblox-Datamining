-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local Replaced = string.gsub(string.gsub(string.gsub(game:GetService("ContentProvider").BaseUrl, ".*://", ""), "/.*", ""), "^www%.", "")
local Module = {
	new = function(Text, Version): string
		-- upvalues: Replaced (ref)
		assert(type(Text) == "string", "UrlBase.new: `name` should be a string")
		
		if Version == nil then
			Version = {}
		end
		if type(Version) == "number" or type(Version) == "string" then
			Version = { version = Version }
		end
		assert(type(Version) == "table", "UrlBase.new: `params` should be a table")
		local Proto = Version.proto
		local Version1 = Version.version
		local Path = Version.path
		
		if Proto == nil then
			Proto = if Version.secure == false then "http" else "https"
		end
		local Text1: string = Proto
		
		if #Proto > 0 then
			Text1 ..= "://"
		end
		local Text2 = Text1 .. Text
		
		if #Text > 0 then
			Text2 ..= "."
		end
		local Text3 = Text2 .. Replaced
		
		if Version1 ~= nil and #tostring(Version1) > 0 then
			Text3 ..= "/v" .. tostring(Version1)
		end
		if Path ~= nil and #Path > 0 then
			Text3 ..= "/" .. Path
		end
		return Text3
	end
}
local IsQqCom = string.sub(Replaced, -6) == "qq.com"
Module.API = Module.new("api")
Module.APIS = Module.new("apis")
Module.APIS_RBXCDN = "https://apis.rbxcdn.com"
Module.AUTH = Module.new("auth")
Module.CHAT = Module.new("chat")
Module.CREATE = Module.new("create")
Module.FRIENDS = Module.new("friends", 1)
Module.ASSETGAME = Module.new("assetgame")
Module.GAMES = Module.new("games", 1)
Module.NOTIFICATION = Module.new("notification", 2)
Module.NOTIFICATIONS = Module.new("notifications", 2)
Module.PRESENCE = Module.new("presence", 1)
Module.REALTIME = Module.new("realtime")
Module.WEB = Module.new("web")
Module.WWW = Module.new("www")
Module.ADS = Module.new("ads", 1)
Module.ADCONFIGURATION = Module.new("adconfiguration", 2)
Module.FOLLOWINGS = Module.new("followings", 1)
Module.PREMIUM = Module.new("premiumfeatures", 1)
Module.BLOG = "https://blog.roblox.com"
Module.CORP = if IsQqCom then "https://roblox.qq.com" else "https://corp.roblox.com"
Module.USERMODERATION = Module.new("usermoderation")
Module.ACCOUNTINFORMATION = Module.new("accountinformation", 1)
Module.ACCOUNTSETTINGS = Module.new("accountsettings")
Module.BADGES = Module.new("badges", 1)
Module.INVENTORY = Module.new("inventory", 1)
Module.CATALOG = Module.new("catalog", 1)
Module.AVATAR = Module.new("avatar", 1)
Module.MOBILENAV = "roblox://navigation"
Module.APPSFLYER = "https://ro.blox.com"

return Module