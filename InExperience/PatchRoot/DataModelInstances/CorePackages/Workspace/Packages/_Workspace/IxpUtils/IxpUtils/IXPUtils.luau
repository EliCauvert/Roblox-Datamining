-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.7ms ]]

local IXPService = game:GetService("IXPService")
local Parent = script.Parent.Parent
local ArgCheckModule = require(Parent.ArgCheck)
local Symbol = require(Parent.AppCommonLib).Symbol
local DashModule = require(Parent.Dash)
local ReactModule = require(Parent.React)
local RoactAppExperimentModule = require(Parent.RoactAppExperiment)
local UseUserExperimentFunction = RoactAppExperimentModule.useUserExperiment
local ExperimentCacheManager = require(Parent.ExperimentCacheManager).ExperimentCacheManager
local FFlagAXLegacyIXPExposureLogging = require(Parent.SharedFlags).FFlagAXLegacyIXPExposureLogging
local AxIxp = require(Parent.AppDebug).LogTree.logger("ax.ixp")
local NoValue = Symbol.named("NO_VALUE")
local IXPService1 = IXPService
local ConnectUserLayerFunction = RoactAppExperimentModule.connectUserLayer
local Default = ExperimentCacheManager.default

local function readLayerVariablesForTest(IxpTest)
	-- upvalues: IXPService1 (ref), Default (ref)
	IxpTest.usedExperimentCacheManager = IxpTest.usedExperimentCacheManager or IXPService1:GetUserStatusForLayer(IxpTest.layer) ~= Enum.IXPLoadingStatus.Initialized
	
	return (if IxpTest.usedExperimentCacheManager then Default:getLayerVariables(IxpTest.layer) else IXPService1:GetUserLayerVariables(IxpTest.layer)) or {}
end

local function mapTestVariable(IxpTest, p1)
	-- upvalues: readLayerVariablesForTest (copy), AxIxp (copy)
	local IxpTest1 = IxpTest.ixpTest
	
	if not p1 then
		p1 = readLayerVariablesForTest(IxpTest1)
	end
	local MapLayerToValueResult = IxpTest.mapLayerToValue(p1, IxpTest1.isEnabledForAll())
	
	if MapLayerToValueResult ~= IxpTest.lastValue then
		AxIxp:info("[Read IXP Variable] {} {} = {}", IxpTest1.name, IxpTest.name, MapLayerToValueResult)
		IxpTest.lastValue = MapLayerToValueResult
	end
	return MapLayerToValueResult
end

local function accessLayer(IxpTest, p1) --[[ Line: 278 | Recovered 2 calls inlined by the compiler ]]
	return if IxpTest.usedExperimentCacheManager then nil else p1[IxpTest.layer]
end

local function doConnectTestVariables(p1, KeysResult, p2)
	-- upvalues: ConnectUserLayerFunction (ref), mapTestVariable (copy), accessLayer (copy)
	return ConnectUserLayerFunction(KeysResult, function(p3)
		-- upvalues: p1 (copy), mapTestVariable (upval), accessLayer (upval)
		local T = {}
		
		for i, Value in p1 do
			local IxpTest = Value.ixpTest
			
			if IxpTest.isEnabled() then
				T[i] = mapTestVariable(Value, accessLayer(IxpTest, p3))
			end
		end
		return T
	end, p2)
end

