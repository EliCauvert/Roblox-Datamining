local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildGameCardsModule = require(Parent.DataHydration.BuildGameCards)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.BuildChatCarouselTypes)
local BuildChatGameCardModule = require(script.Parent.BuildChatGameCard)
local BuildEmptyStateModule = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local FFlagBuildChatCardCarouselTelemetryModule = require(BuildExperience.Flags.FFlagBuildChatCardCarouselTelemetry)
local SendBuildExperienceEventModule = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local Radius = FoundationModule.Enums.Radius
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local BuildGameCardsStatus = BuildGameCardsModule.BuildGameCardsStatus

local function _(p1)
	local Current = if p1 == nil then nil else p1.current
	
	return if Current == nil then {} else Current()
end

local _ = function(p1, p2)
	-- upvalues: SendBuildExperienceEventModule (copy)
	local ClockTime = os.clock()
	
	return function(p3, p4)
		-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), p2 (copy), p1 (copy)
		SendBuildExperienceEventModule("GAME_CARDS_LOAD", p2, {
			elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
			succeeded = tostring(p3),
			isNextPage = tostring(p1),
			cardCount = if p4 == nil then nil else tostring(#p4.gameCards)
		})
	end
end

local function reportSwipe(p1, p2, p3: number, p4, p5)
	-- upvalues: BuildGameCardsStatus (copy), SendBuildExperienceEventModule (copy)
	local config = {
		index = tostring(p3),
		previousIndex = tostring(p5),
		cardCount = tostring(p4)
	}
	
	if p3 == 1 then
		config.cardType = "intro"
	elseif p2.getStatus(false) == BuildGameCardsStatus.Loading then
		config.cardType = "loading"
	else
		config.cardType = "game"
		local Card = p2.getCards(false)[p3 - 1]
		
		if Card ~= nil then
			config.template = Card.template
			config.variant = Card.variant
		end
	end
	SendBuildExperienceEventModule("CHAT_CAROUSEL_SWIPE", p1, config)
end

local function renderIntroCard()
	-- upvalues: ReactModule (copy), View (copy), BuildEmptyStateModule (copy)
	return ReactModule.createElement(View, { tag = "col align-x-center align-y-center size-full" }, {
		EmptyState = ReactModule.createElement(BuildEmptyStateModule)
	})
end

local function renderLoadingCard()
	-- upvalues: ReactModule (copy), Skeleton (copy), Radius (copy)
	return ReactModule.createElement(Skeleton, {
		testId = "BuildChatCarousel.LoadingCard",
		radius = Radius.Large
	})
end

local function createGameCard(p1, p2, Callback, p3)
	-- upvalues: ReactModule (copy), BuildChatGameCardModule (copy)
	local Prompt = p1.prompt
	
	return {
		key = `game{p2}`,
		render = function(p4)
			-- upvalues: ReactModule (upval), BuildChatGameCardModule (upval), p1 (copy), p3 (copy)
			return ReactModule.createElement(BuildChatGameCardModule, {
				videoAssetId = p1.videoAssetId,
				shouldLoadVideo = p4.distanceFromSelected <= 2,
				isPlaying = p4.isSelected and p3
			})
		end,
		onSelected = if Prompt == "" then nil else function(Callback1: (any) -> ())
			-- upvalues: Callback (copy), p1 (copy), Prompt (copy)
			Callback(p1)
			Callback1(Prompt)
		end
	}
end

return function(p1, Current, Enabled, Enabled1, Current1)
	-- upvalues: BuildGameCardsModule (copy), FFlagBuildChatCardCarouselTelemetryModule (copy), ReactModule (copy), SignalsReactModule (copy), SendBuildExperienceEventModule (copy), BuildGameCardsStatus (copy), renderIntroCard (copy), renderLoadingCard (copy), createGameCard (copy), reportSwipe (copy)
	local P14 = p1 or BuildGameCardsModule.getBuildGameCardsStore(false)
	local IsEnabled = Enabled ~= false
	local IsEnabled1 = Enabled1 ~= false
	local v1 = nil
	
	if FFlagBuildChatCardCarouselTelemetryModule then
		local UseRefResult = ReactModule.useRef(Current1)
		UseRefResult.current = Current1
		v1 = UseRefResult
	end
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy)
		local CurrentFunction: (any) -> () = UseRefResult.current
		
		if CurrentFunction ~= nil then
			CurrentFunction(p2)
		end
	end, {})
	local UseSignalStateResult = SignalsReactModule.useSignalState(P14.getCards)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(P14.getStatus)
	ReactModule.useEffect(function()
		-- upvalues: P14 (copy)
		return function()
			-- upvalues: P14 (upval)
			P14.reset()
		end
	end, { P14 })
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: IsEnabled1 (copy), UseRefResult1 (copy), P14 (copy), FFlagBuildChatCardCarouselTelemetryModule (upval), v1 (ref), SendBuildExperienceEventModule (upval), UseSignalStateResult1 (copy), BuildGameCardsStatus (upval)
		if not IsEnabled1 then return end
		if UseRefResult1.current then
			if UseSignalStateResult1 == BuildGameCardsStatus.Idle then
				local EnsureLoadedFunction: (any) -> () = P14.ensureLoaded
				local config = nil
				
				if FFlagBuildChatCardCarouselTelemetryModule then
					local v2 = v1
					local Current = if v2 == nil then nil else v2.current
					local T1 = if Current == nil then {} else Current()
					local ClockTime1 = os.clock()
					local v3 = false
					config = {
						onSettled = function(p2, p3)
							-- upvalues: ClockTime1 (copy), SendBuildExperienceEventModule (upval), T1 (copy), v3 (copy)
							SendBuildExperienceEventModule("GAME_CARDS_LOAD", T1, {
								elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime1) * 1000))))),
								succeeded = tostring(p2),
								isNextPage = tostring(v3),
								cardCount = if p3 == nil then nil else tostring(#p3.gameCards)
							})
						end
					}
				else
					config = nil
				end
				EnsureLoadedFunction(config)
			end
			return
		else
			UseRefResult1.current = true
			local FetchInitialPageFunction: (any) -> () = P14.fetchInitialPage
			local config = nil
			
			if FFlagBuildChatCardCarouselTelemetryModule then
				local v4 = v1
				local Current = if v4 == nil then nil else v4.current
				local T = if Current == nil then {} else Current()
				local ClockTime = os.clock()
				local v5 = false
				config = {
					onSettled = function(p2, p3)
						-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), T (copy), v5 (copy)
						SendBuildExperienceEventModule("GAME_CARDS_LOAD", T, {
							elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
							succeeded = tostring(p2),
							isNextPage = tostring(v5),
							cardCount = if p3 == nil then nil else tostring(#p3.gameCards)
						})
					end
				}
			else
				config = nil
			end
			FetchInitialPageFunction(config)
		end
	end, { P14, IsEnabled1, UseSignalStateResult1, v1 })
	
	return {
		cards = ReactModule.useMemo(function()
			-- upvalues: renderIntroCard (upval), UseResult (copy), UseSignalStateResult1 (copy), BuildGameCardsStatus (upval), renderLoadingCard (upval), UseSignalStateResult (copy), createGameCard (upval), IsEnabled (copy)
			local List = {
				{
					key = "intro",
					render = renderIntroCard,
					onSelected = function(Callback: (any) -> ())
						-- upvalues: UseResult (upval)
						UseResult(nil)
						Callback("")
					end
				}
			}
			
			if UseSignalStateResult1 == BuildGameCardsStatus.Loading then
				table.insert(List, { key = "loading", render = renderLoadingCard })
			end
			for i, value in UseSignalStateResult do
				table.insert(List, (createGameCard(value, i, UseResult, IsEnabled)))
			end
			return List
		end, {
			UseSignalStateResult,
			UseSignalStateResult1,
			UseResult,
			IsEnabled
		}),
		onSelectedIndexChanged = ReactModule.useCallback(function(p2, p3, p4)
			-- upvalues: FFlagBuildChatCardCarouselTelemetryModule (upval), reportSwipe (upval), v1 (ref), P14 (copy), SendBuildExperienceEventModule (upval)
			if FFlagBuildChatCardCarouselTelemetryModule and p4 ~= nil then
				local v2 = v1
				local Current = if v2 == nil then nil else v2.current
				reportSwipe(if Current == nil then {} else Current(), P14, p2, p3, p4)
			end
			if p3 - p2 <= 5 then
				local LoadNextPageFunction: (any) -> () = P14.loadNextPage
				local config = nil
				
				if FFlagBuildChatCardCarouselTelemetryModule then
					local v3 = v1
					local Current = if v3 == nil then nil else v3.current
					local T = if Current == nil then {} else Current()
					local ClockTime = os.clock()
					local v4 = true
					config = {
						onSettled = function(p5, p6)
							-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), T (copy), v4 (copy)
							SendBuildExperienceEventModule("GAME_CARDS_LOAD", T, {
								elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
								succeeded = tostring(p5),
								isNextPage = tostring(v4),
								cardCount = if p6 == nil then nil else tostring(#p6.gameCards)
							})
						end
					}
				else
					config = nil
				end
				LoadNextPageFunction(config)
			end
		end, { P14, v1 })
	}
end