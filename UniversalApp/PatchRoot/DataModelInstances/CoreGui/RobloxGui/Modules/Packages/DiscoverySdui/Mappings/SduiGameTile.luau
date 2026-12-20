local DiscoverySdui = script:FindFirstAncestor("DiscoverySdui")
local Parent = DiscoverySdui.Parent
local GetInputStoreModule = require(Parent.Adaptivity.Input.getInputStore)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SduiActionTypeModule = require(Parent.SduiBuilder.Generated.SduiActionType)
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)
local BuildAnalyticsContextModule = require(Parent.SduiBuilder.Analytics.buildAnalyticsContext)
local ExecuteActionModule = require(Parent.SduiBuilder.executeAction)
local FindAnalyticsFieldInAncestorsModule = require(Parent.SduiBuilder.findAnalyticsFieldInAncestors)
local GetSduiActionHandlerRegistryModule = require(Parent.SduiBuilder.getSduiActionHandlerRegistry)
local GetSduiParseHelpersFunction = require(Parent.SduiBuilder.lazySduiModules).getSduiParseHelpers
local SlotNodeModule = require(DiscoverySdui.Slots.slotNode)
local BuildGameTileVideoModule = require(DiscoverySdui.Video.buildGameTileVideo)
local PlayButtonInputsModule = require(Parent.SduiSharedContent.playButtonInputs)
local SduiTileHoldModule = require(Parent.SduiSharedContent.sduiTileHold)
local GamePlayIntentFromAnalyticsModule = require(Parent.SduiSharedContent.gamePlayIntentFromAnalytics)
local Frozen = table.freeze({ "hiddenStateComponent" })
local Frozen1 = table.freeze({ "overflowMenuComponent", "directActionComponent" })
local Frozen2 = table.freeze({ "focusNavigationActionsComponent" })
local Frozen3 = table.freeze({ "videoPlayer" })

local function _()
	-- upvalues: GetInputStoreModule (copy)
	return GetInputStoreModule().getLastInput(false)
end

local function parseActionCallback(p1, SduiContextResult, AnalyticsContext)
	-- upvalues: GetSduiActionHandlerRegistryModule (copy), ExecuteActionModule (copy), SduiErrorsModule (copy), GetSduiParseHelpersFunction (copy)
	local GetResult = GetSduiActionHandlerRegistryModule().get(p1.actionType)
	
	if GetResult == nil or GetResult.handler == nil and GetResult.telemetryHandler == nil then
		local ActionType = p1.actionType
		SduiContextResult.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToParse, {
			parserName = "parseCallback",
			message = `Could not find action for: {p1} actionType: {ActionType}`,
			value = GetSduiParseHelpersFunction().stringifyValue(p1)
		}, SduiContextResult.appPage)
		
		return function()
			-- upvalues: SduiContextResult (copy), SduiErrorsModule (upval), ActionType (copy)
			SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.ExecutedInvalidAction, { name = ActionType })
		end
	else
		return function()
			-- upvalues: ExecuteActionModule (upval), p1 (copy), AnalyticsContext (copy), SduiContextResult (copy)
			ExecuteActionModule(p1, AnalyticsContext, SduiContextResult, nil)
		end
	end
end

