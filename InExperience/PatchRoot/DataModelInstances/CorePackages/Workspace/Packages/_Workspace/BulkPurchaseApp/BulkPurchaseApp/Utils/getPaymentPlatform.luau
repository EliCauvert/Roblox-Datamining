-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local UserInputService = game:GetService("UserInputService")
local VRService = game:GetService("VRService")
local PaymentPlatformEnumModule = require(script:FindFirstAncestor("BulkPurchaseApp").Enums.PaymentPlatformEnum)

return function()
	-- upvalues: UserInputService (copy), PaymentPlatformEnumModule (copy), VRService (copy)
	local Platform = UserInputService:GetPlatform()
	
	return if Platform == Enum.Platform.Windows or Platform == Enum.Platform.OSX or Platform == Enum.Platform.Linux then PaymentPlatformEnumModule.Desktop elseif Platform == Enum.Platform.IOS or Platform == Enum.Platform.Android or Platform == Enum.Platform.UWP then PaymentPlatformEnumModule.Mobile elseif Platform == Enum.Platform.XBoxOne or Platform == Enum.Platform.XBox360 or Platform == Enum.Platform.PS3 or Platform == Enum.Platform.PS4 or Platform == Enum.Platform.PS5 then PaymentPlatformEnumModule.Console elseif VRService:IsVRAppBuild() then PaymentPlatformEnumModule.VR else PaymentPlatformEnumModule.Unknown
end