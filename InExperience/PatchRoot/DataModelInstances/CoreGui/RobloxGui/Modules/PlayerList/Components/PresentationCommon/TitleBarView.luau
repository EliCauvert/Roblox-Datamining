-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local ReactModule = require(CorePackages.Packages.React)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local NormalizeFontFaceFunction = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local _ = require(CorePackages.Workspace.Packages.LeaderboardStore)
local GameTranslatorModule = require(CoreGui:WaitForChild("RobloxGui").Modules.GameTranslator)
local RobloxTranslatorModule = require(CorePackages.Workspace.Packages.RobloxTranslator)
local UseLayoutValuesFunction = PlayerListModule.Common.useLayoutValues
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local Config = {
	showDivider = false,
	showBackground = false,
	backgroundTransparency = 1,
	useCustomTextColor = false,
	headerPaddingLeft = 15,
	customTextColor = Color3.fromRGB(255, 255, 255)
}

return ReactModule.memo(function(List)
	-- upvalues: Config (copy), UseLayoutValuesFunction (copy), UseStyleFunction (copy), ReactModule (copy), RobloxTranslatorModule (copy), NormalizeFontFaceFunction (copy), SignalsReactModule (copy), GameTranslatorModule (copy), CoreGui (copy), CorePackages (copy)
	local T = {}
	
	for i, Value in pairs(Config) do
		T[i] = if List[i] == nil then Value else List[i] or Value
	end
	for i1, Value1 in pairs(List) do
		T[i1] = Value1
	end
	local UseLayoutValuesResult = UseLayoutValuesFunction()
	local UseStyleResult = UseStyleFunction()
	local CustomTextColor = T.useCustomTextColor and T.customTextColor or UseStyleResult.Theme.TextMuted.Color
	local Transparency = if T.useCustomTextColor then 0 else UseStyleResult.Theme.TextMuted.Transparency
	local Data = {
		layout = ReactModule.createElement("UIListLayout", {
			SortOrder = Enum.SortOrder.LayoutOrder,
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center
		}),
		playersHeader = ReactModule.createElement("TextLabel", {
			LayoutOrder = 1,
			BackgroundTransparency = 1,
			Size = UDim2.new(0, if T.isSmallTouchDevice then UseLayoutValuesResult.PlayerNameSizeXMobile else T.entrySizeX, 1, 0),
			Text = RobloxTranslatorModule:FormatByKey("InGame.PlayerList.Players"),
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			FontFace = NormalizeFontFaceFunction(UseStyleResult.Tokens.Typography.CaptionSmall.Font),
			TextSize = UseLayoutValuesResult.TitleBarTextSize,
			TextTransparency = Transparency,
			TextColor3 = CustomTextColor
		}, {
			Padding = ReactModule.createElement("UIPadding", { PaddingLeft = UDim.new(0, T.headerPaddingLeft) })
		})
	}
	local MaxLeaderstats = UseLayoutValuesResult.MaxLeaderstats
	
	for i2, Value2 in SignalsReactModule.useSignalState(T.gameStats.getAllData) do
		if MaxLeaderstats < Value2.order(false) then continue end
		Data["stat_" .. i2] = ReactModule.createElement("TextLabel", {
			BackgroundTransparency = 1,
			LayoutOrder = Value2.order(false) + 1,
			Size = UDim2.new(0, UseLayoutValuesResult.StatEntrySizeX, 1, 0),
			Text = GameTranslatorModule:TranslateGameText(CoreGui, i2),
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			FontFace = NormalizeFontFaceFunction(UseStyleResult.Tokens.Typography.CaptionSmall.Font),
			TextSize = UseLayoutValuesResult.TitleBarTextSize,
			TextTransparency = Transparency,
			TextColor3 = CustomTextColor,
			TextTruncate = Enum.TextTruncate.AtEnd
		})
	end
	local _Color3 = Color3.fromRGB(0, 0, 0)
	
	if T.showBackground then
		_Color3 = if require(CorePackages.Workspace.Packages.Chrome).Enabled() then UseStyleResult.Theme.BackgroundUIContrast.Color else UseStyleResult.Theme.BackgroundContrast.Color
	end
	local T1 = {}
	
	if T.showDivider then
		T1.Divider = ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			Visible = T.contentsVisible,
			Size = UDim2.new(1, 0, 0, 1),
			Position = UDim2.new(0, 0, 1, 0),
			AnchorPoint = Vector2.new(0, 1),
			BackgroundTransparency = UseStyleResult.Theme.Divider.Transparency,
			BackgroundColor3 = UseStyleResult.Theme.Divider.Color
		})
	end
	T1.ChildrenFrame = ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		Visible = T.contentsVisible,
		Position = T.showBackground and UDim2.new(0, 0, 0, -2) or UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, 0)
	}, Data)
	
	return ReactModule.createElement("Frame", {
		BorderSizePixel = 0,
		Size = T.size,
		LayoutOrder = T.layoutOrder,
		BackgroundTransparency = T.backgroundTransparency,
		BackgroundColor3 = _Color3
	}, T1)
end)