local function readTestVariableImpl(p3, p4) --[[ Line: 388 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: mapTestVariable (copy)
	local IxpTest = p3.ixpTest
	
	return if IxpTest.isEnabled() then mapTestVariable(p3, if p4 then p4[IxpTest.layer] else nil) else nil
end

local Module = {
	defineIXPTest = function(IxpTest)
		-- upvalues: FFlagAXLegacyIXPExposureLogging (copy), AxIxp (copy), NoValue (copy)
		local IxpTest1 = {
			name = IxpTest.name,
			layer = IxpTest.layer,
			recordExposure = if IxpTest.recordExposure then IxpTest.recordExposure else false,
			logExposureEnabled = if FFlagAXLegacyIXPExposureLogging then IxpTest.logExposureEnabled else nil,
			getIsUserInExperiment = IxpTest.getIsUserInExperiment,
			isEnabled = function()
				-- upvalues: IxpTest (copy)
				return IxpTest.getDependentFlagsEnabled() and (IxpTest.getEnabledFlag() or IxpTest.getEnabledForAllFlag())
			end,
			isEnabledForAll = function()
				-- upvalues: IxpTest (copy)
				return IxpTest.getDependentFlagsEnabled() and IxpTest.getEnabledForAllFlag()
			end
		}
		AxIxp:info("[Define IXP Test] {}, layer: {}, isEnabled: {}, isEnabledForAll: {}", IxpTest1.name, IxpTest1.layer, IxpTest1.isEnabled(), IxpTest1.isEnabledForAll())
		
		for Name, Variable in IxpTest.variables do
			IxpTest1[Name] = {
				name = Name,
				ixpTest = IxpTest1,
				mapLayerToValue = Variable,
				lastValue = NoValue
			}
		end
		return IxpTest1
	end,
	connectTestVariables = function(List)
		-- upvalues: DashModule (copy), doConnectTestVariables (copy)
		local T = {}
		local T1 = {}
		local T2 = {}
		local T3 = {}
		
		for i, Value in List do
			local IxpTest = Value.ixpTest
			
			if IxpTest.recordExposure then
				T1[IxpTest.layer] = true
				T3[i] = Value
			else
				T[IxpTest.layer] = true
				T2[i] = Value
			end
		end
		local List1 = {}
		local KeysResult = DashModule.keys(T)
		
		if #KeysResult > 0 then
			table.sort(KeysResult)
			table.insert(List1, doConnectTestVariables(T2, KeysResult, false))
		end
		local KeysResult1 = DashModule.keys(T1)
		
		if #KeysResult1 > 0 then
			table.sort(KeysResult1)
			table.insert(List1, doConnectTestVariables(T3, KeysResult1, true))
		end
		return DashModule.pipe(table.unpack(List1))
	end,
	useTestVariables = function(...)
		-- upvalues: ArgCheckModule (copy), UseUserExperimentFunction (copy), mapTestVariable (copy), accessLayer (copy)
		local List = { ... }
		local IxpTest = nil
		
		for _, Value in List do
			if IxpTest then
				ArgCheckModule.assert(Value.ixpTest == IxpTest, "All test variables passed to IXPUtils.useTestVariables must belong to same IXP test.")
			else
				IxpTest = Value.ixpTest
			end
		end
		return UseUserExperimentFunction({ IxpTest.layer }, function(p3)
			-- upvalues: IxpTest (ref), List (copy), mapTestVariable (upval), accessLayer (upval)
			local IxpTest1 = IxpTest
			local AccessLayerResult = accessLayer(IxpTest1, p3)
			local T = {}
			
			for i, Value in List do
				if IxpTest.isEnabled() then
					T[i] = mapTestVariable(Value, AccessLayerResult)
				end
			end
			return table.unpack(T)
		end, IxpTest.recordExposure)
	end,
	readTestVariable = function(IxpTest)
		-- upvalues: readLayerVariablesForTest (copy), AxIxp (copy)
		if not IxpTest.ixpTest.isEnabled() then
			return nil
		end
		local v1 = nil
		local IxpTest1 = IxpTest.ixpTest
		v1 = readLayerVariablesForTest(IxpTest1)
		local MapLayerToValueResult = IxpTest.mapLayerToValue(v1, IxpTest1.isEnabledForAll())
		
		if MapLayerToValueResult ~= IxpTest.lastValue then
			AxIxp:info("[Read IXP Variable] {} {} = {}", IxpTest1.name, IxpTest.name, MapLayerToValueResult)
			IxpTest.lastValue = MapLayerToValueResult
		end
		return MapLayerToValueResult
	end,
	getFromLayers = function(p3, p4)
		-- upvalues: mapTestVariable (copy), readTestVariableImpl (copy)
		return readTestVariableImpl(p4, p3)
	end,
	logExposure = function(p3)
		-- upvalues: AxIxp (copy), IXPService1 (ref)
		AxIxp:debug("LogUserLayerExposure: {}", p3.layer)
		IXPService1:LogUserLayerExposure(p3.layer)
	end,
	logLayerExposure = function(LayerName)
		-- upvalues: AxIxp (copy), IXPService1 (ref)
		AxIxp:debug("LogLayerExposure: {}", LayerName)
		IXPService1:LogUserLayerExposure(LayerName)
	end,
	logExperimentExposure = function(IxpTest): boolean
		-- upvalues: AxIxp (copy), readLayerVariablesForTest (copy), IXPService1 (ref)
		AxIxp:debug("LogExperimentExposure: {}", IxpTest.layer)
		
		if IxpTest.isEnabled() and IxpTest.getIsUserInExperiment and IxpTest.getIsUserInExperiment((readLayerVariablesForTest(IxpTest))) then
			IXPService1:LogUserLayerExposure(IxpTest.layer)
			
			return true
		else
			return false
		end
	end
}

function Module.useLogExposureOnce(p3)
	-- upvalues: ReactModule (copy), Module (copy)
	local UseRefResult = ReactModule.useRef(false)
	
	return ReactModule.useCallback(function()
		-- upvalues: UseRefResult (copy), Module (upval), p3 (copy)
		if not UseRefResult.current then
			Module.logExposure(p3)
			UseRefResult.current = true
		end
	end, { p3.layer })
end

function Module.setMocksForTesting(p3, p4, p5)
	-- upvalues: IXPService1 (ref), ConnectUserLayerFunction (ref), Default (ref)
	IXPService1 = p3 or IXPService1
	ConnectUserLayerFunction = p4 or ConnectUserLayerFunction
	Default = p5 or Default
end

function Module.restoreDefaultsAfterTesting()
	-- upvalues: IXPService1 (ref), IXPService (copy), ConnectUserLayerFunction (ref), RoactAppExperimentModule (copy), Default (ref), ExperimentCacheManager (copy)
	IXPService1 = IXPService
	ConnectUserLayerFunction = RoactAppExperimentModule.connectUserLayer
	Default = ExperimentCacheManager.default
end

return Module