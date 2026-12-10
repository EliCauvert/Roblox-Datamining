local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local Parent = InterstitialAdPlayer.Parent
local VideoPlayerModule = require(Parent.VideoPlayer)
local ReactModule = require(Parent.React)
local AdSessionModule = require(InterstitialAdPlayer.AdSession)
local _ = require(InterstitialAdPlayer.Environment)
local _ = require(InterstitialAdPlayer.Player.InterstitialAdPlayerView)
local _ = require(InterstitialAdPlayer.PlusUpsell)
local _ = require(InterstitialAdPlayer.types)
local UseIconFontLoadedModule = require(InterstitialAdPlayer.Components.useIconFontLoaded)
local FFlagLuaAppInterstitialAdCreativeFieldsModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdCreativeFields)
local FFlagLuaAppInterstitialAdEndCardModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCard)
local FFlagLuaAppInterstitialAdEndCardImageModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdEndCardImage)
local FFlagLuaAppInterstitialAdPlayerR1Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR1)
local FFlagLuaAppInterstitialAdPlayerR5Module = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlayerR5)
local FFlagLuaAppInterstitialAdPlusUpsellModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsell)
local FFlagLuaAppInterstitialAdPlusUpsellForAllModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppInterstitialAdPlusUpsellForAll)
local FFlagLuaAppStudioPrerollAdSimulationModule = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

local function _(p1)
	return p1
end

local function sameView(List, ViewResult): boolean
	for i, value in List do
		if ViewResult[i] ~= value then
			return false
		end
	end
	for i1, value1 in ViewResult do
		if List[i1] ~= value1 then
			return false
		end
	end
	return true
end

