-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 17.6ms ]]

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local FFlagEnableMenuTrailingBadge = SharedFlagsModule.FFlagEnableMenuTrailingBadge
local FFlagAllowGrayUnsupportedFeatures = SharedFlagsModule.FFlagAllowGrayUnsupportedFeatures
local AvatarSwitcherHamburgerExposure = game:DefineFastFlag("AvatarSwitcherHamburgerExposure", false)
local AvatarSwitcherIXPLayer = game:DefineFastString("AvatarSwitcherIXPLayer", "UIEcosystem.User.Migration")
local FFlagUnibarMenuOpenSubmenu = require(script.Parent.Parent.Parent.Flags).FFlagUnibarMenuOpenSubmenu
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local ReactModule = require(CorePackages.Packages.React)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local GamepadUtils = if FFlagEnableConsoleExpControls then require(CorePackages.Workspace.Packages.InputUi).Gamepad.GamepadUtils else nil
local StyledTextLabel = UIBloxModule.App.Text.StyledTextLabel
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local Interactable = UIBloxModule.Core.Control.Interactable
local ControlState = UIBloxModule.Core.Control.Enum.ControlState
local VerticalScrollView = UIBloxModule.App.Container.VerticalScrollView
local ScrollBarType = UIBloxModule.App.Container.Enum.ScrollBarType
local ReactOtterModule = require(CorePackages.Packages.ReactOtter)
local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
local FoundationModule = require(CorePackages.Packages.Foundation)
local UseCursorFunction = FoundationModule.Hooks.useCursor
local ServiceModule = require(ChromeShared.Service)
local ChromeModule = require(CorePackages.Workspace.Packages.Chrome)
local ViewportUtilModule = require(ChromeShared.Service.ViewportUtil)
local ConstantsModule = require(ChromeShared.Unibar.Constants)
local MenuIconContextModule = if FFlagEnableConsoleExpControls then require(ChromeShared.Parent.Parent.TopBar.Components.MenuIconContext) else nil
local SubMenuContextModule = require(ChromeShared.Unibar.SubMenuContext)
local MenuTrailingBadgeModule = if FFlagEnableMenuTrailingBadge then require(ChromeShared.Unibar.MenuTrailingBadge) else nil
local UnibarStyle = ChromeModule.UnibarStyle
local UserInputService = game:GetService("UserInputService")
local UseChromeMenuItemsModule = require(ChromeShared.Hooks.useChromeMenuItems)
local UseObservableValueModule = require(ChromeShared.Hooks.useObservableValue)
local UseTopbarInsetHeightModule = require(ChromeShared.Hooks.useTopbarInsetHeight)
local UseMappedObservableValueModule = require(ChromeShared.Hooks.useMappedObservableValue)
local FixChromeIntegrationLayoutBug = game:DefineFastFlag("FixChromeIntegrationLayoutBug", false)
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local IsInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local UIManager = if IsInExperienceUIVREnabled then require(CorePackages.Workspace.Packages.VrSpatialUi).UIManager else nil
local IconHostModule = require(ChromeShared.Unibar.ComponentHosts.IconHost)
local RoundedSlot = FoundationModule.Enums.CursorType.RoundedSlot
local _Vector2 = Vector2.new(0, 0)
local Ancestors = {}

local function isOverDisabledRow(Vector): boolean
	-- upvalues: CoreGui (copy), Ancestors (copy)
	for _, Value in CoreGui:GetGuiObjectsAtPosition(Vector.X, Vector.Y) do
		for Ancestor in Ancestors do
			if Value == Ancestor or Value:IsDescendantOf(Ancestor) then
				return true
			end
		end
	end
	return false
end

local Items = {}
local v1 = nil

