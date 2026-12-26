-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local AppNavBarModule = require(Parent.AppNavBar)
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local FindAnalyticsFieldFunction = SduiCoreSystemModule.findAnalyticsField
local SduiBuilder = SduiCoreSystemModule.SduiBuilder
local SduiErrors = SduiCoreSystemModule.SduiErrors
local AddSduiErrorContextFieldsFunction = SduiCoreSystemModule.addSduiErrorContextFields
local SharedFlagsModule = require(Parent.SharedFlags)
local FFlagSduiErrorPaths = SharedFlagsModule.FFlagSduiErrorPaths
local FFlagSduiFeedDebugNameWithImpressionsTag = SharedFlagsModule.FFlagSduiFeedDebugNameWithImpressionsTag
local FFlagSduiPageListContent = SharedFlagsModule.FFlagSduiPageListContent
local T = {}

return {
	DEFAULT_BOTTOM_PADDING = 80,
	getChildComponentType = function(p1, p2)
		-- upvalues: FindAnalyticsFieldFunction (copy), T (copy), FFlagSduiPageListContent (copy), SduiBuilder (copy)
		local ComponentType = FindAnalyticsFieldFunction("componentType", p1.analyticsData or T)
		
		if not ComponentType then
			if p2.templateRegistry ~= nil or not FFlagSduiPageListContent then
				return (SduiBuilder.getComponentType(p1, p2))
			end
			ComponentType = p1.componentType
		end
		return ComponentType
	end,
	reportChildWithoutComponentType = function(p1, ComponentType, Name, p2, p3)
		-- upvalues: FFlagSduiErrorPaths (copy), AddSduiErrorContextFieldsFunction (copy), SduiErrors (copy)
		local Data = {
			componentType = ComponentType,
			name = Name,
			message = `Nil componentType in {ComponentType} at index {p2}`
		}
		
		if FFlagSduiErrorPaths then
			AddSduiErrorContextFieldsFunction(Data, p3.errorContext)
		end
		p1.dependencies.logger.reportError(SduiErrors.SduiErrorType.NilComponentType, Data, p1.appPage)
	end,
	getChildKey = function(p1, p2, p3): string
		return `{p1}{p2}_{p3}`
	end,
	getChildDebugName = function(p1, p2)
		-- upvalues: FFlagSduiFeedDebugNameWithImpressionsTag (copy)
		return if FFlagSduiFeedDebugNameWithImpressionsTag and p2 ~= nil and p2 ~= "" then `{p1}_{p2}` else p1
	end,
	getChildLocalAnalyticsData = function(CollectionPosition, ComponentType)
		return {
			feedItemPosition = CollectionPosition,
			itemComponentType = ComponentType,
			componentType = ComponentType,
			collectionPosition = CollectionPosition
		}
	end,
	getChildLayoutOrder = function(p1, p2)
		return if p1.props and p1.props.layoutOrder ~= nil then p1.props.layoutOrder else p2
	end,
	getChildZIndex = function(p1, p2)
		return if p1.props and p1.props.zIndex ~= nil then p1.props.zIndex else -p2
	end,
	getSelectionBehaviors = function(Left, p1, p2)
		-- upvalues: AppNavBarModule (copy)
		return p1 or (if Left == AppNavBarModule.Placement.Left then Enum.SelectionBehavior.Escape else Enum.SelectionBehavior.Stop), p2 or Enum.SelectionBehavior.Stop
	end
}