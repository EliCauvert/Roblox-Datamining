-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local RoactAppExperiment = script:FindFirstAncestor("RoactAppExperiment")
local ReactModule = require(RoactAppExperiment.Parent.React)
local UsePreviousModule = require(script.Parent.usePrevious)
local UseIXPServiceModule = require(RoactAppExperiment.useIXPService)

local function getLayerNamesKey(List): string
	local Text = ""
	
	for i, Value in ipairs(List) do
		if i > 1 then
			Text ..= ","
		end
		Text ..= Value
	end
	return Text
end

return function(p1, p2, p3, p4, p5)
	-- upvalues: UseIXPServiceModule (copy), ReactModule (copy), UsePreviousModule (copy)
	return function(List, Callback, Enabled: boolean)
		-- upvalues: UseIXPServiceModule (upval), p3 (copy), p2 (copy), ReactModule (upval), p1 (copy), UsePreviousModule (upval), p5 (copy), p4 (copy)
		if Enabled == nil then
			Enabled = true
		end
		local UseIXPServiceModuleResult = UseIXPServiceModule()
		assert(type(List) == "table", "useExperiment expects layerNames to be a list of layers")
		assert(type(Callback) == "function", "useExperiment expects mapLayers to be a function")
		
		local function getNewLayerToVariables()
			-- upvalues: List (copy), UseIXPServiceModuleResult (copy), p3 (upval)
			local T = {}
			
			for _, Value in ipairs(List) do
				T[Value] = UseIXPServiceModuleResult[p3](UseIXPServiceModuleResult, Value)
				
				if T[Value] and not next(T[Value]) then
					T[Value] = nil
				end
			end
			return T
		end
		
		local function getLoadingStatus()
			-- upvalues: UseIXPServiceModuleResult (copy), p2 (upval)
			return UseIXPServiceModuleResult[p2](UseIXPServiceModuleResult)
		end
		
		local UseStateResult, UseStateResult2 = ReactModule.useState(getNewLayerToVariables)
		local UseStateResult1, UseStateResult2_1 = ReactModule.useState(getLoadingStatus)
		local Text = ""
		
		for i, Value in ipairs(List) do
			if i > 1 then
				Text ..= ","
			end
			Text ..= Value
		end
		ReactModule.useEffect(function()
			-- upvalues: UseIXPServiceModuleResult (copy), p2 (upval), getNewLayerToVariables (copy), UseStateResult2 (copy), UseStateResult2_1 (copy), p1 (upval)
			if UseIXPServiceModuleResult == nil then
				return function() end
			else
				local function updateStateLayerData()
					-- upvalues: UseIXPServiceModuleResult (upval), p2 (upval), getNewLayerToVariables (upval), UseStateResult2 (upval), UseStateResult2_1 (upval)
					local v1 = UseIXPServiceModuleResult[p2](UseIXPServiceModuleResult)
					local NewLayerToVariables = getNewLayerToVariables()
					UseStateResult2(function(p6)
						-- upvalues: NewLayerToVariables (copy)
						return if not next(NewLayerToVariables) == not next(p6) then p6 else NewLayerToVariables
					end)
					UseStateResult2_1(v1)
				end
				
				local Connection = UseIXPServiceModuleResult[p1]:Connect(function(_)
					-- upvalues: UseIXPServiceModuleResult (upval), p2 (upval), getNewLayerToVariables (upval), UseStateResult2 (upval), UseStateResult2_1 (upval)
					local v1 = UseIXPServiceModuleResult[p2](UseIXPServiceModuleResult)
					local NewLayerToVariables = getNewLayerToVariables()
					UseStateResult2(function(p6)
						-- upvalues: NewLayerToVariables (copy)
						return if not next(NewLayerToVariables) == not next(p6) then p6 else NewLayerToVariables
					end)
					UseStateResult2_1(v1)
				end)
				local v1 = UseIXPServiceModuleResult[p2](UseIXPServiceModuleResult)
				local NewLayerToVariables = getNewLayerToVariables()
				UseStateResult2(function(p6)
					-- upvalues: NewLayerToVariables (copy)
					return if not next(NewLayerToVariables) == not next(p6) then p6 else NewLayerToVariables
				end)
				UseStateResult2_1(v1)
				
				return function()
					-- upvalues: Connection (copy)
					if Connection ~= nil then
						Connection:Disconnect()
					end
				end
			end
		end, { UseIXPServiceModuleResult, Text })
		local UsePreviousModuleResult = UsePreviousModule(UseStateResult1) or Enum.IXPLoadingStatus.None
		ReactModule.useEffect(function()
			-- upvalues: Enabled (ref), UseIXPServiceModuleResult (copy), UseStateResult1 (copy), UsePreviousModuleResult (copy), List (copy), p5 (upval), p4 (upval)
			if Enabled and UseIXPServiceModuleResult ~= nil and UseStateResult1 == Enum.IXPLoadingStatus.Initialized and UsePreviousModuleResult ~= Enum.IXPLoadingStatus.Initialized then
				for _, Value in ipairs(List) do
					if UseIXPServiceModuleResult[p5](UseIXPServiceModuleResult, Value) == Enum.IXPLoadingStatus.Initialized then
						UseIXPServiceModuleResult[p4](UseIXPServiceModuleResult, Value)
					end
				end
			end
		end, {
			UseIXPServiceModuleResult,
			Text,
			Enabled,
			UseStateResult1,
			UsePreviousModuleResult
		})
		
		return Callback(UseStateResult)
	end
end