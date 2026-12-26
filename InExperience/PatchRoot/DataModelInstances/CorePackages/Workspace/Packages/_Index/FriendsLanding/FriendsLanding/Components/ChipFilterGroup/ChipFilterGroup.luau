-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local DependencyArrayFunction = require(Parent.RoactUtils).Hooks.dependencyArray
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Chip = FoundationModule.Chip
local FilterStatesModule = require(FriendsLanding.Friends.filterStates)
local FriendsLandingContextModule = require(FriendsLanding.FriendsLandingContext)
local FFlagDisableFriendsLandingFilterChipsWithNoFriendsModule = require(FriendsLanding.Flags.FFlagDisableFriendsLandingFilterChipsWithNoFriends)
local FFlagTrustedFriendStarEnabled = require(Parent.SharedFlags).FFlagTrustedFriendStarEnabled
local Ids = {
	FilterStatesModule.All,
	FilterStatesModule.Online,
	FilterStatesModule.Trusted
}
local Map = {
	[FilterStatesModule.All] = "all",
	[FilterStatesModule.Online] = "online",
	[FilterStatesModule.Trusted] = "trusted"
}
local List = {
	"allFriendsChip",
	"onlineFriendsChip",
	"trustedFriendsChip"
}

function ChipFilterGroup(p1)
	-- upvalues: ReactModule (copy), FriendsLandingContextModule (copy), UseLocalizationFunction (copy), Ids (copy), List (copy), Chip (copy), FFlagTrustedFriendStarEnabled (copy), Map (copy), FilterStatesModule (copy), FoundationModule (copy), FFlagDisableFriendsLandingFilterChipsWithNoFriendsModule (copy), DependencyArrayFunction (copy)
	local Filter = ReactModule.useContext(FriendsLandingContextModule.Context).filter
	local UseLocalizationResult = UseLocalizationFunction({
		all = "Feature.Friends.Label.All",
		online = "Common.Presence.Label.Online",
		trusted = "Feature.Friends.TrustedConnection.Label.Trusted"
	})
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: Ids (upval), List (upval), ReactModule (upval), Chip (upval), FFlagTrustedFriendStarEnabled (upval), Map (upval), UseLocalizationResult (copy), FilterStatesModule (upval), FoundationModule (upval), p1 (copy), Filter (copy), FFlagDisableFriendsLandingFilterChipsWithNoFriendsModule (upval)
		local Elements = {}
		
		for LayoutOrder, Id in ipairs(Ids) do
			Elements[List[LayoutOrder]] = ReactModule.createElement(Chip, {
				id = Id,
				testId = if FFlagTrustedFriendStarEnabled then `--social-friends-landing-chip-filter-{Map[Id]}` else nil,
				text = UseLocalizationResult[Map[Id]],
				leading = if FFlagTrustedFriendStarEnabled and Id == FilterStatesModule.Trusted then FoundationModule.Enums.IconName.CircleStar else nil,
				LayoutOrder = LayoutOrder,
				onActivated = function()
					-- upvalues: p1 (upval), Id (copy)
					p1.onActivated(Id)
				end,
				isChecked = Filter == Id,
				isDisabled = if FFlagDisableFriendsLandingFilterChipsWithNoFriendsModule then p1.isDisabled else nil
			})
		end
		return Elements
	end, DependencyArrayFunction(UseLocalizationResult, Filter, p1.onActivated, if FFlagDisableFriendsLandingFilterChipsWithNoFriendsModule then p1.isDisabled else nil))
	
	return ReactModule.createElement("Frame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Size = UDim2.new(1, 0, 0, 32),
		LayoutOrder = p1.layoutOrder
	}, {
		Layout = ReactModule.createElement("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			HorizontalAlignment = Enum.HorizontalAlignment.Left,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
			Padding = UDim.new(0, 8)
		}),
		allFriendsChip = UseMemoResult.allFriendsChip,
		onlineFriendsChip = UseMemoResult.onlineFriendsChip,
		trustedFriendsChip = UseMemoResult.trustedFriendsChip
	})
end

return ChipFilterGroup