function MenuRow(Integration)
	-- upvalues: UseStyleFunction (copy), FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule (copy), ReactModule (copy), SubMenuContextModule (copy), FFlagEnableConsoleExpControls (copy), MenuIconContextModule (copy), ControlState (copy), FFlagEnableMenuTrailingBadge (copy), FFlagAllowGrayUnsupportedFeatures (copy), Ancestors (copy), ServiceModule (copy), GuiService (copy), StyledTextLabel (copy), IconHostModule (copy), MenuTrailingBadgeModule (copy), IsInExperienceUIVREnabled (copy), InExperienceUIVRIXP (copy), UIManager (ref), Interactable (copy), UseCursorFunction (copy), RoundedSlot (copy), FixChromeIntegrationLayoutBug (copy)
	local Theme = UseStyleFunction().Theme
	local Properties = { Transparency = 1, Color = Color3.new(0, 0, 0) }
	local IconSize = nil
	local SubMenuRowHeight = nil
	local SubmenuRowLabelFont = nil
	local SubmenuPaddingLeft = nil
	local SubmenuRowCornerRadius = nil
	local SubmenuPaddingRight = nil
	local SubmenuRowPadding = nil
	
	if FFlagTokenizeUnibarConstantsWithStyleProvider then
		local UseResult = UnibarStyle.use()
		IconSize = UseResult.ICON_SIZE
		SubMenuRowHeight = UseResult.SUB_MENU_ROW_HEIGHT
		SubmenuPaddingLeft = UseResult.SUBMENU_PADDING_LEFT
		SubmenuPaddingRight = UseResult.SUBMENU_PADDING_RIGHT
		SubmenuRowLabelFont = UseResult.SUBMENU_ROW_LABEL_FONT
		SubmenuRowPadding = UseResult.SUBMENU_ROW_PADDING
		SubmenuRowCornerRadius = UseResult.SUBMENU_ROW_CORNER_RADIUS
	else
		IconSize = ConstantsModule.ICON_SIZE
		SubMenuRowHeight = ConstantsModule.SUB_MENU_ROW_HEIGHT
		SubmenuPaddingLeft = ConstantsModule.SUBMENU_PADDING_LEFT
		SubmenuPaddingRight = ConstantsModule.SUBMENU_PADDING_RIGHT
		SubmenuRowLabelFont = ConstantsModule.SUBMENU_ROW_LABEL_FONT
		SubmenuRowPadding = ConstantsModule.SUBMENU_ROW_PADDING
		SubmenuRowCornerRadius = ConstantsModule.SUBMENU_ROW_CORNER_RADIUS
	end
	local UseContextResult = ReactModule.useContext(SubMenuContextModule)
	local UseContextResult1 = if FFlagEnableConsoleExpControls then ReactModule.useContext(MenuIconContextModule) else nil
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(Properties)
	local UseResult = ReactModule.useCallback(function(_, Hover)
		-- upvalues: ControlState (upval), UseBindingResult2 (copy), Theme (copy), Properties (copy)
		if Hover == ControlState.Pressed then
			UseBindingResult2(Theme.BackgroundOnPress)
			
			return
		end
		if Hover == ControlState.Hover then
			UseBindingResult2(Theme.BackgroundOnHover)
		else
			UseBindingResult2(Properties)
		end
	end)
	local MenuTrailingBadgeConfig = if FFlagEnableMenuTrailingBadge then Integration.integration.menuTrailingBadgeConfig else nil
	local IsIsDisabled: boolean = FFlagAllowGrayUnsupportedFeatures and Integration.integration.isDisabled == true
	local UseRefResult = if FFlagAllowGrayUnsupportedFeatures then ReactModule.useRef(nil) else nil
	
	if FFlagAllowGrayUnsupportedFeatures then
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult (copy), IsIsDisabled (copy), Ancestors (upval)
			local Current = if UseRefResult then UseRefResult.current else nil
			
			if IsIsDisabled and Current then
				Ancestors[Current] = true
				
				return function()
					-- upvalues: Ancestors (upval), Current (copy)
					Ancestors[Current] = nil
				end
			else
				return nil
			end
		end, { IsIsDisabled })
	end
	local UseResult1 = ReactModule.useCallback(function()
		-- upvalues: FFlagAllowGrayUnsupportedFeatures (upval), IsIsDisabled (copy), Integration (copy), FFlagEnableConsoleExpControls (upval), ServiceModule (upval), GuiService (upval)
		if FFlagAllowGrayUnsupportedFeatures and IsIsDisabled then
			if Integration.integration.disabledActivated then
				Integration.integration.disabledActivated(Integration.integration)
			end
		elseif FFlagEnableConsoleExpControls then
			ServiceModule:disableFocusNav()
			GuiService.SelectedCoreObject = nil
			ServiceModule:setShortcutBar(nil)
			ServiceModule:selectedItem():set(nil)
			Integration.activated()
		else
			Integration.activated()
		end
	end, if FFlagAllowGrayUnsupportedFeatures then {
		Integration.id,
		Integration.activated,
		Integration.integration,
		IsIsDisabled
	} else { Integration.id })
	local Element = ReactModule.createElement(StyledTextLabel, {
		lineHeight = 1,
		fluidSizing = true,
		richText = true,
		size = if FFlagEnableMenuTrailingBadge then UDim2.fromScale(1, 1) else UDim2.new(1, -IconSize - SubmenuPaddingLeft - SubmenuPaddingRight, 1, 0),
		fontStyle = SubmenuRowLabelFont,
		colorStyle = if UseContextResult then {
			Color = Theme.TextEmphasis.Color,
			Transparency = UseContextResult:map(function(A: number): number
				-- upvalues: FFlagAllowGrayUnsupportedFeatures (upval), IsIsDisabled (copy)
				return if FFlagAllowGrayUnsupportedFeatures and IsIsDisabled then 1 - A * 0.5 else 1 - A
			end)
		} elseif FFlagAllowGrayUnsupportedFeatures and IsIsDisabled then {
			Color = Theme.TextEmphasis.Color,
			Transparency = 1 - (1 - Theme.TextEmphasis.Transparency) * 0.5
		} else Theme.TextEmphasis,
		text = Integration.integration.label,
		textTruncate = Enum.TextTruncate.AtEnd,
		textXAlignment = Enum.TextXAlignment.Left
	})
	local Element1 = ReactModule.createElement(ReactModule.Fragment, nil, {
		UIPadding = ReactModule.createElement("UIPadding", {
			PaddingLeft = UDim.new(0, SubmenuPaddingLeft),
			PaddingRight = UDim.new(0, SubmenuPaddingRight)
		}),
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, SubmenuRowPadding)
		}),
		IconHost = ReactModule.createElement(IconHostModule, { disableButtonBehaviors = true, integration = Integration }),
		Label = if FFlagEnableMenuTrailingBadge then ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			Size = UDim2.fromScale(0, 1)
		}, {
			UIFlexItem = ReactModule.createElement("UIFlexItem", { FlexMode = Enum.UIFlexMode.Fill }),
			StyledTextLabel = Element
		}) else Element,
		TrailingBadge = if FFlagEnableMenuTrailingBadge and MenuTrailingBadgeConfig then ReactModule.createElement(MenuTrailingBadgeModule, {
			integrationId = Integration.integration.id,
			config = MenuTrailingBadgeConfig
		}) else nil
	})
	local AdditionalCameraScaleIfNeeded = if IsInExperienceUIVREnabled and not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then UIManager.getInstance():getAdditionalCameraScaleIfNeeded() else 1
	
	return ReactModule.createElement(Interactable, {
		Size = UDim2.new(1, 0, 0, SubMenuRowHeight * AdditionalCameraScaleIfNeeded),
		BorderSizePixel = 0,
		BackgroundTransparency = UseBindingResult:map(function(p1)
			return p1.Transparency
		end),
		BackgroundColor3 = UseBindingResult:map(function(p1)
			return p1.Color
		end),
		SelectionImageObject = UseCursorFunction(RoundedSlot),
		[ReactModule.Event.Activated] = UseResult1,
		ref = if FFlagAllowGrayUnsupportedFeatures then UseRefResult else nil,
		LayoutOrder = Integration.order,
		onStateChanged = UseResult,
		NextSelectionLeft = if FFlagEnableConsoleExpControls then UseContextResult1.menuIconRef else nil
	}, {
		UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, SubmenuRowCornerRadius) }),
		RowLabel = if FixChromeIntegrationLayoutBug then ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			LayoutOrder = Integration.order
		}, { RowContent = Element1 }) else Element1
	})
