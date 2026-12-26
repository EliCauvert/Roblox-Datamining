-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ChatAttachmentTileStatusModule = require(script.Parent.ChatAttachmentTileStatus)
local _ = require(BuildExperience.Chat.chatTypes)
local FFlagBuildChatAttachmentTileShiftBackgroundModule = require(BuildExperience.Flags.FFlagBuildChatAttachmentTileShiftBackground)
local FoundationProvider = FoundationModule.FoundationProvider
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local Progress = FoundationModule.Progress
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local ColorMode = FoundationModule.Enums.ColorMode
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize
local ProgressShape = FoundationModule.Enums.ProgressShape
local ProgressSize = FoundationModule.Enums.ProgressSize
local UsePreferencesFunction = FoundationModule.Hooks.usePreferences
local UseTokensFunction = FoundationModule.Hooks.useTokens

local function ColorModeScope(p1)
	-- upvalues: UsePreferencesFunction (copy), ReactModule (copy), View (copy), FoundationProvider (copy)
	local UsePreferencesResult = UsePreferencesFunction()
	
	return ReactModule.createElement(View, { Size = UDim2.fromScale(1, 1), ZIndex = p1.ZIndex }, {
		Provider = ReactModule.createElement(FoundationProvider, {
			colorMode = p1.colorMode,
			preferences = {
				preferredTextSize = UsePreferencesResult.preferredTextSize,
				preferredTransparency = UsePreferencesResult.preferredTransparency,
				reducedMotion = UsePreferencesResult.reducedMotion
			}
		}, p1.children)
	})
end

local function PendingOverlay(p1)
	-- upvalues: UseTokensFunction (copy), ReactModule (copy), ChatAttachmentTileStatusModule (copy), View (copy), ColorModeScope (copy), ColorMode (copy), Icon (copy), IconName (copy), IconSize (copy), Progress (copy), ProgressShape (copy), ProgressSize (copy)
	local UseTokensResult = UseTokensFunction()
	local UseBindingResult = ReactModule.useBinding(0)
	local IsStatusMatch = p1.status == ChatAttachmentTileStatusModule.Error
	
	return ReactModule.createElement(View, {
		tag = "size-full radius-medium",
		ZIndex = 2,
		backgroundStyle = UseTokensResult.Color.Common.Scrim,
		onActivated = if IsStatusMatch then p1.onRetry else nil,
		testId = `{p1.testId}.Scrim`
	}, {
		DarkMode = ReactModule.createElement(ColorModeScope, { colorMode = ColorMode.Dark }, {
			Status = ReactModule.createElement(View, {
				tag = "position-center-center anchor-center-center auto-xy",
				testId = `{p1.testId}.Status`
			}, {
				Indicator = if IsStatusMatch then ReactModule.createElement(Icon, {
					name = IconName.TriangleExclamation,
					size = IconSize.Small,
					testId = `{p1.testId}.ErrorIcon`
				}) else ReactModule.createElement(View, {
					tag = "auto-xy clip",
					GroupTransparency = UseBindingResult
				}, {
					Progress = ReactModule.createElement(Progress, {
						shape = ProgressShape.Circle,
						size = ProgressSize.Small,
						testId = `{p1.testId}.Progress`
					})
				})
			})
		})
	})
end

return function(p1)
	-- upvalues: UseTokensFunction (copy), ChatAttachmentTileStatusModule (copy), ReactModule (copy), IconButton (copy), IconName (copy), InputSize (copy), ButtonVariant (copy), View (copy), FFlagBuildChatAttachmentTileShiftBackgroundModule (copy), PendingOverlay (copy), ColorModeScope (copy), ColorMode (copy)
	local UseTokensResult = UseTokensFunction()
	
	if not (p1.aspectRatio > 0 and p1.aspectRatio < math.huge) then
		error(`ChatAttachmentTile needs a positive, finite aspectRatio, got {p1.aspectRatio}`)
	end
	local TestId = p1.testId or "ChatAttachmentTile"
	local Tile = p1.tile
	local Status = Tile.status or ChatAttachmentTileStatusModule.Ready
	local IsStatusMatch = Status == ChatAttachmentTileStatusModule.Ready
	local Size2000 = UseTokensResult.Size.Size_2000
	local XSmall = UseTokensResult.Padding.XSmall
	local IsMedia = p1.isMedia or not IsStatusMatch
	local Element = if Tile.onRemove == nil then nil else ReactModule.createElement(IconButton, {
		isCircular = true,
		ZIndex = 4,
		AnchorPoint = Vector2.new(1, 0),
		icon = IconName.X,
		onActivated = Tile.onRemove,
		Position = UDim2.new(1, -XSmall, 0, XSmall),
		size = InputSize.XSmall,
		variant = if IsMedia then ButtonVariant.OverMedia else ButtonVariant.Utility,
		testId = `{TestId}.Remove`
	})
	
	return ReactModule.createElement(View, {
		LayoutOrder = Tile.LayoutOrder,
		Size = UDim2.fromOffset(math.round(Size2000 * p1.aspectRatio / 2) * 2, Size2000),
		tag = {
			["radius-medium clip"] = true,
			["bg-shift-100"] = FFlagBuildChatAttachmentTileShiftBackgroundModule,
			["bg-surface-100"] = not FFlagBuildChatAttachmentTileShiftBackgroundModule
		},
		testId = TestId
	}, {
		Content = ReactModule.createElement(ReactModule.Fragment, nil, p1.children),
		Pending = if IsStatusMatch then nil else ReactModule.createElement(PendingOverlay, { status = Status, onRetry = Tile.onRetry, testId = TestId }),
		Press = if IsStatusMatch and Tile.onActivated ~= nil then ReactModule.createElement(View, {
			tag = "size-full radius-medium",
			ZIndex = 3,
			onActivated = Tile.onActivated,
			testId = `{TestId}.Press`
		}) else nil,
		Remove = if IsMedia and Element ~= nil then ReactModule.createElement(ColorModeScope, { ZIndex = 4, colorMode = ColorMode.Light }, { Remove = Element }) else Element
	})
end