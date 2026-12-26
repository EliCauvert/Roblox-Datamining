-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local InputUiModule = require(Parent.InputUi)
local UseScreenSizeFunction = require(Parent.RobloxAppHooks).useScreenSize
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GetSafeAreaSizeFunction = InputUiModule.getSafeAreaSize
local UseNavBarSizeFunction = require(Parent.AppNavBar).useNavBarSize
local ConstantsModule = require(ProfilePlatform.Common.Constants)

return function(p1): number
	-- upvalues: UseScreenSizeFunction (copy), UseSelectorFunction (copy), GetSafeAreaSizeFunction (copy), UseNavBarSizeFunction (copy), ConstantsModule (copy)
	local SafeAreaSize = GetSafeAreaSizeFunction(UseScreenSizeFunction(), (UseSelectorFunction(function(p2)
		return p2.GlobalGuiInset
	end)))
	local UseNavBarSizeResult = UseNavBarSizeFunction()
	
	return if p1 then math.max(ConstantsModule.MINIMUN_CONTAINER_WIDTH, (math.floor((SafeAreaSize.X.Offset - UseNavBarSizeResult) / 3))) else math.min(SafeAreaSize.X.Offset, ConstantsModule.MAXIMUM_CONTAINER_WIDTH)
end