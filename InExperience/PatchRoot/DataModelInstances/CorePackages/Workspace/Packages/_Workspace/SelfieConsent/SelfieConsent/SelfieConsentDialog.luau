-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script.Parent
local Parent1 = Parent.Parent
local HttpService = game:GetService("HttpService")
local CoreScriptsRootProvider = require(Parent1.CoreScriptsRoactCommon).CoreScriptsRootProvider
local ReactModule = require(Parent1.React)
local RoactCompatModule = require(Parent1.RoactCompat)
local RoactNetworking = require(Parent1.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent1.RoactServices).RoactServices
local SelfieConsentConnectionModule = require(Parent.SelfieConsentConnection)
local RequestInternalWrapperFunction = require(Parent1.Http).NetworkLayers.requestInternalWrapper

local function v9(p1, p2)
	-- upvalues: ReactModule (copy), CoreScriptsRootProvider (copy), RoactServices (copy), RoactNetworking (copy), RequestInternalWrapperFunction (copy), HttpService (copy), RoactCompatModule (copy)
	local Element = ReactModule.createElement(CoreScriptsRootProvider, {}, {
		RoactServicesProvider = ReactModule.createElement(RoactServices.ServiceProvider, {
			services = {
				[RoactNetworking] = RequestInternalWrapperFunction(HttpService)
			}
		}, p2)
	})
	
	return RoactCompatModule.mount(ReactModule.createElement("Folder", nil, Element), p1, "SelfieConsentRoot")
end

return {
	createDialog = function()
		-- upvalues: v9 (copy), ReactModule (copy), SelfieConsentConnectionModule (copy)
		local T = {}
		
		function T.mountCoreUI(p1)
			-- upvalues: T (copy), v9 (upval), ReactModule (upval), SelfieConsentConnectionModule (upval)
			T._coreUiHandle = v9(p1, {
				SelfieConsent = ReactModule.createElement(SelfieConsentConnectionModule, {})
			})
		end
		
		return T
	end
}