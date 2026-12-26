-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local ResponsiveModule = require(Parent.Responsive)
local RobloxAppEnumsModule = require(Parent.RobloxAppEnums)
local UseAppPolicyFunction = require(Parent.UniversalAppPolicy).useAppPolicy
local UseDeviceTypeFunction = require(Parent.RobloxAppHooks).useDeviceType
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSocialCarouselUseConsolePolicyForCta = SharedFlagsModule.FFlagSocialCarouselUseConsolePolicyForCta
local FFlagMobileGameJoinCardGamepadSupport = SharedFlagsModule.FFlagMobileGameJoinCardGamepadSupport
local FFlagDesktopGameJoinCardGamepadSupport = SharedFlagsModule.FFlagDesktopGameJoinCardGamepadSupport
local FFlagConsoleOpenMobileGameJoinCard = SharedFlagsModule.FFlagConsoleOpenMobileGameJoinCard
local FFlagConsoleOpenGameJoinCard = SharedFlagsModule.FFlagConsoleOpenGameJoinCard
local DeviceType = RobloxAppEnumsModule.DeviceType
local JoinCardSurfaceModule = require(GameJoinCard.Enums.JoinCardSurface)

local function resolveJoinCardSurface(p1)
	-- upvalues: ResponsiveModule (copy), FFlagSocialCarouselUseConsolePolicyForCta (copy), FFlagMobileGameJoinCardGamepadSupport (copy), FFlagDesktopGameJoinCardGamepadSupport (copy), DeviceType (copy), FFlagConsoleOpenMobileGameJoinCard (copy), JoinCardSurfaceModule (copy), FFlagConsoleOpenGameJoinCard (copy)
	local IsPreferredInputMatch = p1.preferredInput == ResponsiveModule.Input.Directional
	local DeviceType1 = p1.deviceType
	local UseConsoleGameJoinCard = if FFlagSocialCarouselUseConsolePolicyForCta or FFlagMobileGameJoinCardGamepadSupport then (not FFlagDesktopGameJoinCardGamepadSupport or DeviceType1 ~= DeviceType.Desktop) and p1.useConsoleGameJoinCard else (not FFlagDesktopGameJoinCardGamepadSupport or DeviceType1 ~= DeviceType.Desktop) and IsPreferredInputMatch
	local IsDeviceTypeMatch: boolean = DeviceType1 == DeviceType.Phone or DeviceType1 == DeviceType.Tablet
	local IsDeviceTypeMatch1 = FFlagMobileGameJoinCardGamepadSupport and IsDeviceTypeMatch or p1.preferredInput == ResponsiveModule.Input.Touch or FFlagConsoleOpenMobileGameJoinCard and UseConsoleGameJoinCard
	
	return {
		surface = if UseConsoleGameJoinCard and (not FFlagConsoleOpenMobileGameJoinCard or not IsDeviceTypeMatch1) and not FFlagConsoleOpenGameJoinCard then JoinCardSurfaceModule.ConsoleMenu elseif IsDeviceTypeMatch1 then JoinCardSurfaceModule.MobileSheet else JoinCardSurfaceModule.DesktopPopover,
		preferredInput = p1.preferredInput,
		isPhoneOrTablet = IsDeviceTypeMatch,
		isDirectionalInput = IsPreferredInputMatch,
		isConsoleCard = if FFlagDesktopGameJoinCardGamepadSupport then if FFlagConsoleOpenGameJoinCard then UseConsoleGameJoinCard else IsPreferredInputMatch and DeviceType1 ~= DeviceType.Desktop elseif FFlagConsoleOpenGameJoinCard then UseConsoleGameJoinCard else IsPreferredInputMatch
	}
end

return {
	resolveJoinCardSurface = resolveJoinCardSurface,
	useJoinCardSurface = function()
		-- upvalues: FFlagMobileGameJoinCardGamepadSupport (copy), FFlagDesktopGameJoinCardGamepadSupport (copy), UseDeviceTypeFunction (copy), ResponsiveModule (copy), FFlagSocialCarouselUseConsolePolicyForCta (copy), UseAppPolicyFunction (copy), resolveJoinCardSurface (copy)
		return (resolveJoinCardSurface({
			deviceType = if FFlagMobileGameJoinCardGamepadSupport or FFlagDesktopGameJoinCardGamepadSupport then UseDeviceTypeFunction() else nil,
			preferredInput = ResponsiveModule.usePreferredInput(),
			useConsoleGameJoinCard = if FFlagSocialCarouselUseConsolePolicyForCta or FFlagMobileGameJoinCardGamepadSupport then UseAppPolicyFunction(function(p1)
				return p1.getUseConsoleGameJoinCard()
			end) else false
		}))
	end
}