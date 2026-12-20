local Parent = script:FindFirstAncestor("CollectionViews").Parent
local ActiveValueSetModule = require(Parent.AppComposition.ActiveValueSet)
local CompositionConfigModule = require(Parent.AppComposition.CompositionConfig)
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost

return function(p1, p2)
	-- upvalues: GetRuntimeHostFunction (copy), ActiveValueSetModule (copy), CompositionConfigModule (copy), GetStoreModule (copy)
	return CompositionConfigModule.getBaseConfig(ActiveValueSetModule.resolveBreakpoint(p1 / GetRuntimeHostFunction().getDisplayStore().getPlatformScale(p2)), GetStoreModule().getTokens(p2)).carouselPeek
end