end

function isLeft(HorizontalAlignment): boolean
	return HorizontalAlignment == Enum.HorizontalAlignment.Left
end

function SubMenu(p1)
	-- upvalues: UseStyleFunction (copy), ReactModule (copy), UseObservableValueModule (copy), ViewportUtilModule (copy), UseTopbarInsetHeightModule (copy), FFlagTokenizeUnibarConstantsWithStyleProvider (copy), UnibarStyle (copy), ConstantsModule (copy), GuiService (copy), ServiceModule (copy), FFlagEnableConsoleExpControls (copy), UserInputService (copy), GamepadUtils (copy), AvatarSwitcherHamburgerExposure (copy), IXPServiceWrapper (copy), AvatarSwitcherIXPLayer (copy), IsInExperienceUIVREnabled (copy), InExperienceUIVRIXP (copy), UIManager (ref), IsSpatialFunction (copy), UserGameSettings (copy), UseMappedObservableValueModule (copy), VerticalScrollView (copy), ScrollBarType (copy)
	local UseStyleResult = UseStyleFunction()
	local Theme = UseStyleResult.Theme
	local UseRefResult = ReactModule.useRef(nil)
	local UseObservableValueModuleResult = UseObservableValueModule(ViewportUtilModule.screenSize)
	local UseTopbarInsetHeightModuleResult: number = UseTopbarInsetHeightModule()
	local UnibarLeftMargin = nil
	local UnibarEndPadding = nil
	local IconCellWidth = nil
	local SubmenuBottomPadding = nil
	local SubMenuRowHeight = nil
	local SubmenuCornerRadius = nil
	
	if FFlagTokenizeUnibarConstantsWithStyleProvider then
		local UseResult = UnibarStyle.use()
		UnibarLeftMargin = UseResult.UNIBAR_LEFT_MARGIN
		IconCellWidth = UseResult.ICON_CELL_WIDTH
		UnibarEndPadding = UseResult.UNIBAR_END_PADDING
		SubMenuRowHeight = UseResult.SUB_MENU_ROW_HEIGHT
		SubmenuCornerRadius = UseResult.SUBMENU_CORNER_RADIUS
		SubmenuBottomPadding = UseResult.SUBMENU_BOTTOM_PADDING
	else
		UnibarLeftMargin = ConstantsModule.UNIBAR_LEFT_MARGIN
		IconCellWidth = ConstantsModule.ICON_CELL_WIDTH
		UnibarEndPadding = ConstantsModule.UNIBAR_END_PADDING
		SubMenuRowHeight = ConstantsModule.SUB_MENU_ROW_HEIGHT
		SubmenuCornerRadius = ConstantsModule.SUBMENU_CORNER_RADIUS
		SubmenuBottomPadding = ConstantsModule.SUBMENU_BOTTOM_PADDING
	end
	local ScaledSubMenuRowHeight = SubMenuRowHeight * 0.5
	ReactModule.useEffect(function()
		-- upvalues: UseRefResult (copy), GuiService (upval), ServiceModule (upval), FFlagEnableConsoleExpControls (upval), UserInputService (upval), GamepadUtils (upval)
		local function moveLeft() --[[ Line: 339 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: UseRefResult (upval), GuiService (upval), ServiceModule (upval)
			if UseRefResult.current and UseRefResult.current:IsAncestorOf(GuiService.SelectedCoreObject) then
				ServiceModule:setSelectedByOffset(-1)
			end
		end
		
		local function moveRight()
			-- upvalues: UseRefResult (upval), GuiService (upval), ServiceModule (upval)
			if UseRefResult.current and UseRefResult.current:IsAncestorOf(GuiService.SelectedCoreObject) then
				ServiceModule:setSelectedByOffset(1)
			end
		end
		
		local InputChangedConnection = if FFlagEnableConsoleExpControls then UserInputService.InputChanged:Connect(function(_)
			-- upvalues: UserInputService (upval), GamepadUtils (upval), UseRefResult (upval), GuiService (upval), ServiceModule (upval), moveLeft (copy)
			for _, Input in UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1) do
				if Input.KeyCode == Enum.KeyCode.Thumbstick1 then
					local X: number = GamepadUtils.normalizeStickByDeadzone(Vector2.new(Input.Position.X, Input.Position.Y)).X
					
					if X < -0.5 then
						moveLeft()
					elseif X > 0.5 and (UseRefResult.current and UseRefResult.current:IsAncestorOf(GuiService.SelectedCoreObject)) then
						ServiceModule:setSelectedByOffset(1)
					end
				end
			end
		end) else nil
		local InputBeganConnection = UserInputService.InputBegan:Connect(function(Input)
			-- upvalues: UseRefResult (upval), GuiService (upval), ServiceModule (upval)
			local KeyCode = Input.KeyCode
			
			if KeyCode == Enum.KeyCode.Left or KeyCode == Enum.KeyCode.DPadLeft then
				if UseRefResult.current and UseRefResult.current:IsAncestorOf(GuiService.SelectedCoreObject) then
					ServiceModule:setSelectedByOffset(-1)
				end
			elseif (KeyCode == Enum.KeyCode.Right or KeyCode == Enum.KeyCode.DPadRight) and (UseRefResult.current and UseRefResult.current:IsAncestorOf(GuiService.SelectedCoreObject)) then
				ServiceModule:setSelectedByOffset(1)
			end
		end)
		
		return function()
			-- upvalues: FFlagEnableConsoleExpControls (upval), InputChangedConnection (ref), InputBeganConnection (copy)
			if FFlagEnableConsoleExpControls then
				InputChangedConnection:Disconnect()
			end
			InputBeganConnection:Disconnect()
		end
	end, {})
	
	if AvatarSwitcherHamburgerExposure then
		ReactModule.useEffect(function()
			-- upvalues: IXPServiceWrapper (upval), AvatarSwitcherIXPLayer (upval)
			IXPServiceWrapper:LogFlagLinkedUserLayerExposure(AvatarSwitcherIXPLayer)
		end, {})
	end
	local NewUseTopbarInsetHeightModuleResult = UseTopbarInsetHeightModuleResult + IconCellWidth
	local ScaledSubMenuRowHeight1: number = if p1 and p1.items then SubMenuRowHeight * #p1.items else 0
	local ScaledScaledSubMenuRowHeight = ScaledSubMenuRowHeight1 * (if IsInExperienceUIVREnabled and not InExperienceUIVRIXP:isSpatialUIScalingFixEnabled() then UIManager.getInstance():getAdditionalCameraScaleIfNeeded() else 1)
	local Y = if p1.panelSize then p1.panelSize.Y else ScaledScaledSubMenuRowHeight
	local IsSpatial = IsInExperienceUIVREnabled and IsSpatialFunction()
	local Smallest: number = if IsSpatial then math.min(ScaledScaledSubMenuRowHeight, Y) else math.min(UseObservableValueModuleResult.Y - NewUseTopbarInsetHeightModuleResult, ScaledSubMenuRowHeight1)
	
	if not IsSpatial and UseObservableValueModuleResult.Y - NewUseTopbarInsetHeightModuleResult < ScaledSubMenuRowHeight1 then
		local FlooredY = math.floor((UseObservableValueModuleResult.Y - NewUseTopbarInsetHeightModuleResult) / SubMenuRowHeight)
		Smallest = if SubMenuRowHeight * FlooredY + ScaledSubMenuRowHeight <= UseObservableValueModuleResult.Y - NewUseTopbarInsetHeightModuleResult then SubMenuRowHeight * FlooredY + ScaledSubMenuRowHeight else SubMenuRowHeight * FlooredY - ScaledSubMenuRowHeight
	end
	local Data = {
		UIListLayout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Vertical,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		UISizeConstraint = ReactModule.createElement("UISizeConstraint", {
			MinSize = if UserGameSettings.ReducedMotion or not p1.menuTransition then Vector2.new(0, Smallest) else p1.menuTransition:map(function(Scale): Vector2
				-- upvalues: Smallest (ref)
				return Vector2.new(0, Smallest * Scale)
			end)
		}),
		BottomPadding = ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			LayoutOrder = 10000,
			Size = UDim2.new(0, 0, 0, SubmenuBottomPadding)
		})
	}
	
	for _, Item in p1.items do
		Data[Item.id] = ReactModule.createElement(MenuRow, Item)
	end
	local UseMappedObservableValueModuleResult = UseMappedObservableValueModule(ServiceModule:orderAlignment(), isLeft)
	local ScaledTransparency = UseStyleResult.Theme.BackgroundUIContrast.Transparency * UseStyleResult.Settings.PreferredTransparency
	
	return ReactModule.createElement("Frame", {
		Size = if IsSpatial then UDim2.new(1, 0, 0, if IsSpatial then math.min(ScaledScaledSubMenuRowHeight, Y) else ScaledScaledSubMenuRowHeight) else UDim2.new(0, IconCellWidth * 4 + UnibarLeftMargin + UnibarEndPadding * 2, 0, 0),
		AnchorPoint = if IsSpatial then Vector2.new(0, 1) elseif UseMappedObservableValueModuleResult then Vector2.zero else Vector2.new(1, 0),
		Position = if IsSpatial then UDim2.new(0, 0, 1, 0) else UDim2.new(0, -UseTopbarInsetHeightModuleResult - 2 + UnibarLeftMargin, 0, 0),
		BackgroundColor3 = Theme.BackgroundUIContrast.Color,
		BackgroundTransparency = if p1.menuTransition then p1.menuTransition:map(function(A: number): number
			-- upvalues: ScaledTransparency (copy)
			return ScaledTransparency + (1 - ScaledTransparency) * (1 - A)
		end) else ScaledTransparency,
		AutomaticSize = if IsSpatial then nil else Enum.AutomaticSize.Y,
		ref = UseRefResult,
		SelectionGroup = if FFlagEnableConsoleExpControls then true else nil,
		SelectionBehaviorDown = if FFlagEnableConsoleExpControls then Enum.SelectionBehavior.Stop else nil
	}, {
		UICorner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, SubmenuCornerRadius) }),
		ScrollingFrame = ReactModule.createElement(VerticalScrollView, {
			selectable = false,
			size = UDim2.new(1, 0, 1, 0),
			canvasSizeY = UDim.new(0, if IsSpatial then ScaledScaledSubMenuRowHeight else ScaledSubMenuRowHeight1),
			scrollBarType = ScrollBarType.Compact
		}, Data)
	})
