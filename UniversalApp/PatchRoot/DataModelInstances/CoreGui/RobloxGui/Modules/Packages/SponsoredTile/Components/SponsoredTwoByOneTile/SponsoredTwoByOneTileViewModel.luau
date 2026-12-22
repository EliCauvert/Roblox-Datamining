local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetIsCompactBreakpointModule = require(Parent.AppComposition.getIsCompactBreakpoint)
local CreateHoldGestureModule = require(Parent.AppFocus.createHoldGesture)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SignalsModule = require(Parent.Signals)
local CreateGameTileOverflowMenuModule = require(Parent.GameTile.Components.GameTile.ViewModel.createGameTileOverflowMenu)
local CreateTileActivationModule = require(Parent.GameTile.Components.GameTile.ViewModel.createTileActivation)
local CreateTileHiddenStateModule = require(Parent.GameTile.Components.GameTile.ViewModel.createTileHiddenState)
local CreateTileHoverModule = require(Parent.GameTile.Components.GameTile.ViewModel.createTileHover)
local TwoByOneTileTelemetryModule = require(Parent.SponsoredTile.Generated.TwoByOneTileTelemetry)
local CreateSponsoredClickoutModule = require(script.Parent.createSponsoredClickout)
local CreateTwoByOneTileDerivationsModule = require(script.Parent.createTwoByOneTileDerivations)
local CreateTwoByOneTileVideoModule = require(script.Parent.createTwoByOneTileVideo)
local TwoByOneTileTypeModule = require(script.Parent.twoByOneTileType)

local function _(p1): boolean
	return p1 ~= nil and p1 ~= ""
end