local function inputs(p2, p3, p4, p5)
	-- upvalues: ExecuteActionModule (copy), SduiActionTypeModule (copy), BuildAnalyticsContextModule (copy), FindAnalyticsFieldInAncestorsModule (copy), PlayButtonInputsModule (copy), HostFlagsModule (copy), BuildGameTileVideoModule (copy), GamePlayIntentFromAnalyticsModule (copy)
	local InputsResult = p2.inputs(p3, p4)
	
	if InputsResult == nil then
		return nil
	end
	local PropsResult = p3.props(p4)
	local ConfigsResult = p2.configs(p3, p4)
	local SduiContextResult = p3.sduiContext(p4)
	local AnalyticsContext = PropsResult.analyticsContext
	local UniverseId = PropsResult.universeId
	local PlaceId = PropsResult.placeId
	InputsResult.appPage = SduiContextResult.appPage or "Unknown"
	
	function InputsResult.onGuiObjectChanged(Current)
		-- upvalues: p5 (copy)
		p5.current = Current
	end
	
	InputsResult.triggerFeedback = SduiContextResult.dependencies.triggerFeedback
	InputsResult.isFeedbackEnabled = ConfigsResult.overflowMenuComponent ~= nil and ConfigsResult.hiddenStateComponent ~= nil
	InputsResult.shouldDisableHoldToPlay = PropsResult.disableHoldToPlay or ConfigsResult.focusNavigationActionsComponent ~= nil
	
	function InputsResult.onActiveFriendsActivated()
		-- upvalues: ExecuteActionModule (upval), SduiActionTypeModule (upval), PlaceId (copy), UniverseId (copy), AnalyticsContext (copy), SduiContextResult (copy)
		ExecuteActionModule({
			actionType = SduiActionTypeModule.OpenJoinFriends,
			actionParams = { placeId = PlaceId, universeId = UniverseId }
		}, AnalyticsContext, SduiContextResult, nil)
	end
	
	local function hoverPlayButtonInputs(p6)
		-- upvalues: BuildAnalyticsContextModule (upval), AnalyticsContext (copy), UniverseId (copy), PlaceId (copy), FindAnalyticsFieldInAncestorsModule (upval), SduiContextResult (copy), PlayButtonInputsModule (upval), PropsResult (copy), HostFlagsModule (upval)
		local FromPropsResult = PlayButtonInputsModule.fromProps({
			preferSecondaryPlayButton = true,
			componentConfig = PropsResult.componentConfig,
			sduiContext = SduiContextResult,
			analyticsContext = BuildAnalyticsContextModule(AnalyticsContext, {
				universeId = UniverseId,
				placeId = PlaceId,
				eventContext = FindAnalyticsFieldInAncestorsModule("eventContext", AnalyticsContext, "ExperienceTile"),
				referralSource = SduiContextResult.appPage
			}),
			universeId = UniverseId,
			placeId = PlaceId,
			fetchDelayInSeconds = HostFlagsModule().FIntLuaAppGameTileHoverDelayMs / 1000,
			onActivatedEffect = p6.onActivatedEffect,
			openGameDetailsOnPurchaseRequired = PropsResult.openGameDetailsOnPurchaseRequired == nil or PropsResult.openGameDetailsOnPurchaseRequired
		}, { isPlayableWhenLoading = true, variant = p6.variant })
		FromPropsResult.enableEarlyAccessState = false
		
		return FromPropsResult
	end
	
	if p3.nested("ctaButtonComponent", p4) == nil then
		InputsResult.hoverPlayButtonInputs = hoverPlayButtonInputs
	end
	if ConfigsResult.videoPlayer ~= nil then
		InputsResult.video = BuildGameTileVideoModule.build(p3, p4, `SduiVideoThumbnail_{tostring(p5)}`)
	end
	function InputsResult.holdGamePlayIntent()
		-- upvalues: BuildAnalyticsContextModule (upval), AnalyticsContext (copy), SduiContextResult (copy), GamePlayIntentFromAnalyticsModule (upval), PlaceId (copy)
		return GamePlayIntentFromAnalyticsModule(SduiContextResult, BuildAnalyticsContextModule(AnalyticsContext, {
			eventContext = "HoldToPlayLauncher",
			referralSource = SduiContextResult.appPage
		}), { placeId = PlaceId })
	end
	
	return InputsResult
end

