-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script.Parent.Parent

return {
	Localization = require(Parent.Localization),
	Promise = require(Parent.Promise),
	UrlBuilder = require(Parent.UrlBuilder).UrlBuilder,
	UrlBase = require(Parent.UrlBuilder).UrlBase,
	Fetch = require(Parent.Fetch),
	Base64 = require(Parent.AuthCommon).Utils.Base64
}