-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")

return function(Url)
	-- upvalues: HttpService (copy), GuiService (copy)
	GuiService:BroadcastNotification(HttpService:JSONEncode({
		title = "",
		presentationStyle = 2,
		visible = true,
		url = Url
	}), 20)
end