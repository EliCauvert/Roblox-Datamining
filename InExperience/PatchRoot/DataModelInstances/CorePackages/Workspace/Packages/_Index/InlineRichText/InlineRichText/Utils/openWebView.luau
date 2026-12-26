-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("InlineRichText").Parent
local WebViewService = game:GetService("WebViewService")
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local GetFFlagEnableUnifiedWebViewsFunction = require(Parent.SharedFlags).GetFFlagEnableUnifiedWebViews

return function(Url)
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy), WebViewService (copy), BrowserService (copy), HttpService (copy)
	if GetFFlagEnableUnifiedWebViewsFunction() then
		local Connection = nil
		Connection = WebViewService.OnWindowClosed:Connect(function()
			-- upvalues: WebViewService (upval), Connection (ref)
			WebViewService:CloseWindow()
			
			if Connection then
				Connection:Disconnect()
				Connection = nil
			end
		end)
		WebViewService:OpenWindow(Url, "", true)
	else
		BrowserService:SendCommand(HttpService:JSONEncode({
			command = "open",
			title = "",
			visible = true,
			isGenericWebview = true,
			enableOverlayReplacement = true,
			url = Url
		}))
	end
end