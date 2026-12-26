-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 8.9ms ]]

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local FFlagResponsiveUnitsDeprecateTenFoot = require(CorePackages.Workspace.Packages.SharedFlags).FFlagResponsiveUnitsDeprecateTenFoot
local NoFFlagResponsiveUnitsDeprecateTenFoot: boolean = require(game:GetService("CoreGui"):WaitForChild("RobloxGui").Modules.TenFootInterface):IsEnabled() and not FFlagResponsiveUnitsDeprecateTenFoot
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local DarkTheme = require(CorePackages.Workspace.Packages.Style).Themes.DarkTheme
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local Images = UIBloxModule.App.ImageSet.Images
local GetIconSize = UIBloxModule.App.ImageSet.getIconSize
local IconSize = UIBloxModule.App.ImageSet.Enum.IconSize
local GetUIScaleFunction = require(CorePackages.Workspace.Packages.Display).GetDisplayStore(false).getUIScale
local InGameMenu = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants.InGameMenu
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local Map = {
	[Enum.FontSize.Size14] = Enum.FontSize.Size11,
	[Enum.FontSize.Size18] = Enum.FontSize.Size14,
	[Enum.FontSize.Size24] = Enum.FontSize.Size18,
	[Enum.FontSize.Size36] = Enum.FontSize.Size28,
	[Enum.FontSize.Size48] = Enum.FontSize.Size36
}
local _Color3 = Color3.fromRGB(0, 0, 0)
local Default = AppFonts.default:getDefault()
local Entry = Map[Enum.FontSize.Size24]
local IgmConfig = {
	MenuContainer = { Transparency = 0.2, Color = Color3.new(0, 0, 0) },
	IGM_TabSelection = { Transparency = 0, Color = Color3.new(1, 1, 1) },
	White = { Transparency = 0, Color = Color3.new(1, 1, 1) },
	IGM_Background = { Transparency = 1, Color = Color3.fromRGB(0, 0, 0) },
	IGM_Button = { Transparency = 1, Color = Color3.fromRGB(0, 0, 0) },
	IGM_ButtonNonInteractable = { Transparency = 0, Color = Color3.fromRGB(100, 100, 100) },
	IGM_ButtonHover = { Transparency = 0, Color = Color3.fromRGB(56, 57, 59) },
	IGM_Stroke = {
		Transparency = 0,
		Color = Color3.new(0.776, 0.776, 0.776)
	},
	IGM_Selected = { Transparency = 0, Color = Color3.fromRGB(217, 217, 217) },
	Player_RowSelection = {
		Transparency = 0.9,
		Color = Color3.new(0.396, 0.4, 0.408)
	}
}
local Data = {
	Confirmation_Font = {
		TextSize = 28.584000000000003,
		Font = AppFonts.default:getBold(),
		RelativeSize = Map[Enum.FontSize.Size36]
	},
	Button_Font = {
		TextSize = 17.468,
		Font = AppFonts.default:getMedium(),
		RelativeSize = Map[Enum.FontSize.Size24]
	},
	Username = {
		RelativeSize = if NoFFlagResponsiveUnitsDeprecateTenFoot then Map[Enum.FontSize.Size24] else Map[Enum.FontSize.Size18]
	},
	DisplayName = {
		RelativeSize = if NoFFlagResponsiveUnitsDeprecateTenFoot then Enum.FontSize.Size24 else Enum.FontSize.Size18,
		Font = AppFonts.default:getMedium()
	},
	Settings_Font = { Font = AppFonts.default:getDefault() },
	Help_Title_Font = {
		Font = AppFonts.default:getMedium(),
		RelativeSize = Map[Enum.FontSize.Size18]
	},
	Help_Text_Font = {
		TextSize = 14.292000000000002,
		Font = AppFonts.default:getDefault(),
		RelativeSize = Map[Enum.FontSize.Size18]
	},
	Help_Gamepad_Font = { Font = AppFonts.default:getMedium() },
	Help_Touch_Font = {
		Font = AppFonts.default:getBold(),
		RelativeSize = Map[Enum.FontSize.Size14]
	},
	Game_Settings_Font = {
		Font = AppFonts.default:getDefault(),
		RelativeSize = Map[Enum.FontSize.Size24]
	},
	Conversation_Details_Font = { TextSize = 12.704, Font = AppFonts.default:getDefault() },
	Utility_Text_Font = { TextSize = 17.468, Font = AppFonts.default:getDefault() },
	Utility_Text_Small_Font = { TextSize = 12.704, Font = AppFonts.default:getDefault() },
	Utility_Row_Small_Font = { TextSize = 12.704, Font = AppFonts.default:getDefault() },
	Utility_Row_Font = {
		Font = AppFonts.default:getMedium(),
		TextSize = if game:DefineFastFlag("IncreaseUtilityRowTextSizeConsole", false) and NoFFlagResponsiveUnitsDeprecateTenFoot then 19.056 else 12.704
	},
	Back_Button_Font = { TextSize = 19.056, Font = AppFonts.default:getSemibold() },
	Semibold_Font = { Font = AppFonts.default:getSemibold() },
	Bold_Font = { Font = AppFonts.default:getMedium() }
}
setmetatable(IgmConfig, {
	__index = function(_, p1)
		-- upvalues: DarkTheme (copy)
		return DarkTheme[p1]
	end
})
local Config = {
	SETTINGS_SHIELD = "IGM_Background",
	SETTINGS_SHIELD_TRANSPARENCY = "IGM_Background",
	SELECTION_TEXT_COLOR_NORMAL = "White",
	SELECTION_TEXT_COLOR_HIGHLIGHTED = "White",
	HubBarContainer = "IGM_Background",
	HubBarContainerTransparency = "IGM_Background",
	HubBarContainerHover = "IGM_Background",
	DarkenBackground = "Overlay",
	PlayerRowFrame = "BackgroundDefault",
	PlayerRowSelection = "Player_RowSelection",
	TabSelection = "IGM_TabSelection",
	DefaultButton = "IGM_Button",
	DefaultButtonHover = "IGM_ButtonHover",
	DefaultButtonStroke = "SecondaryDefault",
	WhiteButtonText = "SecondaryContent",
	MenuContainer = "BackgroundUIContrast",
	ControlInputText = "SystemPrimaryDefault",
	ControlInputStroke = "Divider",
	ControlInputBackground = "BackgroundDefault",
	ControlInputFocusedStroke = "IGM_TabSelection",
	InputActionBackground = "BackgroundUIDefault",
	IconButton = "UIDefault",
	IconButtonHover = "BackgroundOnHover",
	ImageButton = "Divider",
	RowFrameBackground = "BackgroundDefault",
	DropdownListBg = "BackgroundUIDefault",
	DropdownListFocusBg = "UIDefault",
	SELECTED_COLOR = "IGM_Selected",
	NON_SELECTED_COLOR = "BackgroundUIDefault",
	NotInteractableSelection = "UIEmphasis",
	Confirmation = "Confirmation_Font",
	Button = "Button_Font",
	SettingsHub = "Settings_Font",
	HelpTitle = "Help_Title_Font",
	HelpText = "Help_Text_Font",
	HelpGamepad = "Help_Gamepad_Font",
	HelpTouch = "Help_Touch_Font",
	GameSettings = "Game_Settings_Font",
	ConversationDetails = "Conversation_Details_Font",
	UtilityText = "Utility_Text_Font",
	UtilityRow = "Utility_Row_Font",
	UtilityRowSmall = "Utility_Row_Small_Font",
	UtilityTextSmall = "Utility_Text_Small_Font",
	BackButton = "Back_Button_Font",
	Semibold = "Semibold_Font",
	Bold = "Bold_Font",
	ShareLinkTitle = "Utility_Text_Font",
	ButtonNonInteractable = "IGM_ButtonNonInteractable"
}

