-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local _ = require(script.Parent.LibraryTypes)
local ModelViewportModule = require(BuildExperience.Components.Library.ModelViewport)
local FFlagBuildExperienceLibraryTilePlaybackModule = require(BuildExperience.Flags.FFlagBuildExperienceLibraryTilePlayback)
local FFlagBuildExperienceLibraryFolderIconModule = require(BuildExperience.Flags.FFlagBuildExperienceLibraryFolderIcon)
local Image = FoundationModule.Image
local Icon = FoundationModule.Icon
local IconButton = FoundationModule.IconButton
local Text = FoundationModule.Text
local View = FoundationModule.View
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local IconName = FoundationModule.Enums.IconName
local IconSize = FoundationModule.Enums.IconSize
local InputSize = FoundationModule.Enums.InputSize

return ReactModule.memo(function(Frame)
	-- upvalues: FoundationModule (copy), FFlagBuildExperienceLibraryFolderIconModule (copy), IconName (copy), ReactModule (copy), Image (copy), ModelViewportModule (copy), Icon (copy), IconSize (copy), View (copy), FFlagBuildExperienceLibraryTilePlaybackModule (copy), IconButton (copy), InputSize (copy), ButtonVariant (copy), Text (copy)
	local UseTokensResult = FoundationModule.Hooks.useTokens()
	local UseScaledValueResult = FoundationModule.Hooks.useScaledValue(136)
	local UseScaledValueResult1 = FoundationModule.Hooks.useScaledValue(168)
	local HasOnActivated = Frame.onActivated ~= nil
	local TileKey = Frame.tileKey or (Frame.itemId or Frame.displayName)
	local FolderPreview = if FFlagBuildExperienceLibraryFolderIconModule and Frame.isFolder then nil else Frame.folderPreview
	local NoFolderPreview: boolean = Frame.isFolder and FolderPreview == nil
	local Model = if FolderPreview == nil then Frame.model else FolderPreview.model
	local Thumbnail = if FolderPreview == nil then Frame.thumbnail else FolderPreview.image
	local Folder = if NoFolderPreview then IconName.Folder elseif Frame.itemKind == "Sound" then IconName.Speaker elseif Frame.itemKind == "Image" then IconName.Image else IconName.TwoStackedSquares
	local Element = if Frame.itemKind == "Image" and Thumbnail ~= nil then ReactModule.createElement(Image, {
		tag = "size-full",
		Image = Thumbnail,
		ScaleType = Enum.ScaleType.Fit,
		testId = `Library.Tile.{TileKey}.Image`
	}) elseif Model == nil then ReactModule.createElement(Icon, {
		name = Folder,
		size = if NoFolderPreview or Frame.itemKind == "Sound" then UseTokensResult.Size.Size_900 else IconSize.Large,
		style = UseTokensResult.Color.Content.Default,
		testId = `Library.Tile.{TileKey}.Icon`
	}) else ReactModule.createElement(ModelViewportModule, {
		backgroundTransparency = 1,
		isInteractive = false,
		model = Model,
		unavailableText = Frame.unavailableText,
		size = UDim2.fromScale(1, 1),
		testId = `Library.Tile.{TileKey}.Model`
	})
	local Element1 = ReactModule.createElement(View, {
		LayoutOrder = 1,
		tag = "align-x-center align-y-center radius-medium clip bg-shift-200",
		Size = Frame.mediaSize or UDim2.fromScale(1, 0),
		aspectRatio = if Frame.mediaSize == nil then 1 else nil,
		testId = `Library.Tile.{TileKey}.MediaFrame`
	}, { Media = Element })
	local OnTogglePlayback = Frame.onTogglePlayback
	
	if FFlagBuildExperienceLibraryTilePlaybackModule and OnTogglePlayback ~= nil then
		Element1 = ReactModule.createElement(View, {
			LayoutOrder = 1,
			tag = "radius-medium clip bg-shift-200",
			Size = Frame.mediaSize or UDim2.fromScale(1, 0),
			aspectRatio = if Frame.mediaSize == nil then 1 else nil,
			testId = `Library.Tile.{TileKey}.MediaFrame`
		}, {
			Media = ReactModule.createElement(View, { tag = "align-x-center align-y-center size-full" }, { Media = Element }),
			Playback = ReactModule.createElement(View, {
				ZIndex = 2,
				tag = "position-bottom-right anchor-bottom-right auto-xy padding-small"
			}, {
				Button = ReactModule.createElement(IconButton, {
					isCircular = true,
					icon = if Frame.isSoundPlaying then IconName.PauseLarge else IconName.PlayLarge,
					onActivated = OnTogglePlayback,
					size = InputSize.Small,
					testId = `Library.Tile.{TileKey}.Playback`,
					variant = ButtonVariant.Emphasis
				})
			})
		})
	end
	return ReactModule.createElement(View, {
		LayoutOrder = Frame.LayoutOrder,
		onActivated = Frame.onActivated,
		selection = { Selectable = HasOnActivated },
		stateLayer = {
			affordance = FoundationModule.Enums.StateLayerAffordance.None
		},
		Size = Frame.Size or (if Frame.compact then UDim2.fromOffset(UseTokensResult.Size.Size_2400, UseScaledValueResult) else UDim2.fromOffset(UseTokensResult.Size.Size_3000, UseScaledValueResult1)),
		tag = {
			["radius-medium"] = true,
			["col gap-small"] = not Frame.compact
		},
		testId = `Library.Tile.{TileKey}`
	}, {
		Thumbnail = Element1,
		Content = ReactModule.createElement(View, {
			LayoutOrder = 2,
			tag = {
				["col position-bottom-left anchor-bottom-left size-full-800"] = Frame.compact,
				["col size-full-0 auto-y"] = not Frame.compact
			},
			testId = `Library.Tile.{TileKey}.Content`
		}, {
			Title = ReactModule.createElement(Text, {
				LayoutOrder = 1,
				tag = "text-title-medium text-align-x-left text-truncate-end content-emphasis",
				Text = Frame.displayName,
				TextYAlignment = Enum.TextYAlignment.Top,
				Size = UDim2.new(1, 0, 0, if Frame.compact then UseTokensResult.Size.Size_600 else UseTokensResult.Size.Size_1000)
			})
		})
	})
end)