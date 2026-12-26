-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.3ms ]]

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local ReactModule = require(CorePackages.Packages.React)
local SignalsReactModule = require(CorePackages.Packages.SignalsReact)
local UIBloxModule = require(CorePackages.Packages.UIBlox)
local PlayerListModule = require(CorePackages.Workspace.Packages.PlayerList)
local _ = require(CorePackages.Workspace.Packages.LeaderboardStore)
local EnabledFunction = require(CorePackages.Workspace.Packages.Chrome).Enabled
local FoundationModule = require(CorePackages.Packages.Foundation)
local NormalizeFontFaceFunction = FoundationModule.Utility.normalizeFontFace
local UseTokensFunction = FoundationModule.Hooks.useTokens
local UseLayoutValuesFunction = PlayerListModule.Common.useLayoutValues
local UseStyleFunction = UIBloxModule.Core.Style.useStyle
local EntryFrameView = PlayerListModule.Presentation.EntryFrameView
local StatEntryContainerModule = require(Parent1.Components.Container.StatEntryContainer)
local FFlagFontFacePlayerList = require(CorePackages.Workspace.Packages.SharedFlags).FFlagFontFacePlayerList
local FFlagPlayerListContrastingTeamText = PlayerListModule.Flags.FFlagPlayerListContrastingTeamText
local GetContrastingContentStyleFunction = PlayerListModule.Common.getContrastingContentStyle
local CellExtenderModule = require(Parent.Presentation.CellExtender)

