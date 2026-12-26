-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("ProfilePlatformCommon").Parent
local InputUiModule = require(Parent.InputUi)
local UseScreenSizeFunction = require(Parent.RobloxAppHooks).useScreenSize
local UseSelectorFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local GetSafeAreaSizeFunction = InputUiModule.getSafeAreaSize
local UseNavBarSizeFunction = require(Parent.AppNavBar).useNavBarSize
local FFlagProfilePlatformNewProfileHeader = require(Parent.SharedFlags).FFlagProfilePlatformNewProfileHeader

return function(): number
	-- upvalues: UseScreenSizeFunction (copy), UseSelectorFunction (copy), GetSafeAreaSizeFunction (copy), UseNavBarSizeFunction (copy), FFlagProfilePlatformNewProfileHeader (copy)
	local SafeAreaSize = GetSafeAreaSizeFunction(UseScreenSizeFunction(), (UseSelectorFunction(function(p1)
		return p1.GlobalGuiInset
	end)))
	local IsOffsetBelow = SafeAreaSize.Y.Offset < SafeAreaSize.X.Offset
	local UseNavBarSizeResult = UseNavBarSizeFunction()
	
	return if FFlagProfilePlatformNewProfileHeader and IsOffsetBelow then math.max(456, (math.floor((SafeAreaSize.X.Offset - UseNavBarSizeResult) / 3))) else math.min(SafeAreaSize.X.Offset, 640)
end