return function(p1)
	-- upvalues: CreateTwoByOneTileDerivationsModule (copy), SignalsModule (copy), CreateTileHoverModule (copy), CreateTileHiddenStateModule (copy), CreateGameTileOverflowMenuModule (copy), CreateHoldGestureModule (copy), CreateTwoByOneTileVideoModule (copy), Parent (copy), HostFlagsModule (copy), CreateSponsoredClickoutModule (copy), TwoByOneTileTelemetryModule (copy), TwoByOneTileTypeModule (copy), CreateTileActivationModule (copy), GetIsCompactBreakpointModule (copy)
	local Destination = CreateTwoByOneTileDerivationsModule.createDestination(p1)
	local Computed = SignalsModule.createComputed(function(p2): string
		-- upvalues: p1 (copy)
		local InputsResult = p1.inputs(p2)
		
		return `{InputsResult.contentType}|{InputsResult.clickoutUrl}|{InputsResult.universeId}`
	end)
	
	local function isShown(p2)
		-- upvalues: Destination (copy)
		return Destination(p2).isValid
	end
	
	local TileHoverModule = CreateTileHoverModule(p1, function() end)
	local IsMouseOver = TileHoverModule.isMouseOver
	local Signal, Signal2 = SignalsModule.createSignal(false)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local TileHiddenState = CreateTileHiddenStateModule.createTileHiddenState(p1, function(p2): boolean
		-- upvalues: p1 (copy)
		local InputsResult = p1.inputs(p2)
		local CollectionId = InputsResult.collectionId
		
		return CollectionId ~= nil and CollectionId ~= "" and (InputsResult.hasOverflowMenu == true and InputsResult.hasHiddenState == true)
	end)
	local config = {
		isHidden = TileHiddenState,
		isSelected = Signal,
		guiObject = Signal1,
		isMouseOver = IsMouseOver
	}
	local GameTileOverflowMenuModule = CreateGameTileOverflowMenuModule(p1, config, function(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).hasOverflowMenu == true
	end)
	local v1 = nil
	
	local function stopHold()
		-- upvalues: v1 (ref)
		local v2 = v1
		v1 = nil
		
		if v2 ~= nil then
			v2.stop()
		end
	end
	
	local function refreshHold()
		-- upvalues: v1 (ref), Signal1 (copy), p1 (copy), CreateHoldGestureModule (upval), TileHiddenState (copy), GameTileOverflowMenuModule (copy)
		local v2 = v1
		v1 = nil
		
		if v2 ~= nil then
			v2.stop()
		end
		local SignalResult = Signal1(false)
		
		if SignalResult ~= nil and p1.attached(false) then
			v1 = CreateHoldGestureModule({
				hasTouch = true,
				suppressPressFrom = "complete",
				target = SignalResult,
				enabled = function(): boolean
					-- upvalues: p1 (upval), TileHiddenState (upval)
					return p1.inputs(false).hasOverflowMenu == true and not TileHiddenState(false)
				end,
				onHold = function()
					-- upvalues: GameTileOverflowMenuModule (upval)
					GameTileOverflowMenuModule.onTouchLongPress()
				end
			})
			
			return
		end
	end
	
	local function consumeHoldPress()
		-- upvalues: v1 (ref)
		local v2 = v1
		
		return v2 ~= nil and v2.consumePress()
	end
	
	CreateTwoByOneTileVideoModule(p1, config, isShown, TileHiddenState)
	p1.whileAttached(function(p2)
		-- upvalues: Computed (copy), Destination (copy), Parent (upval), p1 (copy), GameTileOverflowMenuModule (copy), refreshHold (copy), stopHold (copy)
		p2.effect(function(p3)
			-- upvalues: Computed (upval), Destination (upval), Parent (upval), p1 (upval)
			Computed(p3)
			local DestinationResult = Destination(false)
			
			if DestinationResult.isValid and not DestinationResult.isAdLink then
				require(Parent.GamePlayButton.playButtonData).fetch(p1.peekInputs().universeId or "")
			end
		end)
		GameTileOverflowMenuModule.refreshKey()
		refreshHold()
		p2.onDispose(GameTileOverflowMenuModule.stop)
		p2.onDispose(stopHold)
	end)
	
	local function onSelectionLost()
		-- upvalues: Signal2 (copy), GameTileOverflowMenuModule (copy)
		Signal2(false)
		GameTileOverflowMenuModule.refreshKey()
		GameTileOverflowMenuModule.onSelectionLost()
	end
	
	CreateTileHiddenStateModule.watchTileHidden(p1, TileHiddenState, function()
		-- upvalues: GameTileOverflowMenuModule (copy), Signal2 (copy), TileHoverModule (copy)
		GameTileOverflowMenuModule.closeSilently()
		Signal2(false)
		GameTileOverflowMenuModule.refreshKey()
		GameTileOverflowMenuModule.onSelectionLost()
		TileHoverModule.clearHover()
	end)
	
	local function onSelectionGained()
		-- upvalues: Signal2 (copy), GameTileOverflowMenuModule (copy)
		Signal2(true)
		GameTileOverflowMenuModule.refreshKey()
	end
	
	local function onGuiObjectChanged(p2)
		-- upvalues: Signal1 (copy), Signal2_1 (copy), refreshHold (copy), GameTileOverflowMenuModule (copy), p1 (copy)
		if p2 ~= Signal1(false) then
			Signal2_1(p2)
			refreshHold()
			GameTileOverflowMenuModule.refreshKey()
		end
		local OnGuiObjectChangedFunction: (any) -> () = p1.peekInputs().onGuiObjectChanged
		
		if OnGuiObjectChangedFunction ~= nil then
			OnGuiObjectChangedFunction(p2)
		end
	end
	
	local v2 = nil
	local OnGuiObjectChanged: ((any) -> ())? = onGuiObjectChanged
	
	local function rootRef(p2)
		-- upvalues: p1 (copy), onGuiObjectChanged (copy), v2 (ref), OnGuiObjectChanged (ref)
		local DefaultFocusRefResult = p1.defaultFocusRef(p2)
		
		if DefaultFocusRefResult == nil then
			return onGuiObjectChanged
		end
		if DefaultFocusRefResult ~= v2 then
			v2 = DefaultFocusRefResult
			
			OnGuiObjectChanged = function(p3)
				-- upvalues: onGuiObjectChanged (upval), DefaultFocusRefResult (copy)
				onGuiObjectChanged(p3)
				DefaultFocusRefResult(p3)
			end
		end
		return OnGuiObjectChanged
	end
	
	p1.defaultFocus({
		self = true,
		ready = function(p2): boolean
			-- upvalues: Destination (copy), TileHiddenState (copy)
			return Destination(p2).isValid and not TileHiddenState(p2)
		end
	})
	local Content = CreateTwoByOneTileDerivationsModule.createContent(p1, Destination)
	local HostFlagsModuleResult = HostFlagsModule()
	local config1 = {
		logoHeightLandscape = HostFlagsModuleResult.FIntLuaAppTwoByOneTileLogoHeightPercentLandscape / 100,
		logoHeightSquare = HostFlagsModuleResult.FIntLuaAppTwoByOneTileLogoHeightPercentSquare / 100,
		gradientStartOpacity = HostFlagsModuleResult.FIntLuaAppTwoByOneTileGradientStartOpacityPercent / 100,
		gradientEndOpacity = HostFlagsModuleResult.FIntLuaAppTwoByOneTileGradientEndOpacityPercent / 100,
		gradientWidth = HostFlagsModuleResult.FIntLuaAppTwoByOneTileGradientWidthPercent / 100
	}
	local AdViewability = CreateTwoByOneTileDerivationsModule.createAdViewability(p1, isShown, TileHiddenState)
	local SponsoredClickoutModule = CreateSponsoredClickoutModule(function()
		-- upvalues: p1 (copy)
		return p1.peekInputs().nativeAdData
	end)
	
	local function joinGame()
		-- upvalues: p1 (copy), Parent (upval), TwoByOneTileTelemetryModule (upval), TwoByOneTileTypeModule (upval)
		local PeekInputsResult = p1.peekInputs()
		local UniverseId = PeekInputsResult.universeId or ""
		local PlayButtonDataModule = require(Parent.GamePlayButton.playButtonData)
		local GetSecondaryPlayButtonStateModule = require(Parent.GamePlayButton.getSecondaryPlayButtonState)
		local StateResult = PlayButtonDataModule.state(false, UniverseId, { isPlayableWhenLoading = false })
		TwoByOneTileTelemetryModule.sendTwoByOneTileGameJoinInitiated()
		require(Parent.GamePlayButton.Generated.StateStores.LauncherStateStore).get().press({
			fromHoverTile = true,
			source = "button",
			universeId = UniverseId,
			placeId = PeekInputsResult.placeIdOverride or PeekInputsResult.rootPlaceId,
			state = GetSecondaryPlayButtonStateModule(StateResult, PlayButtonDataModule.playability(false, UniverseId)) or StateResult,
			eventContext = TwoByOneTileTypeModule,
			launchSource = TwoByOneTileTypeModule,
			joinData = {
				launchData = PeekInputsResult.launchDataOverride,
				tileType = TwoByOneTileTypeModule,
				nativeAdData = PeekInputsResult.nativeAdData
			},
			gamePlayIntent = if PeekInputsResult.gamePlayIntent then PeekInputsResult.gamePlayIntent() else nil,
			pageName = if p1.entry then p1.entry.name else nil
		})
	end
	
	local function onTilePressed(p2)
		-- upvalues: Destination (copy), TileHoverModule (copy), TwoByOneTileTelemetryModule (upval), SponsoredClickoutModule (copy), joinGame (copy)
		if p2 then return end
		local DestinationResult = Destination(false)
		
		if DestinationResult.isAdLink and DestinationResult.clickoutUrl == nil then return end
		TileHoverModule.clearHover()
		TwoByOneTileTelemetryModule.sendTwoByOneTileActivated()
		
		if DestinationResult.isAdLink then
			SponsoredClickoutModule(DestinationResult.clickoutUrl)
			
			return
		else
			joinGame()
		end
	end
	
	local TileActivationModule = CreateTileActivationModule(p1, consumeHoldPress, function()
		-- upvalues: onTilePressed (copy)
		return onTilePressed
	end)
	
	return {
		isShown = isShown,
		content = Content,
		isHidden = TileHiddenState,
		isHovered = IsMouseOver,
		isCompactWidth = GetIsCompactBreakpointModule,
		look = function()
			-- upvalues: config1 (copy)
			return config1
		end,
		overflowMenu = GameTileOverflowMenuModule.state,
		adViewability = AdViewability,
		onMouseEnter = TileHoverModule.onMouseEnter,
		onMouseLeave = TileHoverModule.onMouseLeave,
		onSelectionGained = onSelectionGained,
		onSelectionLost = onSelectionLost,
		rootRef = rootRef,
		onGuiObjectChanged = onGuiObjectChanged,
		onGuiStateChanged = TileActivationModule.onGuiStateChanged,
		onActivated = TileActivationModule.onActivated,
		onCtaActivated = function()
			-- upvalues: Destination (copy), TwoByOneTileTelemetryModule (upval), SponsoredClickoutModule (copy), p1 (copy)
			local DestinationResult = Destination(false)
			TwoByOneTileTelemetryModule.sendTwoByOneTileCtaActivated()
			
			if DestinationResult.isAdLink then
				SponsoredClickoutModule(DestinationResult.clickoutUrl)
				
				return
			end
			local OnOpenGameDetailsFunction: () -> () = p1.peekInputs().onOpenGameDetails
			
			if OnOpenGameDetailsFunction ~= nil then
				OnOpenGameDetailsFunction()
			end
			TwoByOneTileTelemetryModule.sendTwoByOneTileViewGameDetailsActivated()
		end
	}
end