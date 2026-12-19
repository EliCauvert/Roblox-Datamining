local Parent = script:FindFirstAncestor("Components").Parent.Parent
local GetStoreModule = require(Parent.DesignTokens.getStore)
local GetEstimatedListHeightModule = require(Parent.SduiRenderer.getEstimatedListHeight)
local GetRuntimeHostFunction = require(Parent.Host.RuntimeHost).getRuntimeHost
local HeightFunction = require(Parent.LayoutCore.textLinesHeight).height

return function(Callback)
	-- upvalues: GetRuntimeHostFunction (copy), GetStoreModule (copy), GetEstimatedListHeightModule (copy), HeightFunction (copy)
	local DisplayStore = GetRuntimeHostFunction().getDisplayStore()
	local StoreModule = GetStoreModule()
	
	return {
		height = function(p1)
			-- upvalues: Callback (copy), GetEstimatedListHeightModule (upval), StoreModule (copy), DisplayStore (copy), HeightFunction (upval)
			local CallbackResult = Callback(p1)
			
			if CallbackResult == nil then
				return nil
			end
			local EstimatedListHeightModule = GetEstimatedListHeightModule(CallbackResult, p1)
			
			if EstimatedListHeightModule == nil then
				local Tokens = StoreModule.getTokens(p1)
				local TextSizeOffset = DisplayStore.getTextSizeOffset(p1)
				
				return HeightFunction(Tokens.Typography.HeadingSmall, 1, TextSizeOffset) + Tokens.Gap.XXSmall + HeightFunction(Tokens.Typography.BodyMedium, 1, TextSizeOffset)
			else
				return EstimatedListHeightModule
			end
		end,
		gap = function(p1)
			-- upvalues: StoreModule (copy)
			return StoreModule.getTokens(p1).Size.Size_400
		end
	}
end