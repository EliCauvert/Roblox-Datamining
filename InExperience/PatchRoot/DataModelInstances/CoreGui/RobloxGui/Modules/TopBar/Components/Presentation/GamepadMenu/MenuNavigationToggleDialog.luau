-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.8ms ]]

local CorePackages = game:GetService("CorePackages")
local LocalizationService = game:GetService("LocalizationService")
local UserInputService = game:GetService("UserInputService")
local _ = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local ReactUtilsModule = require(CorePackages.Packages.ReactUtils)
local ReactModule = require(CorePackages.Packages.React)
local _ = require(CorePackages.Packages.UIBlox)
local SharedFlagsModule = require(CorePackages.Workspace.Packages.SharedFlags)
local NormalizeFontFaceFunction = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local FFlagEnableConsoleExpControls = SharedFlagsModule.FFlagEnableConsoleExpControls
local UseEventConnectionFunction = ReactUtilsModule.useEventConnection
local GetTextSizeFunction = require(CorePackages.Workspace.Packages.Style).GetTextSize
local UseDesignTokensFunction = require(CorePackages.Workspace.Packages.Style).useDesignTokens
local Parent = script.Parent.Parent.Parent.Parent
local Chrome = Parent.Parent.Chrome
local EnabledResult = require(CorePackages.Workspace.Packages.Chrome).Enabled()
local GamepadConnectorModule = if FFlagEnableConsoleExpControls and not EnabledResult then nil else require(Parent.Components.GamepadConnector)
local UseObservableValueModule = require(Chrome.ChromeShared.Hooks.useObservableValue)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization

return function(p1)
	-- upvalues: UseDesignTokensFunction (copy), UserInputService (copy), ReactModule (copy), LocalizationService (copy), UseEventConnectionFunction (copy), Localization (copy), GetTextSizeFunction (copy), EnabledResult (copy), FFlagEnableConsoleExpControls (copy), UseObservableValueModule (copy), GamepadConnectorModule (copy), NormalizeFontFaceFunction (copy)
	local UseDesignTokensResult = UseDesignTokensFunction()
	local CaptionMedium = UseDesignTokensResult.Typography.CaptionMedium
	local Size400 = UseDesignTokensResult.Size.Size_400
	local Size150 = UseDesignTokensResult.Size.Size_150
	local Medium = UseDesignTokensResult.Radius.Medium
	local Size600 = UseDesignTokensResult.Size.Size_600
	local OverMedia0 = UseDesignTokensResult.Color.OverMedia.OverMedia_0
	local EmphasisColor3 = UseDesignTokensResult.Color.Content.Emphasis.Color3
	local Size100 = UseDesignTokensResult.Size.Size_100
	local ImageForKeyCode = if game:GetEngineFeature("GetImageForKeyCode") then UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonSelect) else "rbxasset://textures/ui/Controls/DesignSystem/ButtonSelect@2x.png"
	local UseMemoResult = nil
	local UseMemoResult2 = nil
	local UseStateResult, UseStateResult2 = ReactModule.useState(LocalizationService.RobloxLocaleId)
	UseEventConnectionFunction(LocalizationService:GetPropertyChangedSignal("RobloxLocaleId"), function()
		-- upvalues: UseStateResult2 (copy), LocalizationService (upval)
		UseStateResult2(LocalizationService.RobloxLocaleId)
	end)
	UseMemoResult, UseMemoResult2 = ReactModule.useMemo(function()
		-- upvalues: Localization (upval), UseStateResult (copy)
		local NewLocalization = Localization.new(UseStateResult)
		local Success, Result = pcall(NewLocalization.Format, NewLocalization, "CoreScripts.InGameMenu.VirtualCursorHintPreIcon")
		local Success1, Result1 = pcall(NewLocalization.Format, NewLocalization, "CoreScripts.InGameMenu.VirtualCursorHintPostIcon")
		
		return if Success then Result else "Some experiences require pressing", if Success1 then Result1 else "to toggle menu navigation"
	end, { UseStateResult })
	local UseMemoResult1, UseMemoResult2_1 = ReactModule.useMemo(function()
		-- upvalues: GetTextSizeFunction (upval), UseMemoResult (ref), CaptionMedium (copy), UseMemoResult2 (ref)
		return GetTextSizeFunction(UseMemoResult, CaptionMedium.FontSize, CaptionMedium.Font, Vector2.new(math.huge, math.huge)), (GetTextSizeFunction(UseMemoResult2, CaptionMedium.FontSize, CaptionMedium.Font, Vector2.new(math.huge, math.huge)))
	end, {
		CaptionMedium.FontSize,
		CaptionMedium.Font,
		UseMemoResult,
		UseMemoResult2
	})
	local UseObservableValueModuleResult = if EnabledResult and FFlagEnableConsoleExpControls then UseObservableValueModule(GamepadConnectorModule:getSelectedCoreObject()) else nil
	
	return ReactModule.createElement("Frame", {
		BackgroundColor3 = OverMedia0.Color3,
		BackgroundTransparency = OverMedia0.Transparency,
		AutomaticSize = Enum.AutomaticSize.XY,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = p1.Position,
		Visible = not EnabledResult or not FFlagEnableConsoleExpControls or UseObservableValueModuleResult ~= nil
	}, {
		Corner = ReactModule.createElement("UICorner", { CornerRadius = UDim.new(0, Medium) }),
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, Size100)
		}),
		LeftText = ReactModule.createElement("TextLabel", {
			TextWrapped = false,
			BackgroundTransparency = 1,
			LayoutOrder = 0,
			Size = UDim2.fromOffset(UseMemoResult1.X, UseMemoResult1.Y),
			Text = UseMemoResult,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextColor3 = EmphasisColor3,
			FontFace = NormalizeFontFaceFunction(CaptionMedium.Font),
			TextSize = CaptionMedium.FontSize
		}),
		Icon = ReactModule.createElement("ImageLabel", {
			BackgroundTransparency = 1,
			LayoutOrder = 100,
			Size = UDim2.fromOffset(Size600, Size600),
			Image = ImageForKeyCode
		}),
		RightText = ReactModule.createElement("TextLabel", {
			TextWrapped = false,
			BackgroundTransparency = 1,
			LayoutOrder = 200,
			Size = UDim2.fromOffset(UseMemoResult2_1.X, UseMemoResult2_1.Y),
			Text = UseMemoResult2,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextColor3 = EmphasisColor3,
			FontFace = NormalizeFontFaceFunction(CaptionMedium.Font),
			TextSize = CaptionMedium.FontSize
		}),
		Padding = ReactModule.createElement("UIPadding", {
			PaddingTop = UDim.new(0, Size150),
			PaddingBottom = UDim.new(0, Size150),
			PaddingLeft = UDim.new(0, Size400),
			PaddingRight = UDim.new(0, Size400)
		})
	})
end