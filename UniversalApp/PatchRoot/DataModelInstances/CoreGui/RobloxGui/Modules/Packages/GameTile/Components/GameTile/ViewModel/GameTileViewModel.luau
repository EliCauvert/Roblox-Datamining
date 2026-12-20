local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent.Parent
local GetReducedMotionModule = require(Parent.Adaptivity.Display.getReducedMotion)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)
local SignalsModule = require(Parent.Signals)
local CreateTileStateModule = require(Parent.Tile.Components.BoundTile.ViewModel.createTileState)
local BuildTileInputsModule = require(script.Parent.buildTileInputs)
local CreateGameTileOverflowMenuModule = require(script.Parent.createGameTileOverflowMenu)
local CreateGameTileVideoModule = require(script.Parent.createGameTileVideo)
local CreateHoldToPlayModule = require(script.Parent.createHoldToPlay)
local CreateHoverShadowStepModule = require(script.Parent.createHoverShadowStep)
local CreateTileActivationModule = require(script.Parent.createTileActivation)
local CreateTileHiddenStateModule = require(script.Parent.createTileHiddenState)
local CreateTileHoverModule = require(script.Parent.createTileHover)

local function _(p1)
	-- upvalues: TypedTutilsModule (copy)
	return (TypedTutilsModule.shallowMemo(function(p2)
		-- upvalues: p1 (copy)
		local InputsResult = p1.inputs(p2)
		
		return {
			ratingText = InputsResult.ratingText,
			playerCount = InputsResult.playerCount,
			ageRatingText = InputsResult.ageRatingText,
			disableDefaultFooterLogic = InputsResult.disableDefaultFooterLogic,
			metadataFontStyle = InputsResult.metadataFontStyle,
			useFooterComponentAsDefault = InputsResult.useFooterComponentAsDefault,
			disableDefaultPlayButtonOnHover = InputsResult.disableDefaultPlayButtonOnHover,
			collectionId = InputsResult.collectionId,
			triggerFeedback = InputsResult.triggerFeedback,
			shouldDisableHoldToPlay = InputsResult.shouldDisableHoldToPlay,
			imageAspectRatio = InputsResult.imageAspectRatio,
			titleText = InputsResult.titleText,
			image = InputsResult.image,
			isContained = InputsResult.isContained,
			backgroundImage = InputsResult.backgroundImage,
			containmentPadding = InputsResult.containmentPadding,
			cornerRadius = InputsResult.cornerRadius,
			titleLines = InputsResult.titleLines,
			holdActionConfig = InputsResult.holdActionConfig,
			thumbnailBackgroundStyle = InputsResult.thumbnailBackgroundStyle,
			titleFont = InputsResult.titleFont,
			enableLegacyHoverState = InputsResult.enableLegacyHoverState,
			bottomButtonGap = InputsResult.bottomButtonGap,
			backgroundStyle = InputsResult.backgroundStyle,
			titleTextXAlignment = InputsResult.titleTextXAlignment,
			imagePadding = InputsResult.imagePadding,
			imageCornerRadius = InputsResult.imageCornerRadius,
			layoutOrder = InputsResult.layoutOrder,
			selectionOrder = InputsResult.selectionOrder,
			setGuiObject = InputsResult.setGuiObject
		}
	end))
end