local function slotNodes(p2, ParentRef, p3, p4, Callback)
	-- upvalues: SlotNodeModule (copy), Frozen (copy), GetStoreModule (copy), Frozen1 (copy), Frozen2 (copy), Frozen3 (copy), BuildGameTileVideoModule (copy)
	local function menuTokens(p5)
		-- upvalues: GetStoreModule (upval)
		local Tokens = GetStoreModule().getTokens(p5)
		local OverMedia0 = Tokens.Color.OverMedia.OverMedia_0
		
		return {
			buttonSize = "Small",
			padding = Tokens.Padding.Medium,
			iconBackgroundStyle = {
				Color3 = OverMedia0.Color3,
				Transparency = OverMedia0.Transparency
			}
		}
	end
	
	local function selectedGuiObject(p5)
		-- upvalues: Callback (copy)
		local CallbackResult = Callback(p5)
		
		return if CallbackResult then CallbackResult.selection(false).selectedGuiObject(p5) else nil
	end
	
	return {
		hiddenStateComponent = SlotNodeModule(p3, p4, Frozen, function(p5): boolean
			-- upvalues: p4 (copy)
			return p4.props(p5).hiddenStateComponent ~= nil
		end, function(p5)
			-- upvalues: Callback (copy), p2 (copy), p4 (copy), ParentRef (copy)
			local CallbackResult = Callback(p5)
			local HiddenStateComponent = p2.configs(p4, p5).hiddenStateComponent
			
			return if CallbackResult == nil or HiddenStateComponent == nil or not CallbackResult.isHidden(p5) then nil else {
				debugName = "SduiGameTile.HiddenState",
				config = HiddenStateComponent,
				sduiContext = p4.sduiContext(p5),
				extraLocalProps = { parentRef = ParentRef }
			}
		end),
		overflowMenuComponent = SlotNodeModule(p3, p4, Frozen1, function(p5): boolean
			-- upvalues: p4 (copy)
			local PropsResult = p4.props(p5)
			
			return PropsResult.overflowMenuComponent ~= nil or PropsResult.directActionComponent ~= nil
		end, function(p5)
			-- upvalues: Callback (copy), menuTokens (copy), p2 (copy), p4 (copy)
			local CallbackResult = Callback(p5)
			local OverflowMenuResult = if CallbackResult then CallbackResult.overflowMenu(p5) else nil
			local MenuTokensResult = menuTokens(p5)
			
			if OverflowMenuResult == nil then
				return nil
			end
			local ConfigsResult = p2.configs(p4, p5)
			local HasDirectActionComponent: boolean = OverflowMenuResult.isDirectActionApplicable and ConfigsResult.directActionComponent ~= nil
			local DirectActionComponent = if HasDirectActionComponent then ConfigsResult.directActionComponent else ConfigsResult.overflowMenuComponent
			
			if DirectActionComponent == nil then
				return nil
			else
				local SduiContextResult = p4.sduiContext(p5)
				local _Vector2 = Vector2.new(1, 0)
				local _UDim2 = UDim2.new(1, -MenuTokensResult.padding, 0, MenuTokensResult.padding)
				
				return if HasDirectActionComponent then {
					debugName = "SduiTileOverflowMenu.DirectAction",
					config = DirectActionComponent,
					sduiContext = SduiContextResult,
					extraLocalProps = { zIndex = 5, anchorPoint = _Vector2, position = _UDim2 }
				} else {
					debugName = "SduiGameTile.OverflowMenu",
					config = DirectActionComponent,
					sduiContext = SduiContextResult,
					extraLocalProps = {
						includeMenuItemTelemetry = true,
						zIndex = 5,
						anchorPoint = _Vector2,
						buttonIconBackgroundStyle = MenuTokensResult.iconBackgroundStyle,
						buttonSize = MenuTokensResult.buttonSize,
						hasOverflowButton = OverflowMenuResult.hasOverflowButton,
						menu = OverflowMenuResult.menu,
						position = _UDim2,
						shouldShowAnchor = OverflowMenuResult.shouldShowAnchor
					}
				}
			end
		end),
		focusNavigationActionsComponent = SlotNodeModule(p3, p4, Frozen2, function(p5): boolean
			-- upvalues: p4 (copy)
			return p4.props(p5).focusNavigationActionsComponent ~= nil
		end, function(p5)
			-- upvalues: Callback (copy), p2 (copy), p4 (copy), selectedGuiObject (copy)
			local CallbackResult = Callback(p5)
			local FocusNavigationActionsComponent = p2.configs(p4, p5).focusNavigationActionsComponent
			
			return if CallbackResult == nil or FocusNavigationActionsComponent == nil or not CallbackResult.selection(false).isSelected(p5) or CallbackResult.isHidden(p5) then nil else {
				debugName = "SduiGameTile.FocusNavigationActions",
				config = FocusNavigationActionsComponent,
				sduiContext = p4.sduiContext(p5),
				extraLocalPropSignals = { guiObject = selectedGuiObject }
			}
		end),
		videoPlayerComponent = SlotNodeModule(p3, p4, Frozen3, function(p5): boolean
			-- upvalues: p4 (copy)
			return p4.props(p5).videoPlayer ~= nil
		end, function(p5)
			-- upvalues: p2 (copy), p4 (copy), Callback (copy), BuildGameTileVideoModule (upval)
			local VideoPlayer = p2.configs(p4, p5).videoPlayer
			
			return if VideoPlayer == nil then nil else BuildGameTileVideoModule.playerInputs(p4, p5, VideoPlayer, function(p6)
				-- upvalues: Callback (upval)
				local CallbackResult = Callback(p6)
				
				return if CallbackResult then CallbackResult.isVideoPlaying(p6) else false
			end, function()
				-- upvalues: Callback (upval)
				local CallbackResult = Callback(false)
				
				if CallbackResult then
					CallbackResult.onVideoCompleted()
				end
			end)
		end)
	}
