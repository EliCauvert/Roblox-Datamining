-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ContentProvider = game:GetService("ContentProvider")

return {
	PURCHASE_ROBUX_WEBVIEW_TITLE = "Buy Robux",
	getPurchaseRobuxUrl = function(): string
		-- upvalues: ContentProvider (copy)
		return string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www."), "http:", "https:") .. "upgrades/robux?ctx=navpopover"
	end
}