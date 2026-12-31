local ExperienceStoreServerDrivenUi = script:FindFirstAncestor("ExperienceStoreServerDrivenUi")
local SduiCoreSystemModule = require(ExperienceStoreServerDrivenUi.Parent.SduiCoreSystem)
local GetSduiImpressionHandlerRegistryFunction = SduiCoreSystemModule.getSduiImpressionHandlerRegistry

return function()
	-- upvalues: SduiCoreSystemModule (copy), ExperienceStoreServerDrivenUi (copy), GetSduiImpressionHandlerRegistryFunction (copy)
	GetSduiImpressionHandlerRegistryFunction().registerImpressionHandlerConfigs({
		[SduiCoreSystemModule.SduiImpressionEventType.searchPageGameItemsImpressions] = {
			skipItemImpressionsLog = false,
			lazyHandler = function()
				-- upvalues: ExperienceStoreServerDrivenUi (upval)
				return require(ExperienceStoreServerDrivenUi.Impressions.SduiSearchPageGameItemsImpressionsHandler)
			end
		}
	})
end