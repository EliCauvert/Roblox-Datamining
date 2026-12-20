local Parent = script:FindFirstAncestor("Components").Parent
local Parent1 = Parent.Parent
local GetRuntimeHostFunction = require(Parent1.Host.RuntimeHost).getRuntimeHost
local FollowPulseModule = require(Parent1.Pulse.followPulse)
local HostFlagsModule = require(Parent1.PlatformFlags.hostFlags)
local SignalsModule = require(Parent1.Signals)
local GamePlayButtonAnalyticsModule = require(Parent.GamePlayButtonAnalytics)
local PlayButtonContextualMessageImpressionSurfaceModule = require(script.Parent.Generated.PlayButtonContextualMessageImpressionSurface)
local AttachComponentImpressionsModule = require(Parent1.PageRuntime.attachComponentImpressions)
local ContextualMessageModule = require(Parent.contextualMessage)
local PlayButtonDataModule = require(Parent.playButtonData)

return function(p1)
	-- upvalues: Parent1 (copy), GetRuntimeHostFunction (copy), HostFlagsModule (copy), PlayButtonDataModule (copy), SignalsModule (copy), Parent (copy), ContextualMessageModule (copy), GamePlayButtonAnalyticsModule (copy), AttachComponentImpressionsModule (copy), PlayButtonContextualMessageImpressionSurfaceModule (copy), FollowPulseModule (copy)
	local GetLocalizationStoreFunction = require(Parent1.Localization.createLocalizationStore).getLocalizationStore
	local RuntimeHost = GetRuntimeHostFunction()
	local UniverseId = p1.peekInputs().universeId
	local LocalizationStore = GetLocalizationStoreFunction()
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
	local GetResult = require(Parent.Generated.StateStores.LauncherStateStore).get()
	
	local _ = function(p2)
		-- upvalues: PlayButtonDataModule (upval), UniverseId (copy)
		return PlayButtonDataModule.playability(p2, UniverseId)
	end
	
	local Computed = SignalsModule.createComputed(function(p2)
		-- upvalues: PlayButtonDataModule (upval), UniverseId (copy), Signal (copy), GetResult (copy), Parent1 (upval), ContextualMessageModule (upval), RuntimeHost (copy), HostFlagsModuleResult (copy), LocalizationStore (copy)
		local StateResult = PlayButtonDataModule.state(p2, UniverseId, {
			isPlayableWhenLoading = false,
			productInfo = Signal(p2),
			isPreparingPurchase = GetResult.isPreparingPurchase(p2, UniverseId)
		})
		local DataResult = require(Parent1.Games.Generated.DataStores.GameInfoDataStore).get().get(UniverseId).data(p2)
		local SignalResult = Signal(p2) or require(Parent1.Games.Generated.DataStores.ProductInfoDataStore).get().get(UniverseId)
		local ContextualMessageModuleResult = ContextualMessageModule({
			state = StateResult,
			playability = PlayButtonDataModule.playability(p2, UniverseId),
			rootPlaceId = if DataResult then DataResult.rootPlaceId else nil,
			productInfo = if SignalResult then SignalResult.data(p2) else nil,
			noticeType = RuntimeHost.experiments.policy("experienceDetailsNoticeType", p2),
			platformDisplayName = RuntimeHost.experiments.policy("platformDisplayName", p2),
			enableEarlyAccess = HostFlagsModuleResult.FFlagEnableGameJoinEarlyAccess
		})
		
		return if ContextualMessageModuleResult == nil then nil elseif ContextualMessageModuleResult.text == nil then LocalizationStore.getText(ContextualMessageModuleResult.key, ContextualMessageModuleResult.arguments)(p2) else ContextualMessageModuleResult.text
	end)
	
	local _ = function(p2)
		-- upvalues: PlayButtonDataModule (upval), UniverseId (copy)
		local PlayabilityResult = PlayButtonDataModule.playability(p2, UniverseId)
		
		return if PlayabilityResult then PlayabilityResult.playabilityStatus else nil
	end
	
	local function v22(p2)
		-- upvalues: GamePlayButtonAnalyticsModule (upval), p1 (copy), UniverseId (copy), PlayButtonDataModule (upval), Computed (copy)
		if #p2 ~= 0 then
			local PlayabilityResult = PlayButtonDataModule.playability(false, UniverseId)
			GamePlayButtonAnalyticsModule.sendPlayButtonContextualMessageImpression(p1.peekInputs().pageContext, {
				universeId = UniverseId,
				playabilityStatus = if PlayabilityResult then PlayabilityResult.playabilityStatus else nil,
				contextualMessage = Computed(false)
			})
			
			return
		end
	end
	
	return {
		message = Computed,
		layoutOrder = function(p2)
			-- upvalues: p1 (copy)
			return p1.inputs(p2).layoutOrder
		end,
		impressionStamp = AttachComponentImpressionsModule(p1, PlayButtonContextualMessageImpressionSurfaceModule, {
			container = nil,
			scroller = "none",
			visibilityObserver = "none",
			impressionsTag = SignalsModule.createComputed(function(p2): string
				-- upvalues: UniverseId (copy), PlayButtonDataModule (upval)
				local PlayabilityResult = PlayButtonDataModule.playability(p2, UniverseId)
				
				return `PLAY_BUTTON_CONTEXTUAL_MESSAGE_{UniverseId}_{tostring(if PlayabilityResult then PlayabilityResult.playabilityStatus else nil)}`
			end),
			isTracking = SignalsModule.createComputed(function(p2): boolean
				-- upvalues: Computed (copy)
				local ComputedResult = Computed(p2)
				
				return ComputedResult ~= nil and ComputedResult ~= ""
			end),
			area = SignalsModule.createSignal("screen"),
			requests = FollowPulseModule(function(p2)
				-- upvalues: p1 (copy)
				return p1.inputs(p2).scrollViewPositionChangedSignal
			end),
			send = function()
				-- upvalues: v22 (copy)
				return v22
			end
		}).stamp
	}
end