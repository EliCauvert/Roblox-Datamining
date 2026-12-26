-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local AnalyticsServiceModule = require(ProfileQRCode.Analytics.AnalyticsService)
local AnalyticsModule = require(ProfileQRCode.Analytics)
local ReactModule = require(Parent.React)
local UseLocalUserIdFunction = require(Parent.RobloxAppHooks).useLocalUserId
local ProfileQRCodePageModule = require(ProfileQRCode.Components.ProfileQRCodePage.ProfileQRCodePage)

return function(p1)
	-- upvalues: AnalyticsModule (copy), AnalyticsServiceModule (copy), UseLocalUserIdFunction (copy), ReactModule (copy), ProfileQRCodePageModule (copy)
	local SetupFireEventResult = AnalyticsModule.setupFireEvent({
		analytics = if p1.analyticsService then p1.analyticsService else AnalyticsServiceModule,
		infoForAllEvents = { uid = UseLocalUserIdFunction(), source = p1.source }
	})
	
	return ReactModule.createElement(AnalyticsModule.Context.Provider, { value = { fireEvent = SetupFireEventResult } }, {
		Window = ReactModule.createElement(ProfileQRCodePageModule, {
			appStorageService = p1.appStorageService,
			robloxEventReceiver = p1.robloxEventReceiver,
			onClose = p1.onClose,
			openQrCodeScanner = p1.openQrCodeScanner
		})
	})
end