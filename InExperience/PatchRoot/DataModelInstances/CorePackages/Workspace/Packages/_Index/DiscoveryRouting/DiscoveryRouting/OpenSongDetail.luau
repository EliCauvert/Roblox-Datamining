local Parent = script:FindFirstAncestor("DiscoveryRouting").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigationRoduxModule = require(Parent.NavigationRodux)
local NavigateDownFunction = NavigationRoduxModule.Thunks.NavigateDown
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSignalsNavP3Dispatch = SharedFlagsModule.FFlagSignalsNavP3Dispatch
local FFlagSignalsNavP2NavigationPrimitives = SharedFlagsModule.FFlagSignalsNavP2NavigationPrimitives
local FFlagUserLibrary = SharedFlagsModule.FFlagUserLibrary
local NavigationCommands = if FFlagSignalsNavP3Dispatch then require(Parent.RobloxAppNavigation).NavigationCommands else nil

local function _(p1)
	-- upvalues: FFlagSignalsNavP2NavigationPrimitives (copy), NavigationRoduxModule (copy)
	return if FFlagSignalsNavP2NavigationPrimitives then NavigationRoduxModule.GetLegacyNavigationStore(false).getCurrentPageName(false) else NavigationRoduxModule.Selectors.selectCurrentPageName(p1)
end

return function(SongId)
	-- upvalues: AppPage (copy), FFlagUserLibrary (copy), FFlagSignalsNavP2NavigationPrimitives (copy), NavigationRoduxModule (copy), FFlagSignalsNavP3Dispatch (copy), NavigationCommands (copy), NavigateDownFunction (copy)
	return function(p1)
		-- upvalues: AppPage (upval), SongId (copy), FFlagUserLibrary (upval), FFlagSignalsNavP2NavigationPrimitives (upval), NavigationRoduxModule (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDownFunction (upval)
		local config = { name = AppPage.SongDetail, songId = SongId }
		local CurrentPageName = nil
		
		if FFlagUserLibrary then
			local State = p1:getState()
			CurrentPageName = if FFlagSignalsNavP2NavigationPrimitives then NavigationRoduxModule.GetLegacyNavigationStore(false).getCurrentPageName(false) else NavigationRoduxModule.Selectors.selectCurrentPageName(State)
		else
			CurrentPageName = nil
		end
		config.origin = CurrentPageName
		
		if FFlagSignalsNavP3Dispatch then
			NavigationCommands.down(NavigationCommands.fromLegacyPage(config))
			
			return
		else
			p1:dispatch(NavigateDownFunction(config))
		end
	end
end