end

return table.freeze({
	create = function(_, p2)
		-- upvalues: inputs (copy), slotNodes (copy)
		local config = { current = nil }
		
		return {
			inputs = function(p3, p4)
				-- upvalues: inputs (upval), p2 (copy), config (copy)
				return (inputs(p2, p3, p4, config))
			end,
			slotNodes = function(p3, p4, p5)
				-- upvalues: slotNodes (upval), p2 (copy), config (copy)
				return (slotNodes(p2, config, p3, p4, p5))
			end
		}
	end,
	onActivated = function(p2, p3)
		-- upvalues: SduiErrorsModule (copy), GetInputStoreModule (copy), GetSduiParseHelpersFunction (copy), parseActionCallback (copy), SduiActionTypeModule (copy)
		local PropsResult = p2.props(p3)
		local SduiContextResult = p2.sduiContext(p3)
		local AnalyticsContext = PropsResult.analyticsContext
		local ComponentConfig = PropsResult.componentConfig
		local UniverseId = PropsResult.universeId
		local PlaceId = PropsResult.placeId
		
		local function _()
			-- upvalues: SduiContextResult (copy), SduiErrorsModule (upval), GetInputStoreModule (upval)
			SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivated, { name = GetInputStoreModule().getLastInput(false) }, true)
		end
		
		local function logFailure(p4)
			-- upvalues: GetSduiParseHelpersFunction (upval), ComponentConfig (copy), SduiContextResult (copy), SduiErrorsModule (upval), GetInputStoreModule (upval)
			local SduiParseHelpers = GetSduiParseHelpersFunction()
			SduiContextResult.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToExecuteAction, {
				componentType = "GameTile",
				message = `Error executing GameTile.onActivated error: '{if p5 then SduiParseHelpers.stringifyValue(p5) else ""}' config: {SduiParseHelpers.stringifyValue(ComponentConfig)}`,
				name = GetInputStoreModule().getLastInput(false)
			}, SduiContextResult.appPage)
		end
		
		local OnActivatedFunction = PropsResult.onActivated
		
		local _ = function()
			-- upvalues: SduiContextResult (copy), SduiErrorsModule (upval), GetInputStoreModule (upval), UniverseId (copy), OnActivatedFunction (copy), parseActionCallback (upval), SduiActionTypeModule (upval), PlaceId (copy), AnalyticsContext (copy), logFailure (copy)
			local VideoPlaybackContext = SduiContextResult.videoPlaybackContext
			SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivated, { name = GetInputStoreModule().getLastInput(false) }, true)
			local Success, Result = pcall(function()
				-- upvalues: VideoPlaybackContext (copy), UniverseId (upval), OnActivatedFunction (upval), parseActionCallback (upval), SduiActionTypeModule (upval), PlaceId (upval), SduiContextResult (upval), AnalyticsContext (upval), SduiErrorsModule (upval), GetInputStoreModule (upval), logFailure (upval)
				if VideoPlaybackContext then
					VideoPlaybackContext.videoPlaybackCoordinator:reset("tileClicked", UniverseId)
				end
				if OnActivatedFunction then
					OnActivatedFunction()
					
					return
				end
				local Callback: () -> () = parseActionCallback({
					actionType = SduiActionTypeModule.OpenGameDetails,
					actionParams = { placeId = PlaceId, universeId = UniverseId }
				}, SduiContextResult, AnalyticsContext)
				
				if Callback then
					SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivatedExecuteCallback, { name = GetInputStoreModule().getLastInput(false) }, true)
					Callback()
					
					return
				else
					logFailure("Callback is nil after parsing")
				end
			end)
			
			if not Success then
				logFailure(Result)
			end
		end
		
		local _ = function()
			-- upvalues: SduiContextResult (copy), SduiErrorsModule (upval), GetInputStoreModule (upval), logFailure (copy)
			SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivated, { name = GetInputStoreModule().getLastInput(false) }, true)
			local Success, Result = pcall(function()
				-- upvalues: SduiContextResult (upval), SduiErrorsModule (upval), GetInputStoreModule (upval)
				SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivatedWhenDisabled, { name = GetInputStoreModule().getLastInput(false) })
			end)
			
			if not Success then
				logFailure(Result)
			end
		end
		
		return function(p4)
			-- upvalues: SduiContextResult (copy), SduiErrorsModule (upval), GetInputStoreModule (upval), logFailure (copy), UniverseId (copy), OnActivatedFunction (copy), parseActionCallback (upval), SduiActionTypeModule (upval), PlaceId (copy), AnalyticsContext (copy)
			if p4 then
				SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivated, { name = GetInputStoreModule().getLastInput(false) }, true)
				local Success, Result = pcall(function()
					-- upvalues: SduiContextResult (upval), SduiErrorsModule (upval), GetInputStoreModule (upval)
					SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivatedWhenDisabled, { name = GetInputStoreModule().getLastInput(false) })
				end)
				
				if not Success then
					logFailure(Result)
					
					return
				end
			else
				local VideoPlaybackContext = SduiContextResult.videoPlaybackContext
				SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivated, { name = GetInputStoreModule().getLastInput(false) }, true)
				local Success1, Result1 = pcall(function()
					-- upvalues: VideoPlaybackContext (copy), UniverseId (upval), OnActivatedFunction (upval), parseActionCallback (upval), SduiActionTypeModule (upval), PlaceId (upval), SduiContextResult (upval), AnalyticsContext (upval), SduiErrorsModule (upval), GetInputStoreModule (upval), logFailure (upval)
					if VideoPlaybackContext then
						VideoPlaybackContext.videoPlaybackCoordinator:reset("tileClicked", UniverseId)
					end
					if OnActivatedFunction then
						OnActivatedFunction()
						
						return
					end
					local Callback: () -> () = parseActionCallback({
						actionType = SduiActionTypeModule.OpenGameDetails,
						actionParams = { placeId = PlaceId, universeId = UniverseId }
					}, SduiContextResult, AnalyticsContext)
					
					if Callback then
						SduiContextResult.dependencies.logger.reportCounter(SduiErrorsModule.SduiCounterName.GameTileActivatedExecuteCallback, { name = GetInputStoreModule().getLastInput(false) }, true)
						Callback()
						
						return
					else
						logFailure("Callback is nil after parsing")
					end
				end)
				
				if not Success1 then
					logFailure(Result1)
				end
			end
		end
	end,
	holdActionConfig = function(HoldActionConfig, p2)
		-- upvalues: SduiTileHoldModule (copy)
		return SduiTileHoldModule.holdActionConfig(HoldActionConfig.props(p2).holdActionConfig)
	end,
	onHoldCompleted = function(HoldActionConfig, p2)
		-- upvalues: SduiTileHoldModule (copy)
		return SduiTileHoldModule.onHoldCompleted(HoldActionConfig.props(p2).holdActionConfig)
	end
})