-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local Selectors = require(Parent.NavigationRodux).Selectors
local NavigateBackFunction = require(Parent.NavigationRodux).Thunks.NavigateBack
local AccessResponseEnum = require(Parent.AmpUpsell).AmpEnums.AccessResponseEnum
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil
local GetLegacyNavigationStore = if FFlagSignalsNavP3Dispatch then require(Parent.NavigationRodux).GetLegacyNavigationStore else nil

return function(Callback, A: number)
	-- upvalues: AccessResponseEnum (copy), FFlagSignalsNavP3Dispatch (copy), GetLegacyNavigationStore (copy), Selectors (copy), AppPage (copy), NavigationCommands (copy), NavigateBackFunction (copy)
	return if A and A > 0 then function(p1, Granted, p2)
		-- upvalues: AccessResponseEnum (upval), A (copy), FFlagSignalsNavP3Dispatch (upval), GetLegacyNavigationStore (upval), Selectors (upval), AppPage (upval), NavigationCommands (upval), NavigateBackFunction (upval), Callback (copy)
		if not p1 or not p1.getState or not p1.dispatch then return end
		if Granted == AccessResponseEnum.Granted then
			task.delay(A / 1000, function()
				-- upvalues: FFlagSignalsNavP3Dispatch (upval), GetLegacyNavigationStore (upval), Selectors (upval), p1 (copy), AppPage (upval), NavigationCommands (upval), NavigateBackFunction (upval), Callback (upval), Granted (copy), p2 (copy)
				if (if FFlagSignalsNavP3Dispatch then GetLegacyNavigationStore(false).getCurrentPageName(false) else Selectors.selectCurrentPageName(p1:getState())) == AppPage.AmpWizardContainer then
					if FFlagSignalsNavP3Dispatch then
						NavigationCommands.back(true)
					else
						p1:dispatch(NavigateBackFunction(true))
					end
				end
				Callback(Granted, p2)
			end)
			
			return
		end
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.back(true)
		else
			p1:dispatch(NavigateBackFunction(true))
		end
		Callback(Granted, p2)
	end else nil
end