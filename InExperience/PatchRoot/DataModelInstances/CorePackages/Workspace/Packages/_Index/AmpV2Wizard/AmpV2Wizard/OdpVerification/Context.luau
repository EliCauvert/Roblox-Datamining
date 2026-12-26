-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent

return (require(Parent.React).createContext({
	api = require(AmpV2Wizard.OdpVerification.ApiProvider),
	personaInquiryService = require(AmpV2Wizard.OdpVerification.PersonaInquiryService),
	openWebView = require(Parent.WebViewUtils).openWebViewSession,
	externalBrowser = require(AmpV2Wizard.OdpVerification.ExternalBrowser)
}))