-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.6ms ]]

local RunService = game:GetService("RunService")
local IXPService = game:GetService("IXPService")
local RoactModule = require(script.Parent.Roact)
local TModule = require(script.Parent.t)
local CryoModule = require(script.Parent.Cryo)
local ExperimentContextModule = require(script.ExperimentContext)
local IxpServiceProp = require(script.Symbol).named("IxpServiceProp")

local function connect(Str, Str1, Str2, Str3, Str4)
	-- upvalues: TModule (copy), RoactModule (copy), IxpServiceProp (copy), CryoModule (copy), ExperimentContextModule (copy)
	assert(TModule.string(Str))
	assert(TModule.string(Str1))
	assert(TModule.string(Str2))
	assert(TModule.string(Str3))
	assert(TModule.string(Str4))
	
	return function(p1, Callback, p2: boolean)
		-- upvalues: RoactModule (upval), IxpServiceProp (upval), Str2 (copy), Str4 (copy), Str3 (copy), Str1 (copy), CryoModule (upval), Str (copy), ExperimentContextModule (upval)
		if p2 == nil then
			p2 = true
		end
		local Traceback = debug.traceback()
		assert(type(p1) == "table", "connect expects layerNames to be a list of layers")
		assert(type(Callback) == "function", "connect expects mapLayersToProps to be a function")
		
		return function(p3)
			-- upvalues: Traceback (copy), RoactModule (upval), IxpServiceProp (upval), p1 (copy), Str2 (upval), p2 (ref), Str4 (upval), Str3 (upval), Str1 (upval), CryoModule (upval), Callback (copy), Str (upval), ExperimentContextModule (upval)
			if p3 == nil then
				error(string.format("connect returns a function that must be passed a component.\n Check the connection at:\n %s", Traceback), 2)
			end
			local ExtendResult = RoactModule.PureComponent:extend((("AppExperiment(%s)"):format((tostring(p3)))))
			
			function ExtendResult.init(p4)
				-- upvalues: IxpServiceProp (upval), p1 (upval), Str2 (upval), p2 (upval), Str4 (upval), Str3 (upval), Str1 (upval)
				p4.onLoadingStatusChangeConnection = nil
				p4.state = {
					layerToVariables = {},
					layerLoadingStatus = Enum.IXPLoadingStatus.None
				}
				
				function p4.updateStateLayerData(LayerLoadingStatus)
					-- upvalues: p4 (copy), IxpServiceProp (upval), p1 (upval), Str2 (upval)
					local Property = p4.props[IxpServiceProp]
					
					if Property ~= nil then
						local LayerToVariables = {}
						
						for _, Value in ipairs(p1) do
							LayerToVariables[Value] = Property[Str2](Property, Value)
						end
						p4:setState({
							layerToVariables = LayerToVariables,
							layerLoadingStatus = LayerLoadingStatus
						})
					end
				end
				
				function p4.logAllLayersExposure(LayerLoadingStatus)
					-- upvalues: p4 (copy), IxpServiceProp (upval), p2 (upval), p1 (upval), Str4 (upval), Str3 (upval)
					local Property = p4.props[IxpServiceProp]
					
					if Property ~= nil and LayerLoadingStatus == Enum.IXPLoadingStatus.Initialized and p2 then
						for _, Value in ipairs(p1) do
							if Property[Str4](Property, Value) == Enum.IXPLoadingStatus.Initialized then
								Property[Str3](Property, Value)
							end
						end
					end
				end
				
				local Property = p4.props[IxpServiceProp]
				
				if Property ~= nil then
					p4.updateStateLayerData((Property[Str1](Property)))
				end
			end
			
			function ExtendResult.render(p5)
				-- upvalues: CryoModule (upval), IxpServiceProp (upval), Callback (upval), RoactModule (upval), p3 (copy)
				local JoinResult = CryoModule.Dictionary.join(p5.props, { [IxpServiceProp] = CryoModule.None })
				
				return RoactModule.createElement(p3, (CryoModule.Dictionary.join(JoinResult, (Callback(p5.state.layerToVariables, JoinResult)))))
			end
			
			function ExtendResult.didMount(p5)
				-- upvalues: IxpServiceProp (upval), Str (upval), Str1 (upval), Str2 (upval)
				local Property = p5.props[IxpServiceProp]
				
				if Property ~= nil then
					p5.onLoadingStatusChangeConnection = Property[Str]:Connect(function(_)
						-- upvalues: Property (copy), Str1 (upval), p5 (copy), Str2 (upval)
						local LayerLoadingStatus = Property[Str1](Property)
						
						if p5.state.layerLoadingStatus ~= LayerLoadingStatus then
							p5.updateStateLayerData(LayerLoadingStatus, Str2)
							p5.logAllLayersExposure(LayerLoadingStatus)
						end
					end)
					local LayerLoadingStatus = Property[Str1](Property)
					
					if p5.state.layerLoadingStatus ~= LayerLoadingStatus then
						p5.updateStateLayerData(LayerLoadingStatus, Str2)
					end
					p5.logAllLayersExposure(LayerLoadingStatus)
				end
			end
			
			function ExtendResult.willUnmount(p5)
				if p5.onLoadingStatusChangeConnection ~= nil then
					p5.onLoadingStatusChangeConnection:Disconnect()
				end
			end
			
			return function(p5)
				-- upvalues: RoactModule (upval), ExperimentContextModule (upval), IxpServiceProp (upval), CryoModule (upval), ExtendResult (copy)
				return RoactModule.createElement(ExperimentContextModule.Consumer, {
					render = function(p6)
						-- upvalues: p5 (copy), IxpServiceProp (upval), CryoModule (upval), RoactModule (upval), ExtendResult (upval)
						assert(p5[IxpServiceProp] == nil, "Symbol 'IxpServiceProp' should never exist in the incoming props.")
						local JoinResult = CryoModule.Dictionary.join(p5, { [IxpServiceProp] = p6 })
						
						return RoactModule.createElement(ExtendResult, JoinResult)
					end
				})
			end
		end
	end
