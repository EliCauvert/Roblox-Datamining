-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.8ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local ChallengeHeadersModule = require(script.Parent.ChallengeHeaders)
local BuildChallengeWebViewUrlModule = require(script.Parent.BuildChallengeWebViewUrl)
local _ = require(script.Parent.BuildHybridCallback)
local _ = require(GenericChallenges.Types.ChallengeParameters)
local GenericTypeModule = require(GenericChallenges.Types.GenericType)
local GetFFlagEnableUnifiedWebViewsFunction = require(GenericChallenges.Parent.SharedFlags).GetFFlagEnableUnifiedWebViews
local FFlagHideChallengeWebViewsUntilDisplayedModule = require(script.Parent.Flags.FFlagHideChallengeWebViewsUntilDisplayed)
local FFlagReleaseTextBoxFocusOnChallengeOpenModule = require(script.Parent.Flags.FFlagReleaseTextBoxFocusOnChallengeOpen)
local BrowserService = game:GetService("BrowserService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local WebViewService = if GetFFlagEnableUnifiedWebViewsFunction() then game:GetService("WebViewService") else nil
local WebViewHasHideHeaderEngineFeature = game:GetEngineFeature("WebViewHasHideHeader")
local HiddenChallengeWebViewTimeoutSeconds = game:DefineFastInt("HiddenChallengeWebViewTimeoutSeconds", 3)
local Module = {}
Module.__index = Module

function Module.new(RawResponseHeaders)
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy), WebViewService (copy), BrowserService (copy), ChallengeHeadersModule (copy), FFlagHideChallengeWebViewsUntilDisplayedModule (copy), GenericTypeModule (copy), BuildChallengeWebViewUrlModule (copy), Module (copy)
	local T = {}
	
	if GetFFlagEnableUnifiedWebViewsFunction() then
		T.webViewService = RawResponseHeaders.webViewService or WebViewService
	else
		T.browserService = RawResponseHeaders.browserService or BrowserService
	end
	local NewChallengeHeaders = if RawResponseHeaders.rawResponseHeaders == nil then nil else ChallengeHeadersModule.new(RawResponseHeaders.rawResponseHeaders)
	local Typed = if NewChallengeHeaders == nil then nil else NewChallengeHeaders.challengeType.typed
	T.opensVisible = not (FFlagHideChallengeWebViewsUntilDisplayedModule and (Typed == GenericTypeModule.Captcha or (Typed == GenericTypeModule.CaptchaV2 or (Typed == GenericTypeModule.ProofOfWork or Typed == GenericTypeModule.Turnstile))))
	T.visible = T.opensVisible
	T.isOpen = false
	T.openGeneration = 0
	T.challengeUrl = BuildChallengeWebViewUrlModule(NewChallengeHeaders, RawResponseHeaders.challengeType, RawResponseHeaders.challengeParameters)
	T.title = RawResponseHeaders.title
	
	if RawResponseHeaders.hybridCallback ~= nil then
		T.hybridCallback = RawResponseHeaders.hybridCallback
	end
	if RawResponseHeaders.closeCallback ~= nil then
		T.closeCallback = RawResponseHeaders.closeCallback
	end
	if RawResponseHeaders.openCallback ~= nil then
		T.openCallback = RawResponseHeaders.openCallback
	end
	T.hybridCallbackConnection = nil
	T.modal = false
	
	if RawResponseHeaders.modal ~= nil then
		T.modal = RawResponseHeaders.modal
	end
	return (setmetatable(T, Module))
end

function Module:setCloseCallback(Callback)
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy)
	if GetFFlagEnableUnifiedWebViewsFunction() then
		function self.closeCallback()
			-- upvalues: self (copy), Callback (copy)
			self.webViewService:CloseWindow()
			Callback()
		end
	else
		self.closeCallback = Callback
	end
end

function Module:setOpenCallback(OpenCallback)
	self.openCallback = OpenCallback
end

function Module:setHybridCallback(HybridCallback)
	self.hybridCallback = HybridCallback
end

local function openUnifiedWebView(WebViewService, ChallengeUrl, Title, IsVisible)
	-- upvalues: FFlagHideChallengeWebViewsUntilDisplayedModule (copy), WebViewHasHideHeaderEngineFeature (copy)
	if FFlagHideChallengeWebViewsUntilDisplayedModule and WebViewHasHideHeaderEngineFeature and not IsVisible then
		WebViewService:OpenWindowV2(ChallengeUrl, { Title = Title, IsVisible = IsVisible })
	else
		WebViewService:OpenWindow(ChallengeUrl, Title, IsVisible)
	end
