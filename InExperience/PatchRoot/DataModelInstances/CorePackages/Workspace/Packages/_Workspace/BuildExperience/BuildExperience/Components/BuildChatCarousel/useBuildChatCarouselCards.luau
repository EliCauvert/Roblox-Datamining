local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local BuildGameCardsModule = require(Parent.DataHydration.BuildGameCards)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local _ = require(script.Parent.BuildChatCarouselTypes)
local BuildChatGameCardModule = require(script.Parent.BuildChatGameCard)
local BuildEmptyStateModule = require(BuildExperience.Components.BuildEmptyState.BuildEmptyState)
local Radius = FoundationModule.Enums.Radius
local Skeleton = FoundationModule.Skeleton
local View = FoundationModule.View
local BuildGameCardsStatus = BuildGameCardsModule.BuildGameCardsStatus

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

return function(p1, Current, Enabled)
	-- upvalues: BuildGameCardsModule (copy), ReactModule (copy), SignalsReactModule (copy), BuildGameCardsStatus (copy), renderIntroCard (copy), renderLoadingCard (copy), createGameCard (copy)
	local P4 = p1 or BuildGameCardsModule.getBuildGameCardsStore(false)
	local IsEnabled = Enabled ~= false
	local UseRefResult = ReactModule.useRef(Current)
	UseRefResult.current = Current
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: UseRefResult (copy)
		local CurrentFunction: (any) -> () = UseRefResult.current
		
		if CurrentFunction ~= nil then
			CurrentFunction(p2)
		end
	end, {})
	local UseSignalStateResult = SignalsReactModule.useSignalState(P4.getCards)
	local UseSignalStateResult1 = SignalsReactModule.useSignalState(P4.getStatus)
	ReactModule.useEffect(function()
		-- upvalues: P4 (copy)
		P4.ensureLoaded()
	end, { P4 })
	ReactModule.useEffect(function()
		-- upvalues: UseSignalStateResult1 (copy), BuildGameCardsStatus (upval), P4 (copy)
		if UseSignalStateResult1 == BuildGameCardsStatus.Idle then
			P4.ensureLoaded()
		end
	end, { P4, UseSignalStateResult1 })
	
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
		onSelectedIndexChanged = ReactModule.useCallback(function(p2, p3)
			-- upvalues: P4 (copy)
			if p3 - p2 <= 5 then
				P4.loadNextPage()
			end
		end, { P4 })
	}
end