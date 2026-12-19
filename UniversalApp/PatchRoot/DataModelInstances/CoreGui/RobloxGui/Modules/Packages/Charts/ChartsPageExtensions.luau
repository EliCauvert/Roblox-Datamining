local Parent = script:FindFirstAncestor("Charts").Parent
local HostFlagsModule = require(Parent.PlatformFlags.hostFlags)
local SduiInputDataMergeModule = require(Parent.SduiBuilder.Response.SduiInputDataMerge)

local function _()
	-- upvalues: HostFlagsModule (copy)
	local HostFlagsModuleResult = HostFlagsModule()
	
	return if HostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders then HostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport else false
end

return {
	requestFields = function()
		-- upvalues: HostFlagsModule (copy)
		local HostFlagsModuleResult = HostFlagsModule()
		local HostFlagsModuleResult1 = HostFlagsModule()
		local FFlagSduiChartsPlaceholderMergeStrategySupport = if HostFlagsModuleResult1.FFlagSduiChartsRequestPlaceholders then HostFlagsModuleResult1.FFlagSduiChartsPlaceholderMergeStrategySupport else false
		
		return {
			include_placeholders = if FFlagSduiChartsPlaceholderMergeStrategySupport then true else nil,
			page_type = HostFlagsModuleResult.FStringTopSongsSortExploreApiPageType
		}
	end,
	merge = {
		entry_order = function(p1, p2)
			-- upvalues: HostFlagsModule (copy), SduiInputDataMergeModule (copy)
			local HostFlagsModuleResult = HostFlagsModule()
			
			return if if HostFlagsModuleResult.FFlagSduiChartsRequestPlaceholders then HostFlagsModuleResult.FFlagSduiChartsPlaceholderMergeStrategySupport else false then if SduiInputDataMergeModule.ifOverlap(p2, p1) then "replace" else "append" else nil
		end
	}
}