end

return {
	Provider = ExperimentContextModule.Provider,
	Consumer = ExperimentContextModule.Consumer,
	Context = ExperimentContextModule,
	registerUserLayers = function(List)
		-- upvalues: TModule (copy), IXPService (copy), RunService (copy)
		assert(TModule.table(List))
		
		if IXPService ~= nil then
			if RunService:IsStudio() then
				IXPService:ClearUserLayers()
			end
			local List1 = {}
			
			for _, Value in pairs(List) do
				table.insert(List1, Value)
			end
			IXPService:RegisterUserLayers(List1)
		end
	end,
	initializeUserLayers = function(UserId)
		-- upvalues: IXPService (copy)
		if IXPService ~= nil then
			IXPService:InitializeUserLayers(UserId)
		end
	end,
	clearUserLayers = function()
		-- upvalues: IXPService (copy)
		if IXPService ~= nil then
			IXPService:ClearUserLayers()
		end
	end,
	useBrowserTrackerExperiment = require(script.useBrowserTrackerExperiment),
	useUserExperiment = require(script.useUserExperiment),
	useIXPService = require(script.useIXPService),
	connectBrowserTrackerLayer = connect("OnBrowserTrackerLayerLoadingStatusChanged", "GetBrowserTrackerLayerLoadingStatus", "GetBrowserTrackerLayerVariables", "LogBrowserTrackerLayerExposure", "GetBrowserTrackerStatusForLayer"),
	connectUserLayer = connect("OnUserLayerLoadingStatusChanged", "GetUserLayerLoadingStatus", "GetUserLayerVariables", "LogUserLayerExposure", "GetUserStatusForLayer"),
	MockIXPService = require(script.MockIXPService)
}