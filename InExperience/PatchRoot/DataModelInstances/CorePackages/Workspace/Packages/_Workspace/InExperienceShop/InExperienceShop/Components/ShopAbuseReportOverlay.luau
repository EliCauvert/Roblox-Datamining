-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local ReactModule = require(Parent.React)
local RequestInternalWrapperFunction = require(Parent.Http).NetworkLayers.requestInternalWrapper
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local RoactNavigationModule = require(Parent.RoactNavigation)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactServices = require(Parent.RoactServices).RoactServices
local FocusNavigationUtilsModule = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtilsModule.FocusNavigableSurfaceIdentifierEnum
local FocusRoot = FocusNavigationUtilsModule.FocusRoot
local DynamicReportContainerModule = require(Parent.GenericAbuseReporting.DynamicReportContainer)
local _ = require(Parent.GenericAbuseReporting.AbuseVector)
local Methods = {
	isFocused = function(): boolean
		return true
	end,
	addListener = function(_, _)
		return { remove = function() end }
	end
}

return function(p1)
	-- upvalues: ReactModule (copy), CoreScriptsRootProvider (copy), RoactNavigationModule (copy), Methods (copy), RoactServices (copy), RoactNetworking (copy), RequestInternalWrapperFunction (copy), HttpService (copy), FocusRoot (copy), FocusNavigableSurfaceIdentifierEnum (copy), DynamicReportContainerModule (copy)
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 10,
		Size = UDim2.fromScale(1, 1)
	}, {
		Providers = ReactModule.createElement(CoreScriptsRootProvider, {}, {
			Navigation = ReactModule.createElement(RoactNavigationModule.Provider, { value = Methods }, {
				Services = ReactModule.createElement(RoactServices.ServiceProvider, {
					services = {
						[RoactNetworking] = RequestInternalWrapperFunction(HttpService)
					}
				}, {
					FocusNavigationCoreScriptsWrapper = ReactModule.createElement(FocusRoot, {
						isIsolated = true,
						isAutoFocusRoot = true,
						frameProps = { Size = UDim2.fromScale(1, 1) },
						surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay
					}, {
						DynamicReport = ReactModule.createElement(DynamicReportContainerModule, {
							abuseVector = p1.abuseVector,
							targetId = p1.targetId,
							onClose = p1.onClose
						})
					})
				})
			})
		})
	})
end