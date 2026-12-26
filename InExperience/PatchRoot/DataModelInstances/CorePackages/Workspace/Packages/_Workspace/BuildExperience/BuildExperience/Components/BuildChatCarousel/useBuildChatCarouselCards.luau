-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.2ms ]]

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

local function readTelemetryGranularity(p1) --[[ Line: 35 | Recovered 4 calls inlined by the compiler ]]
	local Current = if p1 == nil then nil else p1.current
	
	return if Current == nil then {} else Current()
end

local function createGameCardsLoadCallback(p1, p2)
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
	local Data = {
		index = tostring(p3),
		previousIndex = tostring(p5),
		cardCount = tostring(p4)
	}
	
	if p3 == 1 then
		Data.cardType = "intro"
	elseif p2.getStatus(false) == BuildGameCardsStatus.Loading then
		Data.cardType = "loading"
	else
		Data.cardType = "game"
		local Card = p2.getCards(false)[p3 - 1]
		
		if Card ~= nil then
			Data.template = Card.template
			Data.variant = Card.variant
		end
	end
	SendBuildExperienceEventModule("CHAT_CAROUSEL_SWIPE", p1, Data)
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
	-- upvalues: BuildGameCardsModule (copy), FFlagBuildChatCardCarouselTelemetryModule (copy), ReactModule (copy), SignalsReactModule (copy), SendBuildExperienceEventModule (copy), BuildGameCardsStatus (copy), renderIntroCard (copy), renderLoadingCard (copy), createGameCard (copy), reportSwipe (copy), readTelemetryGranularity (copy)
	local p2 = p1 or BuildGameCardsModule.getBuildGameCardsStore(false)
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
	local UseResult = ReactModule.useCallback(function(p3)
		-- upvalues: UseRefResult (copy)
		local CurrentFunction: (any) -> () = UseRefResult.current
		
		if CurrentFunction ~= nil then
			CurrentFunction(p3)
		end
	end, {})
	local UseSignalStateResult = SignalsReactModule.useSignalState(p2.getCards)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(p2.getStatus)
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy)
		return function()
			-- upvalues: p2 (upval)
			p2.reset()
		end
	end, { p2 })
	local UseRefResult1 = ReactModule.useRef(false)
	ReactModule.useEffect(function()
		-- upvalues: IsEnabled1 (copy), UseRefResult1 (copy), p2 (copy), FFlagBuildChatCardCarouselTelemetryModule (upval), v1 (ref), SendBuildExperienceEventModule (upval), UseSignalStateResult1 (copy), BuildGameCardsStatus (upval), readTelemetryGranularity (upval)
		if not IsEnabled1 then return end
		if UseRefResult1.current then
			if UseSignalStateResult1 == BuildGameCardsStatus.Idle then
				local EnsureLoadedFunction: (any) -> () = p2.ensureLoaded
				local Methods = nil
				
				if FFlagBuildChatCardCarouselTelemetryModule then
					local v2 = v1
					local TelemetryGranularity1 = readTelemetryGranularity(v2)
					local ClockTime1 = os.clock()
					local Enabled1 = false
					Methods = {
						onSettled = function(p3, p4)
							-- upvalues: ClockTime1 (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity1 (copy), Enabled1 (copy)
							SendBuildExperienceEventModule("GAME_CARDS_LOAD", TelemetryGranularity1, {
								elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime1) * 1000))))),
								succeeded = tostring(p3),
								isNextPage = tostring(Enabled1),
								cardCount = if p4 == nil then nil else tostring(#p4.gameCards)
							})
						end
					}
				else
					Methods = nil
				end
				EnsureLoadedFunction(Methods)
			end
		else
			UseRefResult1.current = true
			local FetchInitialPageFunction: (any) -> () = p2.fetchInitialPage
			local Methods = nil
			
			if FFlagBuildChatCardCarouselTelemetryModule then
				local v3 = v1
				local TelemetryGranularity = readTelemetryGranularity(v3)
				local ClockTime = os.clock()
				local Enabled = false
				Methods = {
					onSettled = function(p3, p4)
						-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity (copy), Enabled (copy)
						SendBuildExperienceEventModule("GAME_CARDS_LOAD", TelemetryGranularity, {
							elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
							succeeded = tostring(p3),
							isNextPage = tostring(Enabled),
							cardCount = if p4 == nil then nil else tostring(#p4.gameCards)
						})
					end
				}
			else
				Methods = nil
			end
			FetchInitialPageFunction(Methods)
		end
	end, { p2, IsEnabled1, UseSignalStateResult1, v1 })
	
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
			for i, Value in UseSignalStateResult do
				table.insert(List, (createGameCard(Value, i, UseResult, IsEnabled)))
			end
			return List
		end, {
			UseSignalStateResult,
			UseSignalStateResult1,
			UseResult,
			IsEnabled
		}),
		onSelectedIndexChanged = ReactModule.useCallback(function(p3, p4, p5)
			-- upvalues: FFlagBuildChatCardCarouselTelemetryModule (upval), reportSwipe (upval), v1 (ref), p2 (copy), SendBuildExperienceEventModule (upval), readTelemetryGranularity (upval)
			if FFlagBuildChatCardCarouselTelemetryModule and p5 ~= nil then
				local v2 = v1
				reportSwipe(readTelemetryGranularity(v2), p2, p3, p4, p5)
			end
			if p4 - p3 <= 5 then
				local LoadNextPageFunction: (any) -> () = p2.loadNextPage
				local Methods = nil
				
				if FFlagBuildChatCardCarouselTelemetryModule then
					local v3 = v1
					local TelemetryGranularity = readTelemetryGranularity(v3)
					local ClockTime = os.clock()
					local Enabled = true
					Methods = {
						onSettled = function(p6, p7)
							-- upvalues: ClockTime (copy), SendBuildExperienceEventModule (upval), TelemetryGranularity (copy), Enabled (copy)
							SendBuildExperienceEventModule("GAME_CARDS_LOAD", TelemetryGranularity, {
								elapsedMs = tostring((math.max(0, (math.round((os.clock() - ClockTime) * 1000))))),
								succeeded = tostring(p6),
								isNextPage = tostring(Enabled),
								cardCount = if p7 == nil then nil else tostring(#p7.gameCards)
							})
						end
					}
				else
					Methods = nil
				end
				LoadNextPageFunction(Methods)
			end
		end, { p2, v1 })
	}
end