local function getViewportSize()
	if _G.__TESTEZ_RUNNING_TEST__ then
		return Vector2.new(1024, 1024)
	else
		return if workspace.CurrentCamera then if workspace.CurrentCamera.ViewportSize == Vector2.new(0, 0) or workspace.CurrentCamera.ViewportSize == Vector2.new(1, 1) then nil else workspace.CurrentCamera.ViewportSize else nil
	end
end

local ViewportSize = getViewportSize()
local IsYBelow: boolean = ViewportSize and (UserInputService.TouchEnabled and (ViewportSize.Y < 500 or ViewportSize.X < 700))
local PaddingInfo = {
	PaddingTop = UDim.new(0, 0),
	PaddingLeft = UDim.new(0, InGameMenu.HubPaddingX),
	PaddingRight = UDim.new(0, InGameMenu.HubPaddingX),
	PaddingBottom = UDim.new(0, InGameMenu.HubPaddingBottom)
}
local PaddingConfig = {
	PaddingTop = UDim.new(0, 0),
	PaddingLeft = UDim.new(0, 12),
	PaddingRight = UDim.new(0, 12),
	PaddingBottom = UDim.new(0, 12)
}
local Properties = {
	AnchorPoint = Vector2.new(0.5, 0.5),
	Position = UDim2.new(0.5, 0, 0.5, 10),
	Size = UDim2.new(0, 0, 0, 0),
	AutomaticSize = Enum.AutomaticSize.XY
}
local Properties1 = {
	AnchorPoint = Vector2.new(0.5, 1),
	Position = UDim2.new(0.5, 0, 1, 8),
	Size = UDim2.new(0, 0, 0, 0),
	AutomaticSize = Enum.AutomaticSize.XY
}

