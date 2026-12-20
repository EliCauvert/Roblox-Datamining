local Components = script:FindFirstAncestor("Components")
local Parent = Components.Parent
local Parent1 = Parent.Parent
local EarlyAccessModule = require(Parent.earlyAccess)
local PlusSubscriptionModule = require(Parent.plusSubscription)
local PressCaptureModule = require(Parent1.AppFocus.pressCapture)
local GetIsCompactBreakpointModule = require(Parent1.AppComposition.getIsCompactBreakpoint)
local GetRuntimeHostFunction = require(Parent1.Host.RuntimeHost).getRuntimeHost
local SignalsModule = require(Parent1.Signals)
local TypedTutilsModule = require(Parent1.TypedTutils.TypedTutils)
local GamePlayButtonExperimentsModule = require(Parent.Generated.GamePlayButtonExperiments)
local GamePlayButtonSheetRoutesModule = require(Parent.Generated.GamePlayButtonSheetRoutes)
local HostFlagsModule = require(Parent1.PlatformFlags.hostFlags)
local GetSecondaryPlayButtonStateModule = require(Parent.getSecondaryPlayButtonState)
local PlayButtonDataModule = require(Parent.playButtonData)
local CreatePlayButtonDisplayModule = require(script.Parent.createPlayButtonDisplay)
local CreatePlayButtonLayoutModule = require(script.Parent.createPlayButtonLayout)
local Frozen = table.freeze({
	tooltipTitle = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Title",
	tooltipBody = "Feature.RobloxSubscription.ToolTip.EarlyAccess.Body"
})

