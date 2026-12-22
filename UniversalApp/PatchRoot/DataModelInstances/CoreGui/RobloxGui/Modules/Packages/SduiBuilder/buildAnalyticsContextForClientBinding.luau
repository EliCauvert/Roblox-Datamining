local SduiBuilder = script:FindFirstAncestor("SduiBuilder")
local CryoModule = require(SduiBuilder.Parent.Cryo)
local SduiErrorsModule = require(SduiBuilder.SduiErrors)
local AddSduiErrorContextFieldsModule = require(SduiBuilder.addSduiErrorContextFields)
local SduiLoggerModule = require(SduiBuilder.SduiLogger)
local ReadAnalyticsFunction = require(SduiBuilder.SduiInstanceConfig).readAnalytics
local t = {}

local function readBoundFields(p1, p2)
	-- upvalues: ReadAnalyticsFunction (copy)
	local Config = p1.config
	
	if Config ~= nil then
		local Analytics = Config.compiled.analytics
		local Descriptors = if Analytics then Analytics.descriptors else nil
		
		if Descriptors ~= nil then
			for descriptor in Descriptors do
				local Analytics1 = ReadAnalyticsFunction(Config, descriptor, false)
				p2[descriptor] = if Analytics1 then Analytics1.data else nil
			end
		end
	end
	local Pending = p1.pending
	
	if Pending ~= nil then
		for i, value in Pending do
			p2[i] = value(false).data
		end
	end
end

local function getAnalyticsDataSnapshot(p3)
	-- upvalues: t (copy), readBoundFields (copy), AddSduiErrorContextFieldsModule (copy), SduiLoggerModule (copy), SduiErrorsModule (copy), CryoModule (copy)
	local Copy = table.clone(p3.literals or t)
	
	if p3.config ~= nil or p3.pending ~= nil then
		local Success, Result = pcall(readBoundFields, p3, Copy)
		
		if not Success then
			local BuilderConfig = p3.builderConfig
			local config = {
				message = tostring(Result),
				name = BuilderConfig.debugName,
				componentType = p3.componentType,
				parserName = p3.parserName
			}
			AddSduiErrorContextFieldsModule(config, BuilderConfig.errorContext)
			SduiLoggerModule.reportError(SduiErrorsModule.SduiErrorType.FailedToComputeAnalyticsData, config, BuilderConfig.appPage)
		end
	end
	local LocalAnalyticsData = p3.localAnalyticsData
	
	return if LocalAnalyticsData then CryoModule.Dictionary.join(Copy, LocalAnalyticsData) else Copy
end

local config = {
	getAnalyticsDataSnapshot = getAnalyticsDataSnapshot,
	getAncestorAnalyticsDataSnapshot = function(p3)
		-- upvalues: t (copy), CryoModule (copy)
		local Parent = p3.parent
		
		return if Parent then CryoModule.Dictionary.join(Parent.ancestorAnalyticsData or t, Parent.analyticsData or t) else t
	end,
	setLocalAnalyticsData = function(p3, LocalAnalyticsData)
		p3.localAnalyticsData = LocalAnalyticsData
	end,
	getCollectionData = function(p3)
		local Parent = p3.parent
		
		return if Parent and Parent.getCollectionData then Parent:getCollectionData() else nil
	end
}
local config1 = {
	__index = function(p3, p4)
		-- upvalues: getAnalyticsDataSnapshot (copy), t (copy), CryoModule (copy), config (copy)
		if p4 == "analyticsData" then
			return (getAnalyticsDataSnapshot(p3))
		elseif p4 == "ancestorAnalyticsData" then
			local Parent = p3.parent
			
			return if Parent then CryoModule.Dictionary.join(Parent.ancestorAnalyticsData or t, Parent.analyticsData or t) else t
		else
			return config[p4]
		end
	end
}

return function(Literals, Pending, Parent, BuilderConfig, Config)
	-- upvalues: config1 (copy)
	return (setmetatable({
		localAnalyticsData = nil,
		literals = Literals,
		pending = Pending,
		config = Config,
		parent = Parent,
		builderConfig = BuilderConfig,
		componentType = BuilderConfig.currentComponentType,
		parserName = BuilderConfig.currentParserName
	}, config1))
end