return ReactModule.memo(function(p1)
	-- upvalues: UseLayoutValuesFunction (copy), UseStyleFunction (copy), FFlagFontFacePlayerList (copy), FFlagPlayerListContrastingTeamText (copy), UseTokensFunction (copy), NormalizeFontFaceFunction (copy), EnabledFunction (copy), GetContrastingContentStyleFunction (copy), ReactModule (copy), SignalsReactModule (copy), StatEntryContainerModule (copy), EntryFrameView (copy), CellExtenderModule (copy)
	local UseLayoutValuesResult = UseLayoutValuesFunction()
	local UseStyleResult = UseStyleFunction()
	local UseTokensResult = if FFlagFontFacePlayerList or FFlagPlayerListContrastingTeamText then UseTokensFunction() else nil
	local IsSmallTouchDevice = p1.isSmallTouchDevice or false
	local IsDirectionalPreferred = p1.isDirectionalPreferred or false
	local TextEmphasis = UseStyleResult.Theme.TextEmphasis
	local TeamNameTextSize = UseLayoutValuesResult.TeamNameTextSize
	local NormalizeFontFaceResult = if FFlagFontFacePlayerList then NormalizeFontFaceFunction(UseTokensResult.Typography.CaptionLarge.Font) else UseStyleResult.Font.CaptionHeader.Font
	
	if IsDirectionalPreferred then
		TextEmphasis = UseLayoutValuesResult.DefaultTextStyle
		TeamNameTextSize = UseLayoutValuesResult.PlayerNameTextSize
		NormalizeFontFaceResult = if FFlagFontFacePlayerList then NormalizeFontFaceFunction(UseLayoutValuesResult.TeamEntryFont) else UseLayoutValuesResult.TeamEntryFont
	end
	if FFlagPlayerListContrastingTeamText then
		local Settings = UseStyleResult.Settings
		local Transparency = if IsSmallTouchDevice then 0.5 elseif IsDirectionalPreferred then if UseLayoutValuesResult.BackgroundStyle then UseLayoutValuesResult.BackgroundStyle.Default.Transparency else 0 else UseLayoutValuesResult.TeamEntryBackgroundTransparency
		local Color = if EnabledFunction() then UseStyleResult.Theme.BackgroundUIContrast.Color else UseStyleResult.Theme.BackgroundContrast.Color
		local ContrastingContentStyle = GetContrastingContentStyleFunction(p1.teamColor, Transparency, {
			Color3 = Color,
			Transparency = (UseLayoutValuesResult.OverrideBackgroundTransparency or 0) * Settings.PreferredTransparency
		}, UseTokensResult.DarkMode.Content.Emphasis, UseTokensResult.LightMode.Content.Emphasis)
		TextEmphasis = {
			Color = ContrastingContentStyle.Color3,
			Transparency = ContrastingContentStyle.Transparency,
			StrokeColor = TextEmphasis.StrokeColor,
			StrokeTransparency = TextEmphasis.StrokeTransparency
		}
	end
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: IsSmallTouchDevice (copy), UseStyleResult (copy), p1 (copy), FFlagPlayerListContrastingTeamText (upval), IsDirectionalPreferred (copy), UseLayoutValuesResult (copy)
		if IsSmallTouchDevice then
			local Settings = UseStyleResult.Settings
			
			return {
				Color = p1.teamColor,
				Transparency = if FFlagPlayerListContrastingTeamText then 0.5 else Settings.PreferredTransparency * 0.5
			}
		else
			return if IsDirectionalPreferred then {
				Color = p1.teamColor,
				Transparency = if UseLayoutValuesResult.BackgroundStyle then UseLayoutValuesResult.BackgroundStyle.Default.Transparency else 0
			} else {
				Color = p1.teamColor,
				Transparency = if FFlagPlayerListContrastingTeamText then UseLayoutValuesResult.TeamEntryBackgroundTransparency else UseLayoutValuesResult.TeamEntryBackgroundTransparency * UseStyleResult.Settings.PreferredTransparency
			}
		end
	end, {
		IsSmallTouchDevice,
		IsDirectionalPreferred,
		p1.teamColor,
		UseStyleResult,
		UseLayoutValuesResult
	})
	local Properties = { Transparency = 1, Color = Color3.new(1, 1, 1) }
	local MaxLeaderstats = UseLayoutValuesResult.MaxLeaderstats
	local UseSignalStateResult = SignalsReactModule.useSignalState(p1.gameStats.getAllData)
	
	if IsSmallTouchDevice then
		local Data = {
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
				TextColor3 = TextEmphasis.Color,
				TextStrokeTransparency = TextEmphasis.StrokeTransparency,
				TextStrokeColor3 = TextEmphasis.StrokeColor,
				Text = p1.teamName,
				TextTruncate = Enum.TextTruncate.AtEnd
			}, {
				UIPadding = ReactModule.createElement("UIPadding", {
					PaddingLeft = UDim.new(0, UseLayoutValuesResult.TeamEntryTextPaddingMobile)
				})
			})
		}
		
		for StatName, Value in UseSignalStateResult do
			if MaxLeaderstats < Value.order(false) then continue end
			Data["GameStat_" .. StatName] = ReactModule.createElement(StatEntryContainerModule, {
				isTeamEntry = true,
				showStatTitle = false,
				statName = StatName,
				stat = p1.teamStats.getData(StatName, false),
				textStyle = TextEmphasis
			})
		end
		return ReactModule.createElement("Frame", {
			BorderSizePixel = 0,
			GroupTransparency = nil,
			LayoutOrder = p1.layoutOrder,
			Size = p1.size,
			BackgroundColor3 = UseMemoResult.Color,
			BackgroundTransparency = UseMemoResult.Transparency
		}, Data)
	else
		local Data1 = {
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
					overlayStyle = Properties
				}, {
					TeamName = ReactModule.createElement("TextLabel", {
						BackgroundTransparency = 1,
						Position = UDim2.new(0, 0, 0, 0),
						Size = UDim2.new(1, 0, 1, 0),
						TextXAlignment = Enum.TextXAlignment.Left,
						Font = if FFlagFontFacePlayerList then nil else NormalizeFontFaceResult,
						FontFace = if FFlagFontFacePlayerList then NormalizeFontFaceResult else nil,
						TextSize = TeamNameTextSize,
						TextColor3 = TextEmphasis.Color,
						TextStrokeTransparency = TextEmphasis.StrokeTransparency,
						TextStrokeColor3 = TextEmphasis.StrokeColor,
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
		
		for StatName, Value1 in UseSignalStateResult do
			if MaxLeaderstats < Value1.order(false) then continue end
			Data1["GameStat_" .. StatName] = ReactModule.createElement(StatEntryContainerModule, {
				isTeamEntry = true,
				showStatTitle = false,
				doubleOverlay = false,
				statName = StatName,
				stat = p1.teamStats.getData(StatName, false),
				backgroundStyle = UseMemoResult,
				overlayStyle = Properties,
				textStyle = TextEmphasis
			})
		end
		if not IsDirectionalPreferred then
			Data1.BackgroundExtender = ReactModule.createElement(CellExtenderModule, {
				layoutOrder = 100,
				doubleOverlay = false,
				size = UDim2.new(0, UseLayoutValuesResult.ExtraContainerPadding, 1, 0),
				backgroundStyle = UseMemoResult,
				overlayStyle = Properties
			})
		end
		return ReactModule.createElement("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			GroupTransparency = nil,
			Size = p1.size,
			BackgroundColor3 = Color3.new(1, 1, 1),
			LayoutOrder = p1.layoutOrder
		}, Data1)
	end
end)