-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local GetFFlagEnableUnifiedWebViewsFunction = require(script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local WebViewService = game:GetService("WebViewService")
local Module = {}
Module.__index = Module

function Module.new(p1)
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy), WebViewService (copy), Module (copy)
	local T = {}
	
	if GetFFlagEnableUnifiedWebViewsFunction() then
		T.webViewService = p1.webViewService or WebViewService
	end
	T.title = p1.title
	T.url = p1.url
	T.closeCallbackConnection = nil
	local Meta = setmetatable(T, Module)
	Meta:setCloseCallback(p1.closeCallback or function() end)
	
	return Meta
end

function Module:setCloseCallback(Callback)
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy)
	if GetFFlagEnableUnifiedWebViewsFunction() then
		function self.closeCallback()
			-- upvalues: self (copy), Callback (copy)
			self:close()
			
			if Callback ~= nil then
				Callback()
			end
		end
	else
		self.closeCallback = Callback
	end
end

function Module:setOpenCallback(OpenCallback)
	self.openCallback = OpenCallback
end

function Module:open()
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy), BrowserService (copy), HttpService (copy)
	if self.openCallback ~= nil then
		self.openCallback()
	end
	if self.closeCallback ~= nil and GetFFlagEnableUnifiedWebViewsFunction() then
		self.closeCallbackConnection = self.webViewService.OnWindowClosed:Connect(self.closeCallback)
	end
	if self.closeCallback ~= nil and not GetFFlagEnableUnifiedWebViewsFunction() then
		self.closeCallbackConnection = BrowserService.BrowserWindowClosed:Connect(self.closeCallback)
	end
	if GetFFlagEnableUnifiedWebViewsFunction() then
		self.webViewService:OpenWindow(self.url, self.title, true)
	else
		BrowserService:SendCommand((HttpService:JSONEncode({
			command = "open",
			visible = true,
			isGenericWebview = true,
			enableOverlayReplacement = true,
			url = self.url,
			title = self.title
		})))
	end
end

function Module:close()
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy)
	if GetFFlagEnableUnifiedWebViewsFunction() then
		self.webViewService:CloseWindow()
	end
	if self.closeCallbackConnection ~= nil then
		self.closeCallbackConnection:Disconnect()
	end
end

return Module