local Parent = script:FindFirstAncestor("SocialCards").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local LocalizationRoactContext = require(Parent.Localization).LocalizationRoactContext
local PartyStatesInChatModule = require(Parent.Squads.PartyStatesInChat)
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local LoggerModule = require(Parent.Squads.Logger)
local SquadButtonSourceEnum = require(Parent.Squads.Enums).SquadButtonSourceEnum
local SquadComponentAccessWrapperModule = require(Parent.Squads.SquadComponentAccessWrapper)
local SquadJoinButtonModule = require(Parent.Squads.SquadJoinButton)
local AvatarGroupType = FoundationModule.Enums.AvatarGroupType
local AvatarIconGroup = FoundationModule.AvatarIconGroup
local AvatarIconSize = FoundationModule.Enums.AvatarIconSize
local Strings = PartyStatesInChatModule.Strings
local UseTokensFunction = FoundationModule.Hooks.useTokens
local t = {}

local function formatOrFallback(UseContextResult, Key, English, p1)
	-- upvalues: t (copy), LoggerModule (copy)
	if UseContextResult == nil then
		return English
	end
	local Success, Result = pcall(function()
		-- upvalues: UseContextResult (copy), Key (copy), p1 (copy)
		return UseContextResult:Format(Key, p1)
	end)
	
	if Success and Result ~= "" then
		return Result
	end
	if not t[Key] then
		t[Key] = true
		LoggerModule:warning("PartyGameCard: no translation for {}, showing the en-US copy", Key)
	end
	return English
end

return function(p1)
	-- upvalues: UseNavigationFunction (copy), UseTokensFunction (copy), ReactModule (copy), LocalizationRoactContext (copy), formatOrFallback (copy), Strings (copy), FoundationModule (copy), AvatarIconGroup (copy), AvatarIconSize (copy), AvatarGroupType (copy), SquadComponentAccessWrapperModule (copy), SquadJoinButtonModule (copy), SquadButtonSourceEnum (copy)
	local UseNavigationResult = UseNavigationFunction()
	local UseTokensResult = UseTokensFunction()
	local UseContextResult = ReactModule.useContext(LocalizationRoactContext)
	local config = {
		partyInGame = formatOrFallback(UseContextResult, Strings.PartyInGame.key, "Party in " .. p1.gameName, { gameName = p1.gameName }),
		playing = if #p1.playingUserIds > 1 then formatOrFallback(UseContextResult, Strings.ArePlaying.key, Strings.ArePlaying.english) elseif UseContextResult then UseContextResult:Format(Strings.IsPlaying.key) else ""
	}
	
	return ReactModule.createElement(FoundationModule.View, {
		tag = "size-full-0 auto-y radius-large bg-shift-200",
		testId = "party-game-card",
		layout = {
			FillDirection = Enum.FillDirection.Vertical,
			Padding = UDim.new(0, UseTokensResult.Gap.Small),
			SortOrder = Enum.SortOrder.LayoutOrder
		},
		padding = {
			bottom = UDim.new(0, UseTokensResult.Padding.Medium),
			left = UDim.new(0, UseTokensResult.Padding.Large),
			right = UDim.new(0, UseTokensResult.Padding.Large),
			top = UDim.new(0, UseTokensResult.Padding.Medium)
		},
		selection = { Selectable = true }
	}, {
		InfoContainer = ReactModule.createElement(FoundationModule.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1,
			layout = {
				FillDirection = Enum.FillDirection.Horizontal,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, UseTokensResult.Gap.Large),
				VerticalAlignment = Enum.VerticalAlignment.Center
			}
		}, {
			GameIcon = ReactModule.createElement(FoundationModule.Image, {
				LayoutOrder = 1,
				tag = "radius-medium",
				testId = "party-game-card-icon",
				Image = string.format("rbxthumb://type=GameIcon&id=%s&w=150&h=150", p1.universeId),
				Size = UDim2.fromOffset(UseTokensResult.Size.Size_1000, UseTokensResult.Size.Size_1000)
			}),
			TextContainer = ReactModule.createElement(FoundationModule.View, {
				tag = "auto-y",
				LayoutOrder = 2,
				Size = UDim2.new(1, -UseTokensResult.Size.Size_1000 - UseTokensResult.Gap.Large, 0, 0),
				layout = {
					FillDirection = Enum.FillDirection.Vertical,
					Padding = UDim.new(0, UseTokensResult.Gap.XSmall),
					SortOrder = Enum.SortOrder.LayoutOrder
				}
			}, {
				Title = ReactModule.createElement(FoundationModule.Text, {
					tag = "size-full-0 auto-y",
					LayoutOrder = 1,
					testId = "party-game-card-title",
					backgroundStyle = UseTokensResult.Color.None,
					fontStyle = UseTokensResult.Typography.TitleMedium,
					Text = config.partyInGame,
					TextXAlignment = Enum.TextXAlignment.Left,
					textStyle = UseTokensResult.Color.Content.Emphasis,
					TextTruncate = Enum.TextTruncate.AtEnd
				}),
				Players = ReactModule.createElement(FoundationModule.View, {
					tag = "auto-xy",
					LayoutOrder = 2,
					layout = {
						FillDirection = Enum.FillDirection.Horizontal,
						Padding = UDim.new(0, UseTokensResult.Gap.XSmall),
						SortOrder = Enum.SortOrder.LayoutOrder,
						VerticalAlignment = Enum.VerticalAlignment.Center
					}
				}, {
					Faces = ReactModule.createElement(AvatarIconGroup, {
						LayoutOrder = 1,
						testId = "party-game-card-faces",
						avatars = p1.playingUserIds,
						backplateStyle = UseTokensResult.Color.None,
						size = AvatarIconSize.Small,
						type = AvatarGroupType.Stacked
					}),
					Playing = ReactModule.createElement(FoundationModule.Text, {
						tag = "auto-xy",
						LayoutOrder = 2,
						backgroundStyle = UseTokensResult.Color.None,
						fontStyle = UseTokensResult.Typography.LabelSmall,
						Text = config.playing,
						textStyle = UseTokensResult.Color.Content.Muted,
						TextTruncate = Enum.TextTruncate.AtEnd
					})
				})
			})
		}),
		ActionButton = ReactModule.createElement(SquadComponentAccessWrapperModule, { parentChannelId = p1.conversationId }, {
			ReactModule.createElement(SquadJoinButtonModule, {
				isFullWidth = true,
				isInCard = true,
				layoutOrder = 3,
				shouldAnimate = false,
				conversationId = p1.conversationId,
				onActivated = function()
					-- upvalues: UseNavigationResult (copy), p1 (copy)
					UseNavigationResult.navigate("SquadLobby", { conversationId = p1.conversationId })
				end,
				squadButtonSource = SquadButtonSourceEnum.PartyStartedCard,
				squadLocation = p1.squadLocation,
				analyticsInfo = p1.analyticsInfo,
				logPendingImpression = p1.logPendingImpression
			})
		})
	})
end