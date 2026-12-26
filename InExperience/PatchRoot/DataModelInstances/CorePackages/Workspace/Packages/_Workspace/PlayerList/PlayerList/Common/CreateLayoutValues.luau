-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local MemoizeFunction = require(Parent1.AppCommonLib).memoize
local Images = require(Parent1.UIBlox).App.ImageSet.Images
local FoundationModule = require(Parent1.Foundation)
local FFlagPlayerListFoundationSubscriptionIconModule = require(Parent.Flags.FFlagPlayerListFoundationSubscriptionIcon)

return (MemoizeFunction(function(IsTenFoot, p1)
	-- upvalues: Images (copy), FFlagPlayerListFoundationSubscriptionIconModule (copy), FoundationModule (copy)
	local Data = { IsTenFoot = IsTenFoot }
	
	if IsTenFoot then
		Data.ContainerPosition = UDim2.new(0.5, 0, 0.5, 0)
		Data.ContainerSize = UDim2.new(0, 350, 0, 720)
		Data.AnchorPoint = Vector2.new(0.5, 0.5)
		Data.PlayerDropDownSizeX = 0
		Data.PlayerScrollListPosition = UDim2.new(0, 0, 0, 105)
		Data.PlayerScrollListSize = UDim2.new(1, 19, 1, 0)
		Data.PlayerScrollListInnerFramePosition = UDim2.new(0, 0, 0, 0)
		Data.PlayerScrollListInnerFrameSize = UDim2.new(1, 0, 1, 0)
		Data.EntrySizeX = 350
		Data.PlayerEntrySizeY = 100
		Data.EntryPadding = 5
		Data.TeamEntrySizeY = 32
		Data.StatEntrySizeX = 250
		Data.EntryXOffset = -20
		Data.BackgroundStyle = {
			Selected = nil,
			Default = { Transparency = 0.25, Color = Color3.fromRGB(60, 60, 60) },
			Hovered = {
				Transparency = 0.25,
				Color = Color3.fromRGB(50, 181, 255)
			},
			HoveredTitle = { Transparency = 0, Color = Color3.fromRGB(50, 181, 255) },
			Title = { Transparency = 0, Color = Color3.fromRGB(25, 25, 25) }
		}
		Data.TeamEntryBackgroundTransparency = 0.25
		Data.DefaultTextStyle = {
			Transparency = 0,
			StrokeTransparency = 0.75,
			Color = Color3.fromRGB(255, 255, 243),
			StrokeColor = Color3.fromRGB(34, 34, 34)
		}
		Data.HoveredTextStyle = {
			Transparency = 0,
			StrokeTransparency = 0.75,
			Color = Color3.fromRGB(19, 19, 19),
			StrokeColor = Color3.fromRGB(34, 34, 34)
		}
		Data.PlayerIconSize = UDim2.new(0, 64, 0, 64)
		Data.InitalPlayerEntryPadding = 18
		Data.PlayerEntryPadding = 8
		Data.PlayerEntryNamePadding = 8
		Data.TeamEntryTextPadding = 5
		Data.StatTextPadding = 0
		Data.PlayerNameSize = UDim2.new(1, -88, 1, 0)
		Data.PlayerNameTextSize = 32
		Data.StatTextSize = 32
		Data.ScrollImageColor = Color3.fromRGB(31, 31, 31)
		Data.ScrollImageTransparency = 0.5
	else
		Data.ContainerPadding = 4
		Data.ContainerPosition = UDim2.new(1, -4, 0, 4)
		Data.ContainerSize = UDim2.new(0, 0, 0.5, 0)
		Data.ExtraContainerPadding = 16
		Data.AnchorPoint = Vector2.new(1, 0)
		Data.PlayerDropDownSizeX = 300
		Data.PlayerDropDownOffset = 4
		Data.PlayerScrollListPosition = UDim2.new(0, 0, 0, 0)
		Data.PlayerScrollListSize = UDim2.new(1, -1, 1, 0)
		Data.EntryBaseSizeX = 150
		Data.EntrySizeIncreasePerStat = 11
		Data.PlayerEntrySizeY = 40
		Data.EntryPadding = 0
		Data.TeamEntrySizeY = 24
		Data.StatEntrySizeX = 66
		Data.TitleBarSizeY = 20
		Data.EntryXOffset = 0
		Data.TeamEntryBackgroundTransparency = 0.5
		Data.IconButtonBackgroundTransparency = 0.3
		Data.DropDownHeaderBackgroundTransparency = 0.1
		Data.OverrideBackgroundTransparency = 0.3
		Data.FadedBackgroundTransparency = 0.65
		Data.FadedBackgroundScaleDelta = 0.05
		Data.PlayerIconSize = UDim2.new(0, 16, 0, 16)
		Data.InitalPlayerEntryPadding = 12
		Data.PlayerEntryPadding = 12
		Data.PlayerEntryNamePadding = 4
		Data.TeamEntryTextPadding = 15
		Data.StatTextPadding = 4
		Data.PlayerNameSize = UDim2.new(1, -34, 1, 0)
		Data.PlayerNameTextSize = 14
		Data.StatTextSize = 14
		Data.ScrollImageColor = Color3.fromRGB(216, 216, 216)
		Data.ScrollImageTransparency = 0.5
		Data.ScrollBarOffset = 4
		Data.ScrollBarSize = 8
	end
	Data.TopBarOffset = p1.TopBarHeight
	Data.PlayerDropDownSizeXMobile = 327
	Data.ScrollBarSizeMobile = 2
	Data.PlayerNameSizeXMobile = 194
	Data.PlayerIconSizeMobile = UDim2.fromOffset(20, 20)
	Data.PlayerNameTextSizeMobile = 16
	Data.StatTextSizeMobile = 16
	Data.PlayerNamePaddingXMobile = 14
	Data.TeamEntryTextPadding = 15
	Data.TeamEntryTextPaddingMobile = 14
	Data.RowHoverColor = Color3.fromRGB(0, 0, 0)
	Data.RowDefaultColor = Color3.fromRGB(84, 84, 84)
	Data.MaxLeaderstats = 4
	Data.MaxLeaderstatsSmallScreen = 1
	Data.PlayerEntryFont = Enum.Font.SourceSans
	Data.TitlePlayerEntryFont = Enum.Font.SourceSansBold
	Data.TeamEntryFont = Enum.Font.SourceSans
	Data.StatFont = Enum.Font.SourceSans
	Data.TitleStatFont = Enum.Font.SourceSansBold
	Data.TeamStatFont = Enum.Font.SourceSansBold
	Data.StatNameFont = Enum.Font.SourceSans
	Data.PlayerIconBackgroundSize = UDim2.new(0, 66, 0, 66)
	Data.PlayerBackgroundImage = "rbxasset://textures/ui/PlayerList/CharacterImageBackground.png"
	Data.RobloxIconImage = "rbxasset://textures/ui/Shell/Icons/RobloxIcon24.png"
	Data.IconSelectedColor = Color3.fromRGB(19, 19, 19)
	Data.IconUnSelectedColor = Color3.fromRGB(255, 255, 255)
	Data.SelectedEntryColor = Color3.fromRGB(0, 255, 255)
	Data.ShadowImage = "rbxasset://textures/ui/PlayerList/TileShadowMissingTop.png"
	Data.ShadowSize = 5
	Data.ShadowSliceRect = Rect.new(6, 6, 9, 9)
	Data.DefaultThumbnail = "rbxasset://textures/ui/Shell/Icons/DefaultProfileIcon.png"
	Data.BlockedIcon = Images["icons/status/unavailable_small"]
	Data.FriendIcons = {
		[Enum.FriendStatus.Friend] = Images["icons/status/player/friend"],
		[Enum.FriendStatus.FriendRequestReceived] = Images["icons/status/player/pending"]
	}
	Data.FollowingIcon = Images["icons/status/player/following"]
	Data.PlaceOwnerIcon = Images["icons/status/player/developer"]
	Data.MembershipIcons = {
		[Enum.MembershipType.Premium] = Images["icons/status/premium_small"]
	}
	
	if FFlagPlayerListFoundationSubscriptionIconModule then
		Data.SubscriptionIcon = {
			isFoundationIcon = true,
			name = FoundationModule.Enums.IconName.RobloxPlus
		}
	else
		Data.SubscriptionIcon = Images["icons/menu/gem_small"]
	end
	Data.CustomPlayerIcons = {
		[7210880] = "rbxassetid://134032333",
		[13268404] = "rbxassetid://113059239",
		[261] = "rbxassetid://105897927"
	}
	Data.NeutralTeamColor = BrickColor.new("White")
	Data.NeutralTeamName = "Neutral"
	Data.DropDownButtonSizeY = 56
	Data.DropDownButtonPadding = 0
	Data.DropDownPadding = 10
	Data.DropDownRightOptionSize = 55
	Data.DropDownIconSize = 36
	Data.DropDownHeaderSizeY = 80
	Data.DropDownHeaderBackgroundSize = 65
	Data.DropDownScreenSidePadding = 4
	
	return Data
end))