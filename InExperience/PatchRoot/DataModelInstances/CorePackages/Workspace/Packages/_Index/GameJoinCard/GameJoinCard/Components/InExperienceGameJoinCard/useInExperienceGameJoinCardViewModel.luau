-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SignalsReactModule = require(Parent.SignalsReact)
local FoundationModule = require(Parent.Foundation)
local DataHydrationModule = require(Parent.DataHydration)
local UserProfileStore = require(Parent.UserProfiles.Stores).UserProfileStore
local UseExperienceBannerImageFunction = require(Parent.GameDetail).useExperienceBannerImage
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(GameJoinCard.Components.Actions.Types)
local TextKeysModule = require(GameJoinCard.Components.Actions.TextKeys)
local _ = require(GameJoinCard.Components.MobileGameJoinCard.MobileGameJoinCard)
local _ = require(script.Parent.Types)
local GetRbxThumbFunction = FoundationModule.Utility.getRbxThumb
local ThumbnailType = FoundationModule.Enums.ThumbnailType
local ThumbnailSize = FoundationModule.Enums.ThumbnailSize
local ButtonVariant = FoundationModule.Enums.ButtonVariant
local InputSize = FoundationModule.Enums.InputSize
local DataStatus = DataHydrationModule.DataStatus
local PresenceType = DataHydrationModule.Presence.PresenceEnums.PresenceType
local GetResult = DataHydrationModule.Presence.PresenceStore.get()
local GetResult1 = UserProfileStore.get()

local function noop() end

local function isInGame(Presence): boolean --[[ Line: 49 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PresenceType (copy)
	return Presence ~= nil and (Presence.userPresenceType == PresenceType.InGame and Presence.universeId ~= "")
end

return function(p1)
	-- upvalues: ReactModule (copy), SignalsModule (copy), GetResult (copy), DataStatus (copy), SignalsReactModule (copy), PresenceType (copy), GetResult1 (copy), UseExperienceBannerImageFunction (copy), GetRbxThumbFunction (copy), ThumbnailType (copy), ThumbnailSize (copy), UseLocalizationFunction (copy), TextKeysModule (copy), UserCtaAction (copy), ButtonVariant (copy), InputSize (copy), noop (copy), isInGame (copy)
	local UserId = p1.userId
	local OnJoinFunction = p1.onJoin
	local OnCloseFunction = p1.onClose
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), GetResult (upval), UserId (copy), DataStatus (upval)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: GetResult (upval), UserId (upval), DataStatus (upval)
			local PresenceByUserId = GetResult.GetPresenceByUserId(UserId)
			local DataResult = PresenceByUserId.data(p2)
			
			return {
				presence = DataResult,
				isLoading = DataResult == nil and PresenceByUserId.status(p2) == DataStatus.NotReady
			}
		end)
	end, { UserId })))
	local Presence = UseSignalStateResult.presence
	local IsInGame: boolean = isInGame(Presence)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: GetResult1 (upval), UserId (copy)
		return GetResult1.fetchNamesByUserIds({ UserId })
	end, { UserId })
	local UseSignalStateResult1 = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: SignalsModule (upval), UseMemoResult (copy)
		return SignalsModule.createComputed(function(p2)
			-- upvalues: UseMemoResult (upval)
			local UseMemoResultResult = UseMemoResult(p2)
			local Entry = UseMemoResultResult and (UseMemoResultResult.data and UseMemoResultResult.data[1])
			local CombinedName = if Entry and Entry.names then Entry.names.getCombinedName(p2) else ""
			
			return {
				name = CombinedName,
				isLoading = CombinedName == "" and (UseMemoResultResult ~= nil and UseMemoResultResult.status == "fetching")
			}
		end)
	end, { UseMemoResult })))
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: IsInGame (copy), UseStateResult2 (copy), Presence (copy)
		if IsInGame then
			UseStateResult2(Presence)
		end
	end, { Presence, IsInGame })
	local Presence1 = if IsInGame then Presence else UseStateResult
	local UniverseId = if Presence1 then Presence1.universeId else ""
	local UseExperienceBannerImageResult = UseExperienceBannerImageFunction(UniverseId, if Presence1 and Presence1.rootPlaceId ~= "" then Presence1.rootPlaceId else nil)
	local RbxThumb = if UniverseId == "" then nil else GetRbxThumbFunction(ThumbnailType.GameIcon, UniverseId, ThumbnailSize.Medium)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: IsInGame (copy), Presence (copy), UserId (copy)
		return if IsInGame and Presence ~= nil then {
			userId = UserId,
			placeId = Presence.placeId,
			rootPlaceId = Presence.rootPlaceId,
			universeId = Presence.universeId
		} else nil
	end, { UserId, Presence, IsInGame })
	local UseRefResult = ReactModule.useRef(false)
	local UseResult = ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), UseMemoResult1 (copy), OnJoinFunction (copy), OnCloseFunction (copy)
		if not UseRefResult.current and UseMemoResult1 ~= nil then
			UseRefResult.current = true
			OnJoinFunction(UseMemoResult1)
			OnCloseFunction()
		end
	end, { UseMemoResult1, OnJoinFunction, OnCloseFunction })
	local IsLoading = UseSignalStateResult.isLoading or UseSignalStateResult1.isLoading
	
	return {
		onViewProfile = nil,
		onViewExperienceDetails = nil,
		canUsePlatformChat = false,
		ageCheckRequired = false,
		areActionsLoading = false,
		disableAppTelemetry = true,
		onClose = OnCloseFunction,
		onJoin = UseResult,
		userId = UserId,
		universeId = UniverseId,
		playerName = UseSignalStateResult1.name,
		experienceName = if Presence1 then Presence1.lastLocation else "",
		bannerImageUrl = UseExperienceBannerImageResult.url,
		thumbnailImageUrl = RbxThumb,
		onChat = noop,
		isLoading = IsLoading,
		isInExperience = IsInGame,
		actions = {
			{
				keepOpenOnActivate = true,
				id = UserCtaAction.JoinExperience,
				text = UseLocalizationFunction({ join = TextKeysModule[UserCtaAction.JoinExperience] }).join,
				variant = ButtonVariant.Emphasis,
				inputSize = InputSize.Medium,
				width = UDim.new(1, 0),
				isLoading = IsLoading,
				isDisabled = not IsInGame,
				onActivated = UseResult
			}
		}
	}
end