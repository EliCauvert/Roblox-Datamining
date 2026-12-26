-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local DecodeEmojiSetsModule = require(script.Parent.Parent.decodeEmojiSets)
local Text = HttpModule.Url.APIS_URL .. "emoji-api/v1/get-emoji-sets?product=PlatformChat"

return function(Network)
	-- upvalues: HttpClientModule (copy), Text (copy), DecodeEmojiSetsModule (copy)
	return HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "app-chat.get-emoji-sets",
		url = Text,
		network = Network,
		decode = DecodeEmojiSetsModule
	})
end