return {
	DefaultScrollBarThickness = 1,
	DefaultStokeThickness = 1,
	TabHeaderIconPadding = 5,
	ExtraPageBottomPaddingMobile = 48,
	ButtonHeight = 36,
	LargeButtonHeight = 48,
	SelectorArrowButtonWidth = 32,
	platformNameTextSize = 18,
	DefaultCornerRadius = UDim.new(0, 8),
	MenuContainerCornerRadius = UDim.new(0, 10),
	AlwaysShowBottomBar = function(): boolean
		-- upvalues: IsYBelow (ref)
		return not IsYBelow
	end,
	UseInspectAndBuyPanel = function()
		-- upvalues: IsYBelow (ref)
		return IsYBelow
	end,
	HubPadding = function()
		-- upvalues: getViewportSize (copy), UserInputService (copy), PaddingConfig (copy), PaddingInfo (copy)
		local function v26(): boolean --[[ Line: 300 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: getViewportSize (upval), UserInputService (upval)
			local ViewportSize = getViewportSize()
			
			return ViewportSize and (UserInputService.TouchEnabled and (ViewportSize.Y < 500 or ViewportSize.X < 700))
		end
		
		
		local Enabled: boolean = v26()
		
		return if Enabled then PaddingConfig else PaddingInfo
	end,
	MenuContainerPosition = function(p1)
		-- upvalues: IsInExperienceUIVREnabled (copy), IsYBelow (ref), Properties1 (copy), Properties (copy)
		if IsInExperienceUIVREnabled and p1 then
			local MenuContainerPositionOverride = p1:getMenuContainerPositionOverride()
			
			if MenuContainerPositionOverride then
				return MenuContainerPositionOverride
			end
		end
		return if IsYBelow then Properties1 else Properties
	end,
	Images = Images,
	getIconSize = GetIconSize,
	IconSize = IconSize,
	SHIELD_INACTIVE_POSITION = UDim2.new(0, 0, 1, 36),
	viewportResized = function()
		-- upvalues: ViewportSize (ref), getViewportSize (copy), IsYBelow (ref), UserInputService (copy)
		ViewportSize = getViewportSize()
		IsYBelow = ViewportSize and (UserInputService.TouchEnabled and (ViewportSize.Y < 500 or ViewportSize.X < 700))
	end,
	color = function(p1, p2)
		-- upvalues: Config (copy), IgmConfig (copy), _Color3 (copy)
		local Setting = Config[p1] or p1
		
		return if IgmConfig[Setting] then IgmConfig[Setting].Color else p2 or _Color3
	end,
	transparency = function(p1, p2)
		-- upvalues: Config (copy), IgmConfig (copy)
		local Setting = Config[p1] or p1
		
		return if IgmConfig[Setting] then IgmConfig[Setting].Transparency else p2 or 0
	end,
	font = function(p1, p2)
		-- upvalues: Default (copy), Config (copy), Data (copy)
		if p2 then
			local Setting = Config[p2] or p2
			
			return if Data[Setting] then Data[Setting].Font else p1 or Default
		else
			return Default
		end
	end,
	fontSize = function(p1, p2)
		-- upvalues: Map (copy), Config (copy), Data (copy), Entry (copy)
		if p2 then
			local Setting = Config[p2] or p2
			
			return if Data[Setting] then Data[Setting].RelativeSize else p1 or Entry
		else
			return Map[p1]
		end
	end,
	textSize = function(A: number, Str: string)
		-- upvalues: GetUIScaleFunction (copy), IsYBelow (ref), Config (copy), Data (copy)
		local UIScale = GetUIScaleFunction(false)
		
		if not Str then
			return A * 0.794 * UIScale
		end
		if IsYBelow and Str == "UtilityRow" then
			Str = "UtilityRowSmall"
		elseif IsYBelow and Str == "UtilityText" then
			Str = "UtilityTextSmall"
		end
		local Setting = Config[Str] or Str
		
		return if A == nil then if Data[Setting] and Data[Setting].TextSize then Data[Setting].TextSize else A * 0.794 or 19 elseif Data[Setting] and Data[Setting].TextSize then Data[Setting].TextSize * UIScale else A * 0.794 * UIScale
	end,
	hydrateLabel = function(Label, p1, p2)
		-- upvalues: Config (copy), IgmConfig (copy), Data (copy)
		local Setting = Config[p1] or p1
		
		if IgmConfig[Setting] then
			local IgmSetting = IgmConfig[Setting]
			Label.TextColor3 = IgmSetting.Color
			Label.TextTransparency = IgmSetting.Transparency
		end
		if Data[p2] then
			local Entry = Data[Setting]
			Label.Font = Entry.RelativeSize * 19.2
			Label.TextSize = Entry.TextSize
		end
	end,
	platformNameIconSize = UDim2.fromOffset(36, 36),
	selectionCursor = IgmConfig.SelectionCursor
}