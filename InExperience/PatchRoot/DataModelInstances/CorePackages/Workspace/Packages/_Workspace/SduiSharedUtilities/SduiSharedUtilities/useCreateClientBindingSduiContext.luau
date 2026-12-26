-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local ReactModule = require(Parent.React)
local SignalsModule = require(Parent.Signals)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local SduiLogger = SduiCoreSystemModule.SduiLogger
local SduiErrors = SduiCoreSystemModule.SduiErrors
local UseCollectionLayoutConfigFunction = require(Parent.CollectionViews).useCollectionLayoutConfig
local GetSduiServiceDependenciesStoreFunction = SduiCoreSystemModule.getSduiServiceDependenciesStore
local CollectionItemSize = require(Parent.CollectionViews).CollectionViewTypes.CollectionItemSize
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local Config = {
	numColumns = 3,
	fractionalItemAmount = 0,
	columnGap = 24,
	sideMargin = 24,
	verticalPadding = 16
}

return function(AppPage, p1, p2, DataUpdatedTimestamp, ConfigKey, Enabled, p3, ScrollAway, VideoPlaybackContext)
	-- upvalues: FFlagLuaAppCompositionAlways (copy), UseCollectionLayoutConfigFunction (copy), ReactModule (copy), SignalsModule (copy), Config (copy), CollectionItemSize (copy), SduiLogger (copy), SduiErrors (copy), GetSduiServiceDependenciesStoreFunction (copy)
	local p4 = p3 or AppPage
	local UseCollectionLayoutConfigResult = nil
	local UseResult = nil
	
	if not FFlagLuaAppCompositionAlways then
		UseCollectionLayoutConfigResult = UseCollectionLayoutConfigFunction(p1, p2)
		UseResult = ReactModule.useCallback(function(p5)
			-- upvalues: SignalsModule (upval), Enabled (copy), Config (upval), UseCollectionLayoutConfigResult (ref), CollectionItemSize (upval), SduiLogger (upval), SduiErrors (upval), AppPage (copy)
			return SignalsModule.createComputed(function(p6)
				-- upvalues: Enabled (upval), Config (upval), UseCollectionLayoutConfigResult (upval), p5 (copy), CollectionItemSize (upval), SduiLogger (upval), SduiErrors (upval), AppPage (upval)
				if Enabled ~= false then
					return Config
				elseif UseCollectionLayoutConfigResult then
					return (UseCollectionLayoutConfigResult[p5] or UseCollectionLayoutConfigResult[CollectionItemSize.Small])(p6)
				else
					SduiLogger.reportError(SduiErrors.SduiErrorType.NoPageLayoutConfig, {
						message = `No page layout config available for {AppPage}, returning default config`
					}, AppPage)
					
					return Config
				end
			end)
		end, { UseCollectionLayoutConfigResult, AppPage, Enabled })
	end
	return (ReactModule.useMemo(function()
		-- upvalues: GetSduiServiceDependenciesStoreFunction (upval), AppPage (copy), p4 (copy), UseResult (ref), Enabled (copy), DataUpdatedTimestamp (copy), ConfigKey (copy), ScrollAway (copy), VideoPlaybackContext (copy)
		return {
			dependencies = GetSduiServiceDependenciesStoreFunction().getDependencies(AppPage),
			appPage = AppPage,
			routeName = p4,
			getPageLayoutConfig = UseResult,
			appCompositionEnabled = Enabled == nil or Enabled,
			dataUpdatedTimestamp = DataUpdatedTimestamp,
			configKey = ConfigKey,
			scrollAway = ScrollAway,
			videoPlaybackContext = VideoPlaybackContext
		}
	end, {
		AppPage, p4, UseResult, DataUpdatedTimestamp, ConfigKey, Enabled, ScrollAway,
		VideoPlaybackContext
	}))
end