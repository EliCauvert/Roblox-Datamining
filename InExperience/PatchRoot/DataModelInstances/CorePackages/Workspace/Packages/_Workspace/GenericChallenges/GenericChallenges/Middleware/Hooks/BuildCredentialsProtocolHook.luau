-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local GenericChallenges = script:FindFirstAncestor("GenericChallenges")
local HttpService = game:GetService("HttpService")
local Parent = GenericChallenges.Parent
local Default = require(Parent.CredentialsProtocol).CredentialsProtocol.default
local JavascriptHybridModule = require(GenericChallenges.Types.JavascriptHybrid)
local _ = require(GenericChallenges.Middleware.BuildHybridCallback)
local GetFFlagLuaAppEnableCredentialsProtocolFunction = require(Parent.CredentialsProtocol).Flags.GetFFlagLuaAppEnableCredentialsProtocol
local GetFIntLuaAppCredentialsProtocolAvailableTimeoutFunction = require(Parent.CredentialsProtocol).Flags.GetFIntLuaAppCredentialsProtocolAvailableTimeout
local GetFIntLuaAppCredentialsProtocolTimeoutFunction = require(Parent.CredentialsProtocol).Flags.GetFIntLuaAppCredentialsProtocolTimeout
local EnableGetCredentialsInCredentialsProtocolHook = game:DefineFastFlag("EnableGetCredentialsInCredentialsProtocolHook", false)
local ExecuteJavaScriptInWebViewModule = require(GenericChallenges.Utils.ExecuteJavaScriptInWebView)

return function(p1)
	-- upvalues: Default (copy), ExecuteJavaScriptInWebViewModule (copy), GetFFlagLuaAppEnableCredentialsProtocolFunction (copy), JavascriptHybridModule (copy), GetFIntLuaAppCredentialsProtocolAvailableTimeoutFunction (copy), EnableGetCredentialsInCredentialsProtocolHook (copy), GetFIntLuaAppCredentialsProtocolTimeoutFunction (copy), HttpService (copy)
	local DefaultCredentialsProtocol = Default
	local DefaultExecuteJavaScriptInWebView = ExecuteJavaScriptInWebViewModule
	local FFlagLuaAppEnableCredentialsProtocol = GetFFlagLuaAppEnableCredentialsProtocolFunction()
	
	if p1 ~= nil and p1.defaultExecuteJavaScriptInWebView ~= nil then
		DefaultExecuteJavaScriptInWebView = p1.defaultExecuteJavaScriptInWebView
	end
	if p1 ~= nil and p1.defaultCredentialsProtocol ~= nil then
		DefaultCredentialsProtocol = p1.defaultCredentialsProtocol
	end
	if p1 ~= nil and p1.defaultCredentialsProtocolEnabled ~= nil then
		FFlagLuaAppEnableCredentialsProtocol = p1.defaultCredentialsProtocolEnabled
	end
	return function(p2): boolean
		-- upvalues: FFlagLuaAppEnableCredentialsProtocol (ref), JavascriptHybridModule (upval), DefaultCredentialsProtocol (ref), Default (upval), GetFIntLuaAppCredentialsProtocolAvailableTimeoutFunction (upval), DefaultExecuteJavaScriptInWebView (ref), EnableGetCredentialsInCredentialsProtocolHook (upval), GetFIntLuaAppCredentialsProtocolTimeoutFunction (upval), HttpService (upval)
		if FFlagLuaAppEnableCredentialsProtocol then
			if p2.feature == JavascriptHybridModule.Feature.CredentialsProtocolAvailable then
				DefaultCredentialsProtocol:isAvailable(Default.CredentialsTypes.FIDO2, GetFIntLuaAppCredentialsProtocolAvailableTimeoutFunction()):andThen(function(Result)
					-- upvalues: DefaultExecuteJavaScriptInWebView (upval), p2 (copy)
					DefaultExecuteJavaScriptInWebView.Execute(p2.data.callId, (tostring(Result.isAvailable or false)))
				end):catch(function()
					-- upvalues: DefaultExecuteJavaScriptInWebView (upval), p2 (copy)
					DefaultExecuteJavaScriptInWebView.Execute(p2.data.callId, "false")
				end)
			elseif EnableGetCredentialsInCredentialsProtocolHook and p2.feature == JavascriptHybridModule.Feature.GetCredentials then
				DefaultCredentialsProtocol:getCredentials(Default.CredentialsTypes.FIDO2, p2.data.authenticationOptionsJSON, GetFIntLuaAppCredentialsProtocolTimeoutFunction()):andThen(function(Result)
					-- upvalues: DefaultExecuteJavaScriptInWebView (upval), p2 (copy), HttpService (upval)
					DefaultExecuteJavaScriptInWebView.Execute(p2.data.callId, if Result then HttpService:JSONEncode(Result) else "")
				end):catch(function()
					-- upvalues: DefaultExecuteJavaScriptInWebView (upval), p2 (copy)
					DefaultExecuteJavaScriptInWebView.Execute(p2.data.callId, "")
				end)
			end
		end
		return false
	end
end