return function(p1)
	-- upvalues: Parent (copy), Components (copy), CreateTileHoverModule (copy), SignalsModule (copy), CreateTileHiddenStateModule (copy), CreateGameTileOverflowMenuModule (copy), CreateGameTileVideoModule (copy), HostFlagsModule (copy), CreateHoldToPlayModule (copy), CreateTileActivationModule (copy), TypedTutilsModule (copy), BuildTileInputsModule (copy), CreateTileStateModule (copy), CreateHoverShadowStepModule (copy), GetReducedMotionModule (copy)
	local PlayButtonModule = require(Parent.GamePlayButton.Components.PlayButton)
	local BuildActiveFriendsFooterModule = require(Components.GameTileActiveFriendsFooter.ViewModel.buildActiveFriendsFooter)
	local v1 = nil
	local config = { onHoverChanged = nil }
	local TileHoverModule = CreateTileHoverModule(p1, function(p2)
		-- upvalues: config (copy)
		local OnHoverChangedFunction: (any) -> () = config.onHoverChanged
		
		if OnHoverChangedFunction ~= nil then
			OnHoverChangedFunction(p2)
		end
	end)
	local IsMouseOverFunction = TileHoverModule.isMouseOver
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	
	local function isFeedbackSupported(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).isFeedbackEnabled == true and (p1.inputs(p2).collectionId ~= nil and p1.inputs(p2).collectionId ~= "")
	end
	
	local TileHiddenState = CreateTileHiddenStateModule.createTileHiddenState(p1, isFeedbackSupported)
	
	local function hasFriendInGame(p2)
		-- upvalues: Parent (upval), p1 (copy)
		return require(Parent.Friends.Generated.StateStores.FriendshipsStateStore).get().hasFriendsInGame(p1.inputs(p2).universeId, p2 or false)
	end
	
	local config1 = {
		isHidden = TileHiddenState,
		isSelected = Signal,
		guiObject = Signal1,
		isMouseOver = IsMouseOverFunction
	}
	local GameTileOverflowMenuModule = CreateGameTileOverflowMenuModule(p1, config1, isFeedbackSupported)
	local GameTileVideoModule = CreateGameTileVideoModule(p1, config1, function(p2): boolean
		-- upvalues: TileHiddenState (copy)
		return not TileHiddenState(p2)
	end)
	local Frozen = table.freeze({
		isSelected = Signal,
		selectedGuiObject = function(p2)
			-- upvalues: Signal (copy), Signal1 (copy)
			return if Signal(p2) then Signal1(p2) else nil
		end
	})
	
	local function getSelection()
		-- upvalues: Frozen (copy)
		return Frozen
	end
	
	local function isAgeRatingFooterShown(p2)
		-- upvalues: p1 (copy), IsMouseOverFunction (copy), Signal (copy)
		local AgeRatingText = p1.inputs(p2).ageRatingText
		
		return AgeRatingText ~= nil and (AgeRatingText ~= "" and (IsMouseOverFunction(p2) or Signal(p2)))
	end
	
	local function shouldUseServerActiveFriendsFooter(p2): boolean
		-- upvalues: HostFlagsModule (upval), p1 (copy)
		return if HostFlagsModule().FFlagSduiActiveFriendsFooterTreatment then p1.inputs(p2).hasActiveFriendsFooterComponent == true else false
	end
	
	local function onActiveFriendsActivated()
		-- upvalues: p1 (copy)
		if p1.peekInputs().onActiveFriendsActivated ~= nil then
			local OnActiveFriendsActivatedFunction: () -> () = p1.peekInputs().onActiveFriendsActivated
			
			if OnActiveFriendsActivatedFunction then
				OnActiveFriendsActivatedFunction()
			end
		end
	end
	
	local v2 = nil
	
	local function activeFriendsFooter(p2)
		-- upvalues: Parent (upval), p1 (copy), HostFlagsModule (upval), BuildActiveFriendsFooterModule (copy), v2 (ref), onActiveFriendsActivated (copy)
		if not require(Parent.Friends.Generated.StateStores.FriendshipsStateStore).get().hasFriendsInGame(p1.inputs(p2).universeId, p2 or false) or (if HostFlagsModule().FFlagSduiActiveFriendsFooterTreatment then p1.inputs(p2).hasActiveFriendsFooterComponent == true else false) then
			return nil
		end
		local BuildResult = BuildActiveFriendsFooterModule.build({
			testId = "--sdui-game-tile-footer-active-friends",
			universeId = p1.inputs(p2).universeId
		}, p2 or false)
		local v3 = v2
		
		if v3 == nil or not BuildActiveFriendsFooterModule.isSame(v3, BuildResult) then
			local config = {
				footer = BuildResult.footer,
				text = BuildResult.text,
				avatars = BuildResult.avatars,
				onActivated = onActiveFriendsActivated
			}
			v2 = config
			
			return config
		else
			return v3
		end
	end
	
	local OptionalChild = p1.createOptionalChild(PlayButtonModule.definition, function(p2)
		-- upvalues: IsMouseOverFunction (copy), p1 (copy), TileHoverModule (copy)
		if not IsMouseOverFunction(p2) then
			return nil
		elseif p1.inputs(p2).disableDefaultPlayButtonOnHover then
			return nil
		else
			local HoverPlayButtonInputsFunction = p1.inputs(p2).hoverPlayButtonInputs
			
			if HoverPlayButtonInputsFunction == nil then
				return nil
			else
				local IsEnableLegacyHoverState = p1.inputs(p2).enableLegacyHoverState == true
				
				return HoverPlayButtonInputsFunction({
					variant = if IsEnableLegacyHoverState then "fill" else "compact",
					onActivatedEffect = TileHoverModule.clearHover
				})
			end
		end
	end)
	local HoldToPlayModule = CreateHoldToPlayModule(p1, config1)
	local TileActivationModule = CreateTileActivationModule(p1, HoldToPlayModule.consumePress, function()
		-- upvalues: p1 (copy)
		return p1.peekInputs().onActivated
	end)
	p1.whileAttached(function(p2)
		-- upvalues: HoldToPlayModule (copy), GameTileOverflowMenuModule (copy), v1 (ref)
		HoldToPlayModule.refresh()
		GameTileOverflowMenuModule.refreshKey()
		p2.onDispose(function()
			-- upvalues: HoldToPlayModule (upval), GameTileOverflowMenuModule (upval), v1 (upval)
			HoldToPlayModule.stop()
			GameTileOverflowMenuModule.stop()
			v1.endHover()
		end)
	end)
	
	local function onSelectionGained()
		-- upvalues: Signal2 (copy), HoldToPlayModule (copy), GameTileOverflowMenuModule (copy)
		Signal2(true)
		HoldToPlayModule.refresh()
		GameTileOverflowMenuModule.refreshKey()
	end
	
	local function onSelectionLost()
		-- upvalues: Signal2 (copy), HoldToPlayModule (copy), GameTileOverflowMenuModule (copy)
		Signal2(false)
		HoldToPlayModule.refresh()
		GameTileOverflowMenuModule.refreshKey()
		GameTileOverflowMenuModule.onSelectionLost()
	end
	
	CreateTileHiddenStateModule.watchTileHidden(p1, TileHiddenState, function()
		-- upvalues: GameTileOverflowMenuModule (copy), v1 (ref), Signal2 (copy), HoldToPlayModule (copy)
		GameTileOverflowMenuModule.closeSilently()
		v1.endHover()
		Signal2(false)
		HoldToPlayModule.refresh()
		GameTileOverflowMenuModule.refreshKey()
		GameTileOverflowMenuModule.onSelectionLost()
	end, function(): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(false).isFeedbackEnabled == true and (p1.inputs(false).collectionId ~= nil and p1.inputs(false).collectionId ~= "")
	end)
	local ShallowMemoResult = TypedTutilsModule.shallowMemo(function(p2)
		-- upvalues: p1 (copy), Parent (upval)
		local AgeRatingText = p1.inputs(p2).ageRatingText
		local RatingText = p1.inputs(p2).ratingText
		local PlayerCount = p1.inputs(p2).playerCount
		local AbbreviateResult = if PlayerCount then if PlayerCount == -1 then "--" else require(Parent.Localization.NumberLocalization).abbreviate(PlayerCount, require(Parent.Localization.createLocalizationStore).getLocalizationStore().getLocaleId(p2)) else nil
		
		if AgeRatingText == "" then
			AgeRatingText = nil
		end
		if RatingText == "" then
			RatingText = nil
		end
		return {
			ageRatingText = AgeRatingText,
			ratingText = RatingText,
			playerCountText = AbbreviateResult
		}
	end)
	
	local function onGuiObjectChanged(p2)
		-- upvalues: Signal1 (copy), Signal2_1 (copy), HoldToPlayModule (copy), p1 (copy)
		if p2 ~= Signal1(false) then
			Signal2_1(p2)
			HoldToPlayModule.refresh()
		end
		local SetGuiObjectFunction: (any) -> () = p1.peekInputs().setGuiObject
		
		if SetGuiObjectFunction then
			SetGuiObjectFunction(p2)
		end
		local OnGuiObjectChangedFunction: (any) -> () = p1.peekInputs().onGuiObjectChanged
		
		if OnGuiObjectChangedFunction then
			OnGuiObjectChangedFunction(p2)
		end
	end
	
	local config2 = {
		onActivated = TileActivationModule.onActivated,
		onHoldCompleted = function(p2)
			-- upvalues: p1 (copy)
			local OnHoldCompletedFunction: (any) -> () = p1.peekInputs().onHoldCompleted
			
			if OnHoldCompletedFunction then
				OnHoldCompletedFunction(p2)
			end
		end,
		onTouchLongPress = GameTileOverflowMenuModule.onTouchLongPress,
		setGuiObject = onGuiObjectChanged,
		onGuiStateChanged = TileActivationModule.onGuiStateChanged,
		onMouseEnter = TileHoverModule.onMouseEnter,
		onMouseLeave = TileHoverModule.onMouseLeave,
		onSelectionGained = onSelectionGained,
		onSelectionLost = onSelectionLost
	}
	local TileStateModule = CreateTileStateModule({
		inputs = TypedTutilsModule.shallowMemo(function(p2)
			-- upvalues: BuildTileInputsModule (upval), p1 (copy), TileHiddenState (copy), IsMouseOverFunction (copy), config2 (copy)
			return BuildTileInputsModule.buildTileInputs(p1.inputs(p2), {
				isHidden = TileHiddenState(p2),
				isHovered = IsMouseOverFunction(p2),
				isFeedbackSupported = p1.inputs(p2).isFeedbackEnabled == true and (p1.inputs(p2).collectionId ~= nil and p1.inputs(p2).collectionId ~= "")
			}, config2)
		end),
		whileAttached = p1.whileAttached,
		defaultFocusRef = p1.defaultFocusRef
	})
	p1.defaultFocus({
		self = true,
		ready = function(p2): boolean
			-- upvalues: TileHiddenState (copy)
			return not TileHiddenState(p2)
		end
	})
	v1 = CreateHoverShadowStepModule(p1, config1, IsMouseOverFunction)
	config.onHoverChanged = v1.onHoverChanged
	
	return {
		content = TypedTutilsModule.shallowMemo(function(p2)
			-- upvalues: p1 (copy)
			local InputsResult = p1.inputs(p2)
			
			return {
				ratingText = InputsResult.ratingText,
				playerCount = InputsResult.playerCount,
				ageRatingText = InputsResult.ageRatingText,
				disableDefaultFooterLogic = InputsResult.disableDefaultFooterLogic,
				metadataFontStyle = InputsResult.metadataFontStyle,
				useFooterComponentAsDefault = InputsResult.useFooterComponentAsDefault,
				disableDefaultPlayButtonOnHover = InputsResult.disableDefaultPlayButtonOnHover,
				collectionId = InputsResult.collectionId,
				triggerFeedback = InputsResult.triggerFeedback,
				shouldDisableHoldToPlay = InputsResult.shouldDisableHoldToPlay,
				imageAspectRatio = InputsResult.imageAspectRatio,
				titleText = InputsResult.titleText,
				image = InputsResult.image,
				isContained = InputsResult.isContained,
				backgroundImage = InputsResult.backgroundImage,
				containmentPadding = InputsResult.containmentPadding,
				cornerRadius = InputsResult.cornerRadius,
				titleLines = InputsResult.titleLines,
				holdActionConfig = InputsResult.holdActionConfig,
				thumbnailBackgroundStyle = InputsResult.thumbnailBackgroundStyle,
				titleFont = InputsResult.titleFont,
				enableLegacyHoverState = InputsResult.enableLegacyHoverState,
				bottomButtonGap = InputsResult.bottomButtonGap,
				backgroundStyle = InputsResult.backgroundStyle,
				titleTextXAlignment = InputsResult.titleTextXAlignment,
				imagePadding = InputsResult.imagePadding,
				imageCornerRadius = InputsResult.imageCornerRadius,
				layoutOrder = InputsResult.layoutOrder,
				selectionOrder = InputsResult.selectionOrder,
				setGuiObject = InputsResult.setGuiObject
			}
		end),
		tile = TileStateModule,
		isHovered = IsMouseOverFunction,
		isVideoPlaying = GameTileVideoModule.isPlaying,
		onVideoCompleted = GameTileVideoModule.onVideoCompleted,
		selection = getSelection,
		isAgeRatingFooterShown = isAgeRatingFooterShown,
		shouldEnableZoomAnimation = function(p2): boolean
			-- upvalues: p1 (copy)
			return p1.inputs(p2).enableLegacyHoverState == true
		end,
		isReducedMotion = GetReducedMotionModule(),
		playButton = OptionalChild,
		hoverStep = v1.hoverStep,
		attachHoverCta = v1.attachHoverCta,
		footerTexts = ShallowMemoResult,
		isHidden = TileHiddenState,
		hasFriendInGame = hasFriendInGame,
		shouldUseServerActiveFriendsFooter = shouldUseServerActiveFriendsFooter,
		activeFriendsFooter = activeFriendsFooter,
		overflowMenu = GameTileOverflowMenuModule.state,
		hoverTestId = function()
			-- upvalues: BuildTileInputsModule (upval)
			return BuildTileInputsModule.TILE_TEST_ID
		end,
		onMouseEnter = TileHoverModule.onMouseEnter,
		onMouseLeave = TileHoverModule.onMouseLeave,
		onSelectionGained = onSelectionGained,
		onSelectionLost = onSelectionLost,
		onGuiStateChanged = TileActivationModule.onGuiStateChanged,
		onTouchLongPress = GameTileOverflowMenuModule.onTouchLongPress,
		onActivated = TileActivationModule.onActivated,
		onGuiObjectChanged = onGuiObjectChanged
	}
end