end

local function releaseFocusedTextBox() --[[ Line: 167 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: UserInputService (copy)
	local FocusedTextBox = UserInputService:GetFocusedTextBox()
	
	if FocusedTextBox then
		FocusedTextBox:ReleaseFocus()
	end
end

local function mutateUnifiedWebViewVisibility(WebViewService, ChallengeUrl, Title, Visible) --[[ Line: 174 | Recovered 1 call inlined by the compiler ]]
	WebViewService:MutateWindow(ChallengeUrl, Title, Visible, "")
end

function Module:setVisible(Visible)
	-- upvalues: FFlagReleaseTextBoxFocusOnChallengeOpenModule (copy), UserInputService (copy), GetFFlagEnableUnifiedWebViewsFunction (copy), HttpService (copy), releaseFocusedTextBox (copy), mutateUnifiedWebViewVisibility (copy)
	if self.visible == Visible or not self.isOpen then return end
	self.visible = Visible
	
	if FFlagReleaseTextBoxFocusOnChallengeOpenModule and Visible then
		releaseFocusedTextBox()
	end
	if GetFFlagEnableUnifiedWebViewsFunction() then
		mutateUnifiedWebViewVisibility(self.webViewService, self.challengeUrl, self.title, Visible)
	else
		self.browserService:SendCommand(HttpService:JSONEncode({ command = "config", visible = Visible }))
	end
end

function Module:open()
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy), FFlagReleaseTextBoxFocusOnChallengeOpenModule (copy), UserInputService (copy), openUnifiedWebView (copy), HttpService (copy), HiddenChallengeWebViewTimeoutSeconds (copy), releaseFocusedTextBox (copy)
	assert(self.hybridCallback ~= nil, "hybrid callback has not been initialized")
	
	if self.openCallback ~= nil then
		self.openCallback()
	end
	if GetFFlagEnableUnifiedWebViewsFunction() then
		self.hybridCallbackConnection = self.webViewService.OnJavaScriptCall:Connect(self.hybridCallback)
	else
		self.hybridCallbackConnection = self.browserService.JavaScriptCallback:Connect(self.hybridCallback)
	end
	local CloseCallback = if not self.opensVisible then function()
		-- upvalues: self (copy)
		self.isOpen = false
		self.visible = self.opensVisible
		
		if self.closeCallback ~= nil then
			self.closeCallback()
		end
	end else self.closeCallback
	
	if CloseCallback ~= nil then
		if GetFFlagEnableUnifiedWebViewsFunction() then
			self.closeCallbackConnection = self.webViewService.OnWindowClosed:Connect(CloseCallback)
		else
			self.closeCallbackConnection = self.browserService.BrowserWindowClosed:Connect(CloseCallback)
		end
	end
	assert(string.len(self.challengeUrl) > 0, "challenge url must have been constructed")
	assert(self.hybridCallbackConnection ~= nil, "hybrid callback connection should be initialized")
	
	if FFlagReleaseTextBoxFocusOnChallengeOpenModule and self.visible then
		releaseFocusedTextBox()
	end
	self.isOpen = true
	self.openGeneration += 1
	
	if GetFFlagEnableUnifiedWebViewsFunction() then
		openUnifiedWebView(self.webViewService, self.challengeUrl, self.title, self.visible)
	else
		self.browserService:SendCommand((HttpService:JSONEncode({
			command = "open",
			isGenericWebview = true,
			enableOverlayReplacement = true,
			url = self.challengeUrl,
			title = self.title,
			visible = self.visible,
			modal = self.modal
		})))
	end
	if not self.visible then
		local Delay: number = HiddenChallengeWebViewTimeoutSeconds
		
		if Delay <= 0 then
			Delay = 3
		end
		local OpenGeneration = self.openGeneration
		task.delay(Delay, function()
			-- upvalues: self (copy), OpenGeneration (copy)
			if self.isOpen and self.openGeneration == OpenGeneration and not self.visible then
				self:setVisible(true)
			end
		end)
	end
end

function Module:close()
	-- upvalues: GetFFlagEnableUnifiedWebViewsFunction (copy)
	self.isOpen = false
	self.visible = self.opensVisible
	
	if self.hybridCallbackConnection ~= nil then
		self.hybridCallbackConnection:Disconnect()
	end
	if GetFFlagEnableUnifiedWebViewsFunction() then
		self.webViewService:CloseWindow()
	else
		self.browserService:CloseBrowserWindow()
	end
	if self.closeCallbackConnection ~= nil then
		self.closeCallbackConnection:Disconnect()
	end
end

return Module