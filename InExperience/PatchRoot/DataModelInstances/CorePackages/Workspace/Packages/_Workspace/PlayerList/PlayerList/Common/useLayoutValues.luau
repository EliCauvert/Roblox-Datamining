-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script.Parent.Parent.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local FoundationModule = require(Parent.Foundation)
local UseScaledValueFunction = FoundationModule.Hooks.useScaledValue
local UseTokensFunction = FoundationModule.Hooks.useTokens
local LayoutValuesContextModule = require(script.Parent.LayoutValuesContext)

return function()
	-- upvalues: ReactModule (copy), LayoutValuesContextModule (copy), UseTokensFunction (copy), UseScaledValueFunction (copy), CryoModule (copy)
	local UseContextResult = ReactModule.useContext(LayoutValuesContextModule)
	local UseTokensResult = UseTokensFunction()
	local UseScaledValueResultRatio = UseScaledValueFunction(UseContextResult.PlayerDropDownSizeX * 10) / 10
	local UseScaledValueResultRatio1 = UseScaledValueFunction((UseContextResult.EntryBaseSizeX or 150) * 10) / 10
	local Size100 = UseTokensResult.Size.Size_100
	
	return CryoModule.Dictionary.join(UseContextResult, {
		PlayerListSizeMin = UseScaledValueFunction(500),
		PlayerListSizeMax = UseScaledValueFunction(600),
		ContainerPadding = Size100,
		ContainerPosition = UDim2.new(1, -Size100, 0, Size100),
		ExtraContainerPadding = UseTokensResult.Size.Size_400,
		PlayerDropDownSizeX = UseScaledValueResultRatio,
		PlayerDropDownOffset = UseTokensResult.Size.Size_100,
		EntryBaseSizeX = if UseContextResult.EntryBaseSizeX then UseScaledValueResultRatio1 else nil,
		EntrySizeIncreasePerStat = UseTokensResult.Size.Size_300,
		PlayerEntrySizeY = UseTokensResult.Size.Size_1000,
		TeamEntrySizeY = UseTokensResult.Size.Size_600,
		TeamNameTextSize = UseTokensResult.FontSize.FontSize_300,
		StatEntrySizeX = UseTokensResult.Size.Size_1600,
		TitleBarTextSize = UseTokensResult.FontSize.FontSize_250,
		TitleBarSizeY = UseTokensResult.Size.Size_500,
		PlayerIconSize = UDim2.new(0, UseTokensResult.Size.Size_400, 0, UseTokensResult.Size.Size_400),
		InitalPlayerEntryPadding = UseTokensResult.Size.Size_300,
		PlayerEntryPadding = UseTokensResult.Size.Size_300,
		PlayerEntryNamePadding = UseTokensResult.Size.Size_100,
		StatTextPadding = UseTokensResult.Size.Size_100,
		PlayerNameSize = UDim2.new(1, -UseTokensResult.Size.Size_900, 1, 0),
		PlayerNameTextSize = UseTokensResult.FontSize.FontSize_300,
		StatTextSize = UseTokensResult.FontSize.FontSize_300,
		ScrollBarOffset = UseTokensResult.Size.Size_100,
		ScrollBarSize = UseTokensResult.Size.Size_200,
		PlayerDropDownSizeXMobile = UseScaledValueFunction(UseContextResult.PlayerDropDownSizeXMobile * 10) / 10,
		ScrollBarSizeMobile = UseTokensResult.Size.Size_50,
		PlayerNameSizeXMobile = UseScaledValueFunction(UseContextResult.PlayerNameSizeXMobile * 10) / 10,
		PlayerIconSizeMobile = UDim2.fromOffset(UseTokensResult.Size.Size_500, UseTokensResult.Size.Size_500),
		PlayerNameTextSizeMobile = UseTokensResult.FontSize.FontSize_350,
		StatTextSizeMobile = UseTokensResult.FontSize.FontSize_350,
		PlayerNamePaddingXMobile = UseTokensResult.Size.Size_350,
		TeamEntryTextPadding = UseTokensResult.Size.Size_400,
		TeamEntryTextPaddingMobile = UseTokensResult.Size.Size_350,
		PlayerIconBackgroundSize = UDim2.new(0, 66, 0, 66),
		DropDownButtonSizeY = UseTokensResult.Size.Size_1400,
		DropDownButtonTextSize = UseTokensResult.FontSize.FontSize_400,
		DropDownPadding = UseTokensResult.Size.Size_250,
		DropDownRightOptionSize = UseTokensResult.Size.Size_1400,
		DropDownIconSize = UseTokensResult.Size.Size_900,
		DropDownHeaderSizeY = UseTokensResult.Size.Size_2000,
		DropDownHeaderBackgroundSize = UseTokensResult.Size.Size_1800,
		DropDownHeaderDisplayNameTextSize = UseTokensResult.FontSize.FontSize_400,
		DropDownHeaderPlayerNameTextSize = UseTokensResult.FontSize.FontSize_300,
		DropDownScreenSidePadding = Size100,
		PlayerScrollListSizeTwoTabsOnLegacy = UDim2.new(1, 0, 1, -UseTokensResult.Size.Size_1100)
	})
end