return function(p1)
	-- upvalues: Parent1 (copy), Components (copy), GetRuntimeHostFunction (copy), GamePlayButtonExperimentsModule (copy), HostFlagsModule (copy), PlayButtonDataModule (copy), SignalsModule (copy), EarlyAccessModule (copy), Parent (copy), GetIsCompactBreakpointModule (copy), TypedTutilsModule (copy), GetSecondaryPlayButtonStateModule (copy), CreatePlayButtonDisplayModule (copy), PressCaptureModule (copy), PlusSubscriptionModule (copy), Frozen (copy), GamePlayButtonSheetRoutesModule (copy), CreatePlayButtonLayoutModule (copy)
	local GetLocalizationStoreFunction = require(Parent1.Localization.createLocalizationStore).getLocalizationStore
	local PopForcePickerModule = require(Components.PopForcePicker)
	local RuntimeHost = GetRuntimeHostFunction()
	local UniverseId = p1.peekInputs().universeId
	local LocalizationStore = GetLocalizationStoreFunction()
	GamePlayButtonExperimentsModule.PlayButtonUX.logExposure()
	local HostFlagsModuleResult = HostFlagsModule()
	local FetchDelaySec = p1.peekInputs().fetchDelaySec
	p1.whileAttached(function(p2)
		-- upvalues: FetchDelaySec (copy), RuntimeHost (copy), PlayButtonDataModule (upval), UniverseId (copy)
		if FetchDelaySec > 0 then
			p2.onDispose(RuntimeHost.clock.delay(FetchDelaySec, function()
				-- upvalues: PlayButtonDataModule (upval), UniverseId (upval)
				PlayButtonDataModule.fetch(UniverseId)
			end))
			
			return
		else
			PlayButtonDataModule.fetch(UniverseId)
		end
	end)
	
	local function _(p2)
		-- upvalues: PlayButtonDataModule (upval), UniverseId (copy)
		return PlayButtonDataModule.playabilityStatus(p2, UniverseId)
	end
	
	local _ = function(p2)
		-- upvalues: PlayButtonDataModule (upval), UniverseId (copy)
		return PlayButtonDataModule.mustBuy(p2, UniverseId)
	end
	
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	p1.whileAttached(function(p2)
		-- upvalues: PlayButtonDataModule (upval), UniverseId (copy), Signal (copy), Signal2 (copy), Parent1 (upval)
		p2.effect(function(p3)
			-- upvalues: PlayButtonDataModule (upval), UniverseId (upval), Signal (upval), Signal2 (upval), Parent1 (upval)
			if PlayButtonDataModule.mustBuy(p3, UniverseId) and Signal(false) == nil then
				Signal2((require(Parent1.Games.Generated.DataStores.ProductInfoDataStore).get().getAndFetch(UniverseId)))
			end
		end)
	end)
	local IsEnableEarlyAccessState: boolean = if HostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess then p1.peekInputs().enableEarlyAccessState == true else false
	local GetResult = require(Parent.Generated.StateStores.LauncherStateStore).get()
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: PlayButtonDataModule (upval), UniverseId (copy), p1 (copy), Signal (copy), GetResult (copy), IsEnableEarlyAccessState (copy)
		return PlayButtonDataModule.state(p2, UniverseId, {
			isPlayableWhenLoading = p1.inputs(p2).isPlayableWhenLoading == true,
			productInfo = Signal(p2),
			isPreparingPurchase = GetResult.isPreparingPurchase(p2, UniverseId),
			enableEarlyAccessState = IsEnableEarlyAccessState
		})
	end)
	
	local function isCompact(p2): boolean
		-- upvalues: p1 (copy)
		return p1.inputs(p2).variant == "compact"
	end
	
	local ShallowMemoResult = TypedTutilsModule.shallowMemo(function(p2)
		-- upvalues: Computed (copy), GetSecondaryPlayButtonStateModule (upval), PlayButtonDataModule (upval), UniverseId (copy), p1 (copy), GetIsCompactBreakpointModule (copy)
		local ComputedResult = Computed(p2)
		local SecondaryPlayButtonStateModule = GetSecondaryPlayButtonStateModule(ComputedResult, PlayButtonDataModule.playability(p2, UniverseId))
		
		if SecondaryPlayButtonStateModule ~= nil then
			if p1.inputs(p2).preferSecondaryPlayButton == true or ComputedResult == "UnplayableOther" and GetIsCompactBreakpointModule(p2) then
				return {
					secondary = nil,
					primary = SecondaryPlayButtonStateModule
				}
			elseif SecondaryPlayButtonStateModule == "UnplayableOther" and GetIsCompactBreakpointModule(p2) then
				return { secondary = nil, primary = ComputedResult }
			end
		end
		return {
			primary = ComputedResult,
			secondary = SecondaryPlayButtonStateModule
		}
	end)
	local PlayButtonDisplayModule = CreatePlayButtonDisplayModule(p1, {
		isCompact = isCompact,
		isSmallScreen = GetIsCompactBreakpointModule,
		shown = ShallowMemoResult,
		productInfo = Signal,
		access = if IsEnableEarlyAccessState then EarlyAccessModule.start(p1.whileAttached, UniverseId, function(p2)
			-- upvalues: PlayButtonDataModule (upval), UniverseId (copy)
			return PlayButtonDataModule.plusRequired(p2, UniverseId)
		end) else nil
	})
	
	local _ = function(p2)
		-- upvalues: p1 (copy)
		local Analytics = p1.inputs(p2).analytics
		
		return if Analytics and Analytics.eventContext then Analytics.eventContext else "PlayButton"
	end
	
	local NowResult = nil
	local Name = nil
	local Analytics = p1.inputs(false).analytics
	local EventContext = if Analytics and Analytics.eventContext then Analytics.eventContext else "PlayButton"
	
	local function reportLoadingDuration(EndReason)
		-- upvalues: Parent1 (upval), NowResult (ref), UniverseId (copy), RuntimeHost (copy), Computed (copy), PlayButtonDataModule (upval), Name (ref), EventContext (ref)
		local LogPlayButtonLoadingDurationFunction: (any, any) -> () = require(Parent1.DiscoveryAnalytics.PlayIntentAnalytics).logPlayButtonLoadingDuration
		local NowResult1 = NowResult
		
		if NowResult1 ~= nil then
			NowResult = nil
			LogPlayButtonLoadingDurationFunction({
				universeId = UniverseId,
				durationMs = math.floor((RuntimeHost.clock.now() - NowResult1) * 1000),
				endReason = EndReason,
				endPlayButtonState = Computed(false),
				endPlayabilityStatus = PlayButtonDataModule.playabilityStatus(false, UniverseId),
				pageName = Name
			}, EventContext)
			
			return
		end
	end
	
	p1.whileAttached(function(p2)
		-- upvalues: Computed (copy), NowResult (ref), RuntimeHost (copy), EventContext (ref), p1 (copy), Name (ref), reportLoadingDuration (copy)
		p2.effectOnChange(function(p3)
			-- upvalues: Computed (upval)
			return Computed(p3)
		end, function(p3)
			-- upvalues: NowResult (upval), RuntimeHost (upval), EventContext (upval), p1 (upval), Name (upval), reportLoadingDuration (upval)
			if p3 == "Loading" then
				if NowResult == nil then
					NowResult = RuntimeHost.clock.now()
					local Analytics = p1.inputs(false).analytics
					EventContext = if Analytics and Analytics.eventContext then Analytics.eventContext else "PlayButton"
					Name = if p1.entry then p1.entry.name else nil
				end
			else
				reportLoadingDuration("stateChanged")
			end
			return nil
		end)
		p2.onDispose(function()
			-- upvalues: reportLoadingDuration (upval)
			reportLoadingDuration("unmounted")
		end)
	end)
	
	local function request(State, PeekInputsResult)
		-- upvalues: p1 (copy)
		local Analytics = PeekInputsResult.analytics
		
		return {
			source = "button",
			universeId = PeekInputsResult.universeId,
			placeId = PeekInputsResult.placeId,
			state = State,
			eventContext = if Analytics and Analytics.eventContext then Analytics.eventContext else "PlayButton",
			referralSource = if Analytics then Analytics.referralSource else nil,
			launchSource = if Analytics and Analytics.launchSource then Analytics.launchSource else "UnknownLaunchSource",
			joinData = PeekInputsResult.experienceJoinData,
			gamePlayIntent = if Analytics then Analytics.gamePlayIntent else nil,
			pageName = if p1.entry then p1.entry.name else nil
		}
	end
	
	local _ = function(State, p2)
		-- upvalues: GetResult (copy), request (copy)
		if p2.onActivated then
			p2.onActivated()
		end
		if p2.onPurchaseRequired and (State == "PaidAccess" or State == "FiatPaidAccess") then
			p2.onPurchaseRequired()
			
			return
		else
			GetResult.press((request(State, p2)))
		end
	end
	
	local _ = function(p2): boolean
		-- upvalues: HostFlagsModuleResult (copy), p1 (copy)
		return if HostFlagsModuleResult.FFlagLuaAppPlayButtonLaunchOnReleaseAfterUnmountForce then true else p1.inputs(p2).launchOnReleaseAfterUnmount == true
	end
	
	local v1 = nil
	local WatchResult = nil
	local Primary = ShallowMemoResult(false).primary
	local PeekInputsResult = p1.peekInputs()
	p1.whileAttached(function(p2)
		-- upvalues: ShallowMemoResult (copy), p1 (copy), Primary (ref), PeekInputsResult (ref)
		p2.effectOnChange(function(p3)
			-- upvalues: ShallowMemoResult (upval), p1 (upval)
			return ShallowMemoResult(p3).primary, p1.inputs(p3)
		end, function(p3, p4)
			-- upvalues: Primary (upval), PeekInputsResult (upval)
			Primary = p3
			PeekInputsResult = p4
			
			return nil
		end)
	end)
	
	local _ = function()
		-- upvalues: v1 (ref), GetResult (copy), Primary (ref), PeekInputsResult (ref), request (copy)
		local v2 = v1
		v1 = nil
		
		if v2 ~= nil then
			GetResult.releaseAfterUnmount(v2, function()
				-- upvalues: Primary (upval), PeekInputsResult (upval), GetResult (upval), request (upval)
				local State = Primary
				local PeekInputsResult = PeekInputsResult
				
				if PeekInputsResult.onActivated then
					PeekInputsResult.onActivated()
				end
				if PeekInputsResult.onPurchaseRequired and (State == "PaidAccess" or State == "FiatPaidAccess") then
					PeekInputsResult.onPurchaseRequired()
					
					return
				else
					GetResult.press((request(State, PeekInputsResult)))
				end
			end)
		end
	end
	
	local v2 = nil
	
	local function startWatching()
		-- upvalues: v2 (ref), WatchResult (ref), HostFlagsModuleResult (copy), p1 (copy), PressCaptureModule (upval), v1 (ref)
		local v3 = v2
		
		if v3 ~= nil and WatchResult == nil and (if HostFlagsModuleResult.FFlagLuaAppPlayButtonLaunchOnReleaseAfterUnmountForce then true else p1.inputs(false).launchOnReleaseAfterUnmount == true) then
			WatchResult = PressCaptureModule.watch(v3, {
				onPressed = function(p2)
					-- upvalues: v1 (upval)
					v1 = p2
				end,
				onReleased = function()
					-- upvalues: v1 (upval)
					v1 = nil
				end
			})
			
			return
		end
	end
	
	p1.whileAttached(function(p2)
		-- upvalues: startWatching (copy), WatchResult (ref), v1 (ref), GetResult (copy), Primary (ref), PeekInputsResult (ref), request (copy)
		startWatching()
		p2.onDispose(function()
			-- upvalues: WatchResult (upval), v1 (upval), GetResult (upval), Primary (upval), PeekInputsResult (upval), request (upval)
			if WatchResult then
				WatchResult()
				WatchResult = nil
			end
			local v3 = v1
			v1 = nil
			
			if v3 ~= nil then
				GetResult.releaseAfterUnmount(v3, function()
					-- upvalues: Primary (upval), PeekInputsResult (upval), GetResult (upval), request (upval)
					local State = Primary
					local PeekInputsResult = PeekInputsResult
					
					if PeekInputsResult.onActivated then
						PeekInputsResult.onActivated()
					end
					if PeekInputsResult.onPurchaseRequired and (State == "PaidAccess" or State == "FiatPaidAccess") then
						PeekInputsResult.onPurchaseRequired()
						
						return
					else
						GetResult.press((request(State, PeekInputsResult)))
					end
				end)
			end
		end)
	end)
	
	local function ShallowMemoResult1()
		return nil
	end
	
	local function closeTooltipOnPress() end
	
	local function onTooltipClose() end
	
	if if HostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess then p1.peekInputs().enableEarlyAccessPlusTooltip == true else false then
		local _ = function(p2): boolean
			-- upvalues: HostFlagsModuleResult (copy), GetIsCompactBreakpointModule (copy), UniverseId (copy)
			local FStringR20UniverseId = HostFlagsModuleResult.FStringR20UniverseId
			
			return GetIsCompactBreakpointModule(p2) and (FStringR20UniverseId ~= "" and UniverseId == FStringR20UniverseId)
		end
		
		local Signal1, Signal2_1 = SignalsModule.createSignal(true)
		ShallowMemoResult1 = TypedTutilsModule.shallowMemo(function(p2)
			-- upvalues: HostFlagsModuleResult (copy), GetIsCompactBreakpointModule (copy), UniverseId (copy), PlusSubscriptionModule (upval), LocalizationStore (copy), Frozen (upval), Signal1 (copy)
			local FStringR20UniverseId = HostFlagsModuleResult.FStringR20UniverseId
			local IsUniverseIdMatch: boolean = GetIsCompactBreakpointModule(p2) and (FStringR20UniverseId ~= "" and UniverseId == FStringR20UniverseId)
			
			return if IsUniverseIdMatch and PlusSubscriptionModule.hasRobloxSubscription(p2) then {
				title = LocalizationStore.getText(Frozen.tooltipTitle)(p2),
				text = LocalizationStore.getText(Frozen.tooltipBody)(p2),
				isOpen = Signal1(p2)
			} else nil
		end)
		
		closeTooltipOnPress = function()
			-- upvalues: HostFlagsModuleResult (copy), GetIsCompactBreakpointModule (copy), UniverseId (copy), Signal2_1 (copy)
			local FStringR20UniverseId = HostFlagsModuleResult.FStringR20UniverseId
			
			if GetIsCompactBreakpointModule(false) and (FStringR20UniverseId ~= "" and UniverseId == FStringR20UniverseId) then
				Signal2_1(false)
			end
		end
		
		onTooltipClose = function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(false)
		end
	end
	return {
		forcePicker = p1.createOptionalChild(PopForcePickerModule.definition, function()
			-- upvalues: HostFlagsModule (upval)
			return if HostFlagsModule().FFlagDebugEnablePopForcePicker then {} else nil
		end),
		state = Computed,
		primary = PlayButtonDisplayModule.primary,
		secondary = PlayButtonDisplayModule.secondary,
		isCompact = isCompact,
		layout = CreatePlayButtonLayoutModule(p1, isCompact, PlayButtonDisplayModule.secondary),
		tooltip = ShallowMemoResult1,
		onActivated = function()
			-- upvalues: closeTooltipOnPress (ref), v1 (ref), ShallowMemoResult (copy), p1 (copy), GetResult (copy), request (copy)
			closeTooltipOnPress()
			v1 = nil
			local Primary = ShallowMemoResult(false).primary
			local PeekInputsResult = p1.peekInputs()
			
			if PeekInputsResult.onActivated then
				PeekInputsResult.onActivated()
			end
			if PeekInputsResult.onPurchaseRequired and (Primary == "PaidAccess" or Primary == "FiatPaidAccess") then
				PeekInputsResult.onPurchaseRequired()
				
				return
			else
				GetResult.press((request(Primary, PeekInputsResult)))
			end
		end,
		onTooltipClose = onTooltipClose,
		onSecondaryActivated = function()
			-- upvalues: ShallowMemoResult (copy), p1 (copy), GetResult (copy), request (copy)
			local Secondary = ShallowMemoResult(false).secondary
			
			if Secondary ~= nil then
				local PeekInputsResult = p1.peekInputs()
				
				if PeekInputsResult.onActivated then
					PeekInputsResult.onActivated()
				end
				if PeekInputsResult.onPurchaseRequired and (Secondary == "PaidAccess" or Secondary == "FiatPaidAccess") then
					PeekInputsResult.onPurchaseRequired()
					
					return
				end
				GetResult.press((request(Secondary, PeekInputsResult)))
			end
		end,
		onSquadsMenuActivated = function()
			-- upvalues: p1 (copy), ShallowMemoResult (copy), RuntimeHost (copy), GamePlayButtonSheetRoutesModule (upval)
			if p1.peekInputs().onActivated ~= nil then
				local OnActivatedFunction: () -> () = p1.peekInputs().onActivated
				
				if OnActivatedFunction then
					OnActivatedFunction()
				end
			end
			if ShallowMemoResult(false).primary == "PlayableWithParty" then
				local Analytics = p1.peekInputs().analytics
				RuntimeHost.showSheet(GamePlayButtonSheetRoutesModule.Routes.SquadMenu, {
					universeId = p1.peekInputs().universeId,
					referralSource = if Analytics then Analytics.referralSource else nil
				})
			end
		end,
		onPressTarget = function(p2)
			-- upvalues: WatchResult (ref), v2 (ref), v1 (ref), GetResult (copy), Primary (ref), PeekInputsResult (ref), request (copy), startWatching (copy)
			if WatchResult then
				WatchResult()
				WatchResult = nil
			end
			v2 = p2
			
			if p2 ~= nil then
				startWatching()
				
				return
			end
			local v3 = v1
			v1 = nil
			
			if v3 ~= nil then
				GetResult.releaseAfterUnmount(v3, function()
					-- upvalues: Primary (upval), PeekInputsResult (upval), GetResult (upval), request (upval)
					local State = Primary
					local PeekInputsResult = PeekInputsResult
					
					if PeekInputsResult.onActivated then
						PeekInputsResult.onActivated()
					end
					if PeekInputsResult.onPurchaseRequired and (State == "PaidAccess" or State == "FiatPaidAccess") then
						PeekInputsResult.onPurchaseRequired()
						
						return
					else
						GetResult.press((request(State, PeekInputsResult)))
					end
				end)
			end
		end
	}
end