end

return function(p2)
	-- upvalues: ReactModule (copy), UseObservableValueModule (copy), ServiceModule (copy), UseChromeMenuItemsModule (copy), ReactOtterModule (copy), Items (ref), v1 (ref), ConstantsModule (copy), UserInputService (copy), _Vector2 (ref), FFlagAllowGrayUnsupportedFeatures (copy), isOverDisabledRow (copy), IsInExperienceUIVREnabled (copy), IsSpatialFunction (copy), InExperienceUIVRIXP (copy), FFlagUnibarMenuOpenSubmenu (copy), SubMenuContextModule (copy)
	local Elements = {}
	local UseRefResult = ReactModule.useRef(nil)
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult2 = ReactModule.useRef(nil)
	local UseObservableValueModuleResult = UseObservableValueModule(ServiceModule:currentSubMenu())
	local _, UseStateResult2 = ReactModule.useState(0)
	local UseChromeMenuItemsModuleResult = UseChromeMenuItemsModule()
	local Children = {}
	local UseAnimatedBindingResult, UseAnimatedBindingResult2 = ReactOtterModule.useAnimatedBinding(0, function(p3)
		-- upvalues: UseStateResult2 (copy)
		UseStateResult2(p3)
	end)
	ReactModule.useEffect(function()
		-- upvalues: Items (upval), Children (ref), v1 (upval), UseObservableValueModuleResult (copy), UseStateResult2 (copy), UseAnimatedBindingResult2 (copy), ReactOtterModule (upval), ConstantsModule (upval), UseRefResult2 (copy), UserInputService (upval), _Vector2 (upval), UseRefResult1 (copy), FFlagAllowGrayUnsupportedFeatures (upval), isOverDisabledRow (upval), ServiceModule (upval), UseRefResult (copy), IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval), InExperienceUIVRIXP (upval)
		Items = Children
		v1 = UseObservableValueModuleResult
		
		if UseObservableValueModuleResult then
			UseStateResult2(0)
			UseAnimatedBindingResult2(ReactOtterModule.spring(1, ConstantsModule.MENU_ANIMATION_SPRING))
			UseRefResult2.current = UserInputService.TouchStarted:Connect(function(Touch)
				-- upvalues: _Vector2 (upval)
				_Vector2 = Vector2.new(Touch.Position.X, Touch.Position.Y)
			end)
			UseRefResult1.current = UserInputService.TouchTap:Connect(function(Entry)
				-- upvalues: _Vector2 (upval), FFlagAllowGrayUnsupportedFeatures (upval), isOverDisabledRow (upval), ServiceModule (upval)
				if Entry[1] - _Vector2 ~= Vector2.zero then return end
				if FFlagAllowGrayUnsupportedFeatures and isOverDisabledRow(Entry[1]) then return end
				local GetResult = ServiceModule:currentSubMenu():get()
				
				if GetResult then
					ServiceModule:toggleSubMenu(GetResult)
				end
			end)
			UseRefResult.current = UserInputService.InputEnded:Connect(function(Input, _)
				-- upvalues: IsInExperienceUIVREnabled (upval), IsSpatialFunction (upval), InExperienceUIVRIXP (upval), FFlagAllowGrayUnsupportedFeatures (upval), isOverDisabledRow (upval), ServiceModule (upval)
				if IsInExperienceUIVREnabled and IsSpatialFunction() and not InExperienceUIVRIXP:isMovePanelToCenter() then return end
				local IsUserInputTypeMatch = Input.UserInputType == Enum.UserInputType.MouseButton1
				
				if FFlagAllowGrayUnsupportedFeatures and IsUserInputTypeMatch and isOverDisabledRow(Vector2.new(Input.Position.X, Input.Position.Y)) then return end
				local GetResult = ServiceModule:currentSubMenu():get()
				
				if GetResult and IsUserInputTypeMatch then
					ServiceModule:toggleSubMenu(GetResult)
				end
			end)
		else
			UseStateResult2(1)
			UseAnimatedBindingResult2(ReactOtterModule.spring(0, ConstantsModule.MENU_ANIMATION_SPRING))
		end
		return function()
			-- upvalues: UseRefResult (upval), UseRefResult1 (upval), UseRefResult2 (upval)
			if UseRefResult.current then
				UseRefResult.current:Disconnect()
				UseRefResult.current = nil
			end
			if UseRefResult1.current then
				UseRefResult1.current:Disconnect()
				UseRefResult1.current = nil
			end
			if UseRefResult2.current then
				UseRefResult2.current:Disconnect()
				UseRefResult2.current = nil
			end
		end
	end, { UseObservableValueModuleResult })
	
	if UseObservableValueModuleResult and UseChromeMenuItemsModuleResult then
		for _, Value in UseChromeMenuItemsModuleResult do
			if UseObservableValueModuleResult == Value.id then
				Children = Value.children
				break
			end
		end
	end
	if #Children > 0 then
		Elements[UseObservableValueModuleResult] = ReactModule.createElement(SubMenu, {
			items = Children,
			menuTransition = UseAnimatedBindingResult,
			panelSize = p2.panelSize
		})
	elseif #Items > 0 then
		Elements[v1] = ReactModule.createElement(SubMenu, {
			items = Items,
			menuTransition = UseAnimatedBindingResult,
			panelSize = p2.panelSize
		})
	end
	return ReactModule.createElement("Frame", {
		Name = "SubMenuHost",
		BorderSizePixel = 0,
		BackgroundTransparency = 1,
		Size = if IsInExperienceUIVREnabled and IsSpatialFunction() then UDim2.new(1, 0, 1, 0) else UDim2.new(0, 0, 1, 0),
		ref = if FFlagUnibarMenuOpenSubmenu then p2.subMenuHostRef else nil
	}, ReactModule.createElement(SubMenuContextModule.Provider, { value = UseAnimatedBindingResult }, Elements))
end