local function useGameName(Callback, PlaceId)
	-- upvalues: ReactModule (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(nil)
	ReactModule.useEffect(function()
		-- upvalues: Callback (copy), PlaceId (copy), UseStateResult2 (copy)
		if Callback == nil then
			return nil
		else
			local Flag = true
			task.spawn(function()
				-- upvalues: Callback (copy), PlaceId (upval), Flag (ref), UseStateResult2 (upval)
				local CallbackResult = Callback(PlaceId)
				
				if Flag then
					UseStateResult2(CallbackResult)
				end
			end)
			
			return function()
				-- upvalues: Flag (ref)
				Flag = false
			end
		end
	end, { Callback, PlaceId })
	
	return UseStateResult
end

return function(p1)
	-- upvalues: ReactModule (copy), AdSessionModule (copy), FFlagLuaAppInterstitialAdPlayerR5Module (copy), FFlagLuaAppInterstitialAdEndCardModule (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (copy), sameView (copy), FFlagLuaAppInterstitialAdPlusUpsellForAllModule (copy), UseIconFontLoadedModule (copy), FFlagLuaAppInterstitialAdPlayerR1Module (copy), FFlagLuaAppInterstitialAdEndCardImageModule (copy), useGameName (copy), FFlagLuaAppInterstitialAdCreativeFieldsModule (copy), FFlagLuaAppStudioPrerollAdSimulationModule (copy), VideoPlayerModule (copy)
	local Host = p1.host
	local Environment = p1.environment
	local Config = Host.config
	local UseRefResult = ReactModule.useRef(nil)
	
	if UseRefResult.current == nil then
		UseRefResult.current = AdSessionModule.new(Config)
	end
	local Current = UseRefResult.current
	local UseRefResult1 = ReactModule.useRef(nil)
	local UseRefResult11 = ReactModule.useRef(Vector2.zero)
	local UseRefResult2 = ReactModule.useRef(Vector2.zero)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function()
		-- upvalues: Current (copy)
		return Current:view()
	end)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	local UseBindingResult1, UseBindingResult2_1 = ReactModule.useBinding(0)
	local v1 = nil
	local Callback = nil
	
	if FFlagLuaAppInterstitialAdPlayerR5Module then
		v1, Callback = ReactModule.useBinding(0)
	end
	local v2 = nil
	local Callback1 = nil
	
	if FFlagLuaAppInterstitialAdEndCardModule then
		v2, Callback1 = ReactModule.useBinding(0)
	end
	local UseStateResult1, UseStateResult2_1 = ReactModule.useState(1.7777777777777777)
	local UseStateResult3, UseStateResult2_2 = ReactModule.useState(nil)
	local UseRefResult3 = if FFlagLuaAppInterstitialAdPlusUpsellModule then ReactModule.useRef(nil) else nil
	local UseRefResult4 = if FFlagLuaAppInterstitialAdPlusUpsellModule then ReactModule.useRef(false) else nil
	local UseResult = ReactModule.useCallback(function(List)
		-- upvalues: Environment (copy), Config (copy), Host (copy), FFlagLuaAppInterstitialAdPlusUpsellModule (upval), UseRefResult3 (copy), UseBindingResult2 (copy), Current (copy), UseBindingResult2_1 (copy), FFlagLuaAppInterstitialAdPlayerR5Module (upval), Callback (ref), FFlagLuaAppInterstitialAdEndCardModule (upval), Callback1 (ref), UseStateResult2 (copy), sameView (upval)
		for _, value in List do
			if value.kind == "Measure" then
				local Success, Result = pcall(function()
					-- upvalues: Environment (upval), value (copy), Config (upval), Host (upval)
					Environment.sink(value.event, Config, Host.experience)
				end)
				
				if not Success then
					warn(`InterstitialAdPlayer: couldn't send {value.event.name}: {Result}`)
				end
			elseif value.kind == "Result" then
				Host.reportResult(value.result, value.watchedSeconds)
			elseif value.kind == "ReadyToEnter" then
				Host.reportReadyToEnter()
			elseif value.kind == "CloseBrowser" then
				Environment.closeBrowser()
			elseif FFlagLuaAppInterstitialAdPlusUpsellModule and value.kind == "ClosePlusUpsell" then
				local CurrentFunction: () -> () = UseRefResult3.current
				UseRefResult3.current = nil
				
				if CurrentFunction then
					CurrentFunction()
				end
			end
		end
		UseBindingResult2(Current:progress())
		UseBindingResult2_1(Current:enterFadeProgress())
		
		if FFlagLuaAppInterstitialAdPlayerR5Module then
			Callback(Current:pauseButtonFade())
		end
		if FFlagLuaAppInterstitialAdEndCardModule then
			Callback1(Current:endCardTime())
		end
		local ViewResult = Current:view()
		UseStateResult2(function(p2)
			-- upvalues: sameView (upval), ViewResult (copy)
			return if sameView(p2, ViewResult) then p2 else ViewResult
		end)
	end, {
		Current, Config, Host.experience, Environment.sink, Environment.closeBrowser,
		Host.reportResult, Host.reportReadyToEnter
	})
	ReactModule.useEffect(function()
		-- upvalues: Environment (copy), UseRefResult1 (copy), UseResult (copy), Current (copy), UseRefResult2 (copy), UseRefResult11 (copy), Host (copy)
		local Connections = {
			Environment.heartbeat:Connect(function(Dt)
				-- upvalues: UseRefResult1 (upval), UseResult (upval), Current (upval), Environment (upval), UseRefResult2 (upval), UseRefResult11 (upval)
				local CurrentFunction = UseRefResult1.current
				local CurrentResult = if CurrentFunction then CurrentFunction() else nil
				UseResult(Current:advance({
					dt = Dt,
					position = if CurrentResult then CurrentResult.playbackPositionMs / 1000 else 0,
					length = if CurrentResult and CurrentResult.videoLengthMs then CurrentResult.videoLengthMs / 1000 else 0,
					audioLevel = if CurrentResult then CurrentResult.audioLevel else 0,
					nowMs = Environment.nowMs(),
					screenSize = UseRefResult2.current,
					adSize = UseRefResult11.current
				}))
			end),
			Environment.inputBegan:Connect(function(Input, p2)
				-- upvalues: Current (upval), UseResult (upval), Environment (upval)
				if Input.KeyCode == Enum.KeyCode.Escape then
					if not p2 or Current.overlay ~= "ReportAd" then
						UseResult(Current:back("Device"))
						
						return
					end
				elseif Input.KeyCode == Enum.KeyCode.ButtonB then
					if not Environment.isTypingText() then
						UseResult(Current:back("Device"))
						
						return
					end
				elseif Input.KeyCode == Enum.KeyCode.Space and not p2 then
					UseResult(Current:togglePause())
				end
			end),
			Environment.leaveRequested:Connect(function()
				-- upvalues: UseResult (upval), Current (upval)
				UseResult(Current:back("Device"))
			end)
		}
		local SubscribeVisibilityResult = Host.subscribeVisibility(function(p2)
			-- upvalues: UseResult (upval), Current (upval), Environment (upval)
			UseResult(Current:setVisible(p2, Environment.nowMs()))
		end)
		
		return function()
			-- upvalues: SubscribeVisibilityResult (copy), Connections (copy)
			SubscribeVisibilityResult()
			
			for _, connection in Connections do
				connection:Disconnect()
			end
		end
	end, {
		UseResult, Current, Environment.heartbeat, Environment.nowMs,
		Environment.inputBegan, Environment.isTypingText, Environment.leaveRequested,
		Host.subscribeVisibility
	})
	
	if FFlagLuaAppInterstitialAdPlusUpsellModule then
		ReactModule.useEffect(function()
			-- upvalues: Environment (copy), FFlagLuaAppInterstitialAdPlusUpsellForAllModule (upval), Config (copy), Host (copy), UseResult (copy), Current (copy)
			local OffersPlusUpsellFunction = Environment.offersPlusUpsell
			local IsShouldShowSubscriptionUpsell: boolean = if FFlagLuaAppInterstitialAdPlusUpsellForAllModule then Config.shouldShowSubscriptionUpsell ~= false else Config.shouldShowSubscriptionUpsell == true
			
			if OffersPlusUpsellFunction == nil or not IsShouldShowSubscriptionUpsell then
				return nil
			else
				local Flag = true
				task.spawn(function()
					-- upvalues: OffersPlusUpsellFunction (copy), Host (upval), Flag (ref), UseResult (upval), Current (upval)
					local OffersPlusUpsellResult = OffersPlusUpsellFunction(Host.userId)
					
					if Flag then
						UseResult(Current:setOffersPlusUpsell(OffersPlusUpsellResult))
					end
				end)
				
				return function()
					-- upvalues: Flag (ref)
					Flag = false
				end
			end
		end, {
			UseResult,
			Current,
			Environment.offersPlusUpsell,
			Host.userId,
			Config.shouldShowSubscriptionUpsell
		})
		ReactModule.useEffect(function()
			-- upvalues: UseRefResult3 (copy)
			return function()
				-- upvalues: UseRefResult3 (upval)
				local CurrentFunction: () -> () = UseRefResult3.current
				UseRefResult3.current = nil
				
				if CurrentFunction then
					CurrentFunction()
				end
			end
		end, {})
	end
	local UseIconFontLoadedModuleResult = UseIconFontLoadedModule(Environment.preloadFonts)
	
	if FFlagLuaAppInterstitialAdPlayerR1Module and FFlagLuaAppInterstitialAdEndCardModule and not FFlagLuaAppInterstitialAdPlayerR5Module then
		local AdvertiserLogo = Config.advertiserLogo
		local IsVideoShown: boolean = type(AdvertiserLogo) == "string" and (AdvertiserLogo ~= "" and (UseStateResult.showsEndCardAfterVideo == true and UseStateResult.videoShown == true))
		ReactModule.useEffect(function()
			-- upvalues: IsVideoShown (copy), Environment (copy), AdvertiserLogo (copy)
			if IsVideoShown and Environment.preloadImage then
				Environment.preloadImage(AdvertiserLogo)
			end
		end, { IsVideoShown, AdvertiserLogo, Environment.preloadImage })
	end
	local EndCardImage = if FFlagLuaAppInterstitialAdEndCardImageModule and type(Config.endCardImage) == "string" and Config.endCardImage ~= "" then Config.endCardImage else nil
	
	if FFlagLuaAppInterstitialAdEndCardImageModule then
		local IsVideoShown1: boolean = EndCardImage ~= nil and (UseStateResult.showsEndCardAfterVideo == true and UseStateResult.videoShown == true)
		ReactModule.useEffect(function()
			-- upvalues: IsVideoShown1 (copy), Environment (copy), EndCardImage (copy)
			if IsVideoShown1 and Environment.preloadImage then
				Environment.preloadImage(EndCardImage)
			end
		end, { IsVideoShown1, EndCardImage, Environment.preloadImage })
	end
	local UseGameNameResult = if FFlagLuaAppInterstitialAdEndCardModule and not FFlagLuaAppInterstitialAdPlayerR1Module then useGameName(Environment.gameName, Host.experience.placeId) else nil
	
	return {
		view = UseStateResult,
		progress = UseBindingResult,
		enterFade = UseBindingResult1,
		pauseButtonFade = if FFlagLuaAppInterstitialAdPlayerR5Module then v1 else nil,
		videoAspect = UseStateResult1,
		videoSize = UseStateResult3,
		controlsVisible = UseIconFontLoadedModuleResult,
		advertiserLogo = Config.advertiserLogo,
		endCardImage = EndCardImage,
		ctaButtonType = Config.ctaButtonType,
		advertiserName = Config.advertiserName or "",
		endCardTitle = if FFlagLuaAppInterstitialAdCreativeFieldsModule then Config.endCardTitle else nil,
		displayUrl = if FFlagLuaAppInterstitialAdCreativeFieldsModule then Config.displayUrl else nil,
		payerName = Config.payerName or "",
		learnMoreUrl = Environment.learnMoreUrl,
		reportAbuse = function(p2, p3)
			-- upvalues: Environment (copy), Config (copy), Host (copy)
			return Environment.reportAd(Config, Host.userId, p2, p3)
		end,
		reportAnalytics = if FFlagLuaAppStudioPrerollAdSimulationModule then Environment.reportAdAnalytics else nil,
		illegalContentReportingUrl = ReactModule.useMemo(function()
			-- upvalues: Environment (copy), Config (copy), Host (copy)
			return Environment.illegalContentReportingUrl(Config.creativeAssetId, Host.userId)
		end, {
			Environment.illegalContentReportingUrl,
			Config.creativeAssetId,
			Host.userId,
			UseStateResult.overlay == "ReportAd"
		}),
		video = {
			Component = Environment.VideoDisplay,
			content = Config.video,
			shouldPlay = UseStateResult.isActive and not UseStateResult.isHeld,
			muted = UseStateResult.muted,
			playbackStateRef = UseRefResult1,
			onLoadingStateChanged = function(Failed)
				-- upvalues: VideoPlayerModule (upval), UseResult (copy), Current (copy)
				if Failed == VideoPlayerModule.VideoLoadingState.Loaded then
					UseResult(Current:videoLoaded())
					
					return
				end
				if Failed == VideoPlayerModule.VideoLoadingState.Failed then
					UseResult(Current:videoFailed())
				end
			end,
			onVideoEnded = function()
				-- upvalues: UseResult (copy), Current (copy)
				UseResult(Current:videoEnded())
			end,
			onAspectRatioChanged = function(p2: number)
				-- upvalues: UseStateResult2_1 (copy), Current (copy), Host (copy)
				UseStateResult2_1(p2)
				
				if Current:isActive() then
					Host.requestScreenOrientation(if p2 > 1 then "Landscape" else "Portrait")
				end
			end
		},
		onScreenSize = function(Frame)
			-- upvalues: UseRefResult2 (copy)
			UseRefResult2.current = Frame.AbsoluteSize
		end,
		onVideoSize = function(Frame: Frame)
			-- upvalues: UseRefResult11 (copy), UseStateResult2_2 (copy)
			UseRefResult11.current = Frame.AbsoluteSize
			UseStateResult2_2(Frame.AbsoluteSize)
		end,
		onTogglePause = function()
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(Current:togglePause())
		end,
		onToggleMute = function()
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(Current:toggleMute())
		end,
		onToggleMenu = function()
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(if Current.overlay == "Menu" then Current:closeOverlay() else Current:openOverlay("Menu"))
		end,
		onOpenOverlay = function(p2)
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(Current:openOverlay(p2))
		end,
		onClickOut = function()
			-- upvalues: Current (copy), Environment (copy), Config (copy), UseResult (copy)
			if not Current:canOpenOverlay("Browser") then return end
			if Environment.openBrowser(Config.clickThroughUrl, function()
				-- upvalues: Current (upval), UseResult (upval)
				if Current.overlay == "Browser" then
					UseResult(Current:closeOverlay())
				end
			end) then
				UseResult(Current:openOverlay("Browser"))
			end
		end,
		onCloseOverlay = function()
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(Current:closeOverlay())
		end,
		onSkip = function()
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(Current:skip())
		end,
		onBack = function()
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(Current:back("Button"))
		end,
		onOpenPlusUpsell = if FFlagLuaAppInterstitialAdPlusUpsellModule then function(p2)
			-- upvalues: Environment (copy), UseRefResult3 (copy), Current (copy), UseResult (copy), Host (copy), FFlagLuaAppInterstitialAdPlayerR1Module (upval)
			local OpenPlusUpsellFunction = Environment.openPlusUpsell
			
			if Environment.countPlusUpsell then
				Environment.countPlusUpsell("tapped", p2)
			end
			if OpenPlusUpsellFunction == nil or not Current:canOpenOverlay("PlusUpsell") then return end
			UseResult(Current:openOverlay("PlusUpsell"))
			local OpenPlusUpsellResult = OpenPlusUpsellFunction(Host.experience.universeId, p2, {
				onClosed = function(p3)
					-- upvalues: UseRefResult3 (copy), UseResult (upval), Current (upval), FFlagLuaAppInterstitialAdPlayerR1Module (upval)
					UseRefResult3.current = nil
					
					if p3 then
						UseResult(Current:setOffersPlusUpsell(false))
					end
					if Current.overlay == "PlusUpsell" then
						UseResult(Current:closeOverlay())
					end
					if FFlagLuaAppInterstitialAdPlayerR1Module and p3 and Current.phase == "EndCard" then
						UseResult(Current:setAwaitingPlusGrant(true))
					end
				end,
				onGrantChecksEnded = if FFlagLuaAppInterstitialAdPlayerR1Module then function()
					-- upvalues: UseResult (upval), Current (upval)
					UseResult(Current:setAwaitingPlusGrant(false))
				end else nil,
				onSubscribed = function()
					-- upvalues: UseRefResult3 (copy), FFlagLuaAppInterstitialAdPlayerR1Module (upval), Current (upval), UseResult (upval)
					UseRefResult3.current = nil
					
					if FFlagLuaAppInterstitialAdPlayerR1Module then
						if Current:isActive() or Current.phase == "EndCard" then
							UseResult(Current:subscribedToPlus())
							
							return
						end
					elseif Current:isActive() then
						UseResult(Current:subscribedToPlus())
					end
				end
			})
			
			if OpenPlusUpsellResult then
				UseRefResult3.current = OpenPlusUpsellResult
				
				return
			else
				UseResult(Current:closeOverlay())
			end
		end else nil,
		onPlusUpsellChipShown = if FFlagLuaAppInterstitialAdPlusUpsellModule then function()
			-- upvalues: UseRefResult4 (copy), Environment (copy)
			if not UseRefResult4.current and Environment.countPlusUpsell then
				UseRefResult4.current = true
				Environment.countPlusUpsell("shown", "chip")
			end
		end else nil,
		onEndCardPlay = if FFlagLuaAppInterstitialAdEndCardModule then function()
			-- upvalues: UseResult (copy), Current (copy)
			UseResult(Current:playFromEndCard())
		end else nil,
		onEndCardImage = if FFlagLuaAppInterstitialAdEndCardImageModule then function(p2)
			-- upvalues: Environment (copy)
			if Environment.countEndCardImage then
				Environment.countEndCardImage(p2)
			end
		end else nil,
		gameName = if FFlagLuaAppInterstitialAdEndCardModule then UseGameNameResult else nil,
		universeId = if FFlagLuaAppInterstitialAdEndCardModule then Host.experience.universeId else nil,
		endCardTime = if FFlagLuaAppInterstitialAdEndCardModule then v2 else nil,
		onOpenExternally = Environment.openExternally
	}
end