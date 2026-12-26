-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local NavigationModule = require(Parent.Navigation)
local ReactModule = require(Parent.React)
local PlayWithRewardComponentModule = require(Parent.PlayWithRewardComponent)
local GamePlayButtonModule = require(Parent.GamePlayButton)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local PlayWithRewardComponent = PlayWithRewardComponentModule.PlayWithRewardComponent
local UsePlayWithRewardDataFunction = PlayWithRewardComponentModule.usePlayWithRewardData
local UsePlayButtonStateFunction = GamePlayButtonModule.usePlayButtonState
local PlayButtonStates = GamePlayButtonModule.PlayButtonStates
local UseNavigationFocusFunction = NavigationModule.useNavigationFocus
local GetSduiClientPageScopeFunction = SduiCoreSystemModule.getSduiClientPageScope

return ReactModule.memo(function(p1)
	-- upvalues: UseNavigationFocusFunction (copy), ReactModule (copy), UsePlayButtonStateFunction (copy), PlayButtonStates (copy), UsePlayWithRewardDataFunction (copy), GetSduiClientPageScopeFunction (copy), PlayWithRewardComponent (copy)
	local UseNavigationFocusResult = UseNavigationFocusFunction()
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	local UsePlayButtonStateResult = UsePlayButtonStateFunction(p1.sduiContext and (p1.sduiContext.dependencies and p1.sduiContext.dependencies.networking), p1.universeId)
	local IsPlayButtonStateMatch = UsePlayButtonStateResult.playButtonState == PlayButtonStates.Playable
	ReactModule.useEffect(function()
		-- upvalues: UseNavigationFocusResult (copy), UseStateResult2 (copy)
		if UseNavigationFocusResult then
			UseStateResult2(true)
		end
	end, { UseNavigationFocusResult })
	local UsePlayWithRewardDataResult = UsePlayWithRewardDataFunction({
		universeId = p1.universeId,
		shouldFetch = UseStateResult,
		onFetchDispatched = function()
			-- upvalues: UseStateResult2 (copy)
			UseStateResult2(false)
		end
	})
	local PlayWithRewardData = UsePlayWithRewardDataResult.playWithRewardData
	local ShowPlayWithReward = UsePlayWithRewardDataResult.showPlayWithReward
	local PlayWithRewardData1 = IsPlayButtonStateMatch and (ShowPlayWithReward and PlayWithRewardData)
	local NoPlayWithRewardData1: boolean = UsePlayButtonStateResult.playButtonState ~= PlayButtonStates.Loading and (PlayWithRewardData and not PlayWithRewardData1)
	local ConfigKey = p1.sduiContext and p1.sduiContext.configKey
	ReactModule.useEffect(function()
		-- upvalues: ConfigKey (copy), NoPlayWithRewardData1 (copy), GetSduiClientPageScopeFunction (upval)
		if ConfigKey and NoPlayWithRewardData1 then
			GetSduiClientPageScopeFunction(ConfigKey).set("filterPlayWithReward", true)
		end
	end, { ConfigKey, NoPlayWithRewardData1 })
	
	if PlayWithRewardData1 then
		return ReactModule.createElement(PlayWithRewardComponent, {
			universeId = p1.universeId,
			placeId = p1.placeId,
			placeIdOverride = p1.placeIdOverride,
			experienceJoinData = p1.experienceJoinData,
			flowId = PlayWithRewardData.flowId,
			fetchedUniverseId = PlayWithRewardData.universeId,
			isAdDataExpected = PlayWithRewardData.isAdDataExpected,
			playWithRewardAdData = PlayWithRewardData.adData,
			useLargerStyles = p1.useLargerStyles,
			layoutOrder = p1.layoutOrder
		})
	else
		return nil
	end
end)