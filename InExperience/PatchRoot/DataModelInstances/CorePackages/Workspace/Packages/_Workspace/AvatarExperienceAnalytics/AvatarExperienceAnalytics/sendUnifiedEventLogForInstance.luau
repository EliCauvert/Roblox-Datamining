-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local SessionService = game:GetService("SessionService")
local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")
local Parent = AvatarExperienceAnalytics.Parent
local CryoModule = require(Parent.Cryo)
local UnifiedEventLogConstantsModule = require(script.Parent.UnifiedEventLogConstants)
local UnifiedEventLoggingUtilsModule = require(AvatarExperienceAnalytics.Utils.UnifiedEventLoggingUtils)
local SendUnifiedEventLogModule = require(script.Parent.sendUnifiedEventLog)
local UnifiedEventPageStoreModule = require(script.Parent.Store.UnifiedEventPageStore)
local _ = require(script.Parent.Generated.UnifiedEventTypes)
local IsRunningInStudioFunction = require(Parent.AppCommonLib).isRunningInStudio
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local FFlagAXMISEnableMultiShoppingUnifiedEvents = AvatarExperienceFlagsModule.FFlagAXMISEnableMultiShoppingUnifiedEvents
local FFlagAXSendUnifiedEventLogWithInstance = AvatarExperienceFlagsModule.FFlagAXSendUnifiedEventLogWithInstance
local FFlagAXUnifiedEventPageContext = AvatarExperienceFlagsModule.FFlagAXUnifiedEventPageContext
local FFlagAXUnifiedEventCounters = AvatarExperienceFlagsModule.FFlagAXUnifiedEventCounters
local FFlagAXUnifiedEventStrictPayloads = AvatarExperienceFlagsModule.FFlagAXUnifiedEventStrictPayloads
local FFlagAllowCustomUnifiedEventFilterModule = require(script.Parent.FFlagAllowCustomUnifiedEventFilter)
local AXUnifiedEventFilterModule = require(script.Parent.AXUnifiedEventFilter)

return function(Object, p1, p2)
	-- upvalues: SessionService (copy), UnifiedEventLogConstantsModule (copy), FFlagAXUnifiedEventPageContext (copy), IsRunningInStudioFunction (copy), FFlagAXMISEnableMultiShoppingUnifiedEvents (copy), UnifiedEventLoggingUtilsModule (copy), CryoModule (copy), UnifiedEventPageStoreModule (copy), FFlagAllowCustomUnifiedEventFilterModule (copy), AXUnifiedEventFilterModule (copy), SendUnifiedEventLogModule (copy), FFlagAXSendUnifiedEventLogWithInstance (copy), FFlagAXUnifiedEventCounters (copy), FFlagAXUnifiedEventStrictPayloads (copy)
	local Level2aSessionTag = SessionService:GetSessionTag("level2a")
	local Attribute = Object:GetAttribute(UnifiedEventLogConstantsModule.SESSION_TAG_NAME)
	
	if not FFlagAXUnifiedEventPageContext and Level2aSessionTag ~= Attribute and not IsRunningInStudioFunction() then return end
	local p3 = p2 or {}
	local JoinResult = {}
	local Attributes = Object:GetAttributes()
	
	if FFlagAXMISEnableMultiShoppingUnifiedEvents then
		JoinResult = UnifiedEventLoggingUtilsModule.getFieldsToSendFromInstanceAttributes(Attributes)
	else
		for i, Attribute1 in Attributes do
			if UnifiedEventLoggingUtilsModule.isUnifiedLoggingAttribute(i) then
				JoinResult[UnifiedEventLoggingUtilsModule.getUnifiedLoggingFieldName(i)] = Attribute1
			end
		end
	end
	if p3.includeScreenSize then
		JoinResult = CryoModule.Dictionary.join(JoinResult, UnifiedEventLoggingUtilsModule.getScreenSize(Object))
	end
	if p3.includeElementSizeAndPosition then
		JoinResult = CryoModule.Dictionary.join(JoinResult, UnifiedEventLoggingUtilsModule.getElementSizeAndPosition(Object))
	end
	local JoinResult1 = CryoModule.Dictionary.join(JoinResult, p1)
	
	if FFlagAXUnifiedEventPageContext then
		JoinResult1 = CryoModule.Dictionary.join(JoinResult1, {
			elementSessionTag = if Attribute == nil or Attribute == "" then UnifiedEventPageStoreModule.UNKNOWN else Attribute
		})
	end
	local FilterPassed = (if FFlagAllowCustomUnifiedEventFilterModule and p3.filter then p3.filter else AXUnifiedEventFilterModule.filter)(JoinResult1)
	SendUnifiedEventLogModule(JoinResult1, if FFlagAXSendUnifiedEventLogWithInstance then Object else nil, if FFlagAXUnifiedEventCounters then {
		filterPassed = FilterPassed,
		skipConformanceCheck = if FFlagAXUnifiedEventStrictPayloads then p3.skipConformanceCheck else nil
	} else nil)
end