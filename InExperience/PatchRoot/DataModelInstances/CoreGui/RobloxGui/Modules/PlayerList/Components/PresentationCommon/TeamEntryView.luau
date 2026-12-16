local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local ReactModule = require(CorePackages.Packages.React)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local _ = require(CorePackages.Workspace.Packages.LeaderboardStore)
local EnabledFunction = require(CorePackages.Workspace.Packages.Chrome).Enabled
local FoundationModule = require(CorePackages.Packages.Foundation)
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLayoutValuesFunction = PlayerListModule.Common.useLayoutValues
local UseStyleFunction = require(CorePackages.Packages.UIBlox).Core.Style.useStyle
local EntryFrameView = PlayerListModule.Presentation.EntryFrameView
local StatEntryContainerModule = require(Parent.Parent.Components.Container.StatEntryContainer)
local FFlagFontFacePlayerList = require(CorePackages.Workspace.Packages.SharedFlags).FFlagFontFacePlayerList
local GetContrastingContentStyleFunction = PlayerListModule.Common.getContrastingContentStyle
local CellExtenderModule = require(Parent.Presentation.CellExtender)

return ReactModule.memo(function(p1)
	-- upvalues: UseLayoutValuesFunction (copy), UseStyleFunction (copy), UseTokensFunction (copy), FFlagFontFacePlayerList (copy), NormalizeFontFaceFunction (copy), EnabledFunction (copy), GetContrastingContentStyleFunction (copy), ReactModule (copy), SignalsReactModule (copy), StatEntryContainerModule (copy), EntryFrameView (copy), CellExtenderModule (copy)
	local UseLayoutValuesResult = UseLayoutValuesFunction()
	local UseStyleResult = UseStyleFunction()
	local UseTokensResult = UseTokensFunction()
	local IsSmallTouchDevice = p1.isSmallTouchDevice or false
	local IsDirectionalPreferred = p1.isDirectionalPreferred or false
	local DefaultTextStyle = if IsDirectionalPreferred then UseLayoutValuesResult.DefaultTextStyle else UseStyleResult.Theme.TextEmphasis
	local TeamNameTextSize = UseLayoutValuesResult.TeamNameTextSize
	local NormalizeFontFaceResult = if FFlagFontFacePlayerList then NormalizeFontFaceFunction(UseTokensResult.Typography.CaptionLarge.Font) else UseStyleResult.Font.CaptionHeader.Font
	
	if IsDirectionalPreferred then
		TeamNameTextSize = UseLayoutValuesResult.PlayerNameTextSize
		NormalizeFontFaceResult = if FFlagFontFacePlayerList then NormalizeFontFaceFunction(UseLayoutValuesResult.TeamEntryFont) else UseLayoutValuesResult.TeamEntryFont
	end
	local ContrastingContentStyle = GetContrastingContentStyleFunction(p1.teamColor, if IsSmallTouchDevice then 0.5 elseif IsDirectionalPreferred then if UseLayoutValuesResult.BackgroundStyle then UseLayoutValuesResult.BackgroundStyle.Default.Transparency else 0 else UseLayoutValuesResult.TeamEntryBackgroundTransparency, {
		Color3 = if EnabledFunction() then UseStyleResult.Theme.BackgroundUIContrast.Color else UseStyleResult.Theme.BackgroundContrast.Color,
		Transparency = (UseLayoutValuesResult.OverrideBackgroundTransparency or 0) * UseStyleResult.Settings.PreferredTransparency
	}, UseTokensResult.DarkMode.Content.Emphasis, UseTokensResult.LightMode.Content.Emphasis)
	local TextStyle = {
		Color = ContrastingContentStyle.Color3,
		Transparency = ContrastingContentStyle.Transparency,
		StrokeColor = DefaultTextStyle.StrokeColor,
		StrokeTransparency = DefaultTextStyle.StrokeTransparency
	}
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsSmallTouchDevice (copy), p1 (copy), IsDirectionalPreferred (copy), UseLayoutValuesResult (copy)
		return if IsSmallTouchDevice then { Transparency = 0.5, Color = p1.teamColor } elseif IsDirectionalPreferred then {
			Color = p1.teamColor,
			Transparency = if UseLayoutValuesResult.BackgroundStyle then UseLayoutValuesResult.BackgroundStyle.Default.Transparency else 0
		} else {
			Color = p1.teamColor,
			Transparency = UseLayoutValuesResult.TeamEntryBackgroundTransparency
		}
	end, {
		IsSmallTouchDevice,
		IsDirectionalPreferred,
		p1.teamColor,
		UseStyleResult,
		UseLayoutValuesResult
	})
	local OverlayStyle = { Transparency = 1, Color = Color3.new(1, 1, 1) }
	local MaxLeaderstats = UseLayoutValuesResult.MaxLeaderstats
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.gameStats.getAllData)
	
	if IsSmallTouchDevice then
		local config = {
			UIListLayout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center
			}),
			NameFrame = ReactModule.createElement("TextLabel", {
				LayoutOrder = 0,
				BackgroundTransparency = 1,
				Size = UDim2.new(0, UseLayoutValuesResult.PlayerNameSizeXMobile, 1, 0),
				TextXAlignment = Enum.TextXAlignment.Left,
				Font = if FFlagFontFacePlayerList then nil else NormalizeFontFaceResult,
				FontFace = if FFlagFontFacePlayerList then NormalizeFontFaceResult else nil,
				TextSize = TeamNameTextSize,
				TextColor3 = TextStyle.Color,
				TextStrokeTransparency = TextStyle.StrokeTransparency,
				TextStrokeColor3 = TextStyle.StrokeColor,
				Text = p1.teamName,
				TextTruncate = Enum.TextTruncate.AtEnd
			}, {
				UIPadding = ReactModule.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, UseLayoutValuesResult.TeamEntryTextPaddingMobile)
				})
			})
		}
		
		for StatName, value in UseSignalStateResult do
			if MaxLeaderstats >= value.order(false) then
				config["GameStat_" .. StatName] = ReactModule.createElement(StatEntryContainerModule, {
					isTeamEntry = true,
					showStatTitle = false,
					statName = StatName,
					stat = p1.teamStats.getData(StatName, false),
					textStyle = TextStyle
				})
			end
		end
		return ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			GroupTransparency = nil,
			LayoutOrder = p1.layoutOrder,
			Size = p1.size,
			BackgroundColor3 = UseMemoResult.Color,
			BackgroundTransparency = UseMemoResult.Transparency
		}, config)
	else
		local config1 = {
			UIListLayout = ReactModule.createElement("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = if IsDirectionalPreferred then UDim.new(0, UseLayoutValuesResult.PlayerEntryPadding) else nil
			}),
			NameFrame = ReactModule.createElement("Frame", {
				LayoutOrder = 0,
				BackgroundTransparency = 1,
				Size = UDim2.new(0, p1.entrySizeX, 0, UseLayoutValuesResult.TeamEntrySizeY)
			}, {
				Shadow = ReactModule.createElement("ImageLabel", {
					BackgroundTransparency = 1,
					Image = UseLayoutValuesResult.ShadowImage,
					Position = UDim2.new(0, -UseLayoutValuesResult.ShadowSize, 0, 0),
					Size = UDim2.new(1, UseLayoutValuesResult.ShadowSize * 2, 1, UseLayoutValuesResult.ShadowSize),
					ScaleType = Enum.ScaleType.Slice,
					SliceCenter = UseLayoutValuesResult.ShadowSliceRect,
					Visible = IsDirectionalPreferred
				}),
				BGFrame = ReactModule.createElement(EntryFrameView, {
					isTeamFrame = true,
					doubleOverlay = false,
					size = UDim2.new(0, p1.entrySizeX, 0, UseLayoutValuesResult.TeamEntrySizeY),
					backgroundStyle = UseMemoResult,
					overlayStyle = OverlayStyle
				}, {
					TeamName = ReactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 0, 0, 0),
						Size = UDim2.new(1, 0, 1, 0),
						TextXAlignment = Enum.TextXAlignment.Left,
						Font = if FFlagFontFacePlayerList then nil else NormalizeFontFaceResult,
						FontFace = if FFlagFontFacePlayerList then NormalizeFontFaceResult else nil,
						TextSize = TeamNameTextSize,
						TextColor3 = TextStyle.Color,
						TextStrokeTransparency = TextStyle.StrokeTransparency,
						TextStrokeColor3 = TextStyle.StrokeColor,
						Text = p1.teamName,
						TextTruncate = Enum.TextTruncate.AtEnd
					}, {
						ReactModule.createElement("UIPadding", {
							PaddingLeft = UDim.new(0, UseLayoutValuesResult.TeamEntryTextPadding)
						})
					})
				})
			})
		}
		
		for StatName1, value1 in UseSignalStateResult do
			if MaxLeaderstats >= value1.order(false) then
				config1["GameStat_" .. StatName1] = ReactModule.createElement(StatEntryContainerModule, {
					isTeamEntry = true,
					showStatTitle = false,
					doubleOverlay = false,
					statName = StatName1,
					stat = p1.teamStats.getData(StatName1, false),
					backgroundStyle = UseMemoResult,
					overlayStyle = OverlayStyle,
					textStyle = TextStyle
				})
			end
		end
		if not IsDirectionalPreferred then
			config1.BackgroundExtender = ReactModule.createElement(CellExtenderModule, {
				layoutOrder = 100,
				doubleOverlay = false,
				size = UDim2.new(0, UseLayoutValuesResult.ExtraContainerPadding, 1, 0),
				backgroundStyle = UseMemoResult,
				overlayStyle = OverlayStyle
			})
		end
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			GroupTransparency = nil,
			Size = p1.size,
			BackgroundColor3 = Color3.new(1, 1, 1),
			LayoutOrder = p1.layoutOrder
		}, config1)
	end
end)