-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local PerformFetch = require(game:GetService("CorePackages").Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local ThunkModule = require(Parent.Thunk)
local NetworkModule = require(Parent.Services.Network)
local SetCollectibleResellableInstancesModule = require(Parent.Actions.SetCollectibleResellableInstances)
local CreateInspectAndBuyKeyMapperModule = require(Parent.createInspectAndBuyKeyMapper)
local SendCounterModule = require(Parent.Thunks.SendCounter)
local ConstantsModule = require(Parent.Constants)
local List = { NetworkModule }
local GetCollectibleResellableInstances = CreateInspectAndBuyKeyMapperModule("getCollectibleResellableInstances")

return function(p1, p2)
	-- upvalues: ThunkModule (copy), List (copy), NetworkModule (copy), GetCollectibleResellableInstances (copy), PerformFetch (copy), SetCollectibleResellableInstancesModule (copy), SendCounterModule (copy), ConstantsModule (copy)
	return ThunkModule.new(script.Name, List, function(p3, p4)
		-- upvalues: NetworkModule (upval), GetCollectibleResellableInstances (upval), p1 (copy), p2 (copy), PerformFetch (upval), SetCollectibleResellableInstancesModule (upval), SendCounterModule (upval), ConstantsModule (upval)
		local v1 = p4[NetworkModule]
		
		return PerformFetch.Single(GetCollectibleResellableInstances(p3:getState().storeId, p1, p2), function()
			-- upvalues: v1 (copy), p1 (upval), p2 (upval), p3 (copy), SetCollectibleResellableInstancesModule (upval), SendCounterModule (upval), ConstantsModule (upval)
			return v1.getCollectibleResellableInstances(p1, p2):andThen(function(Result)
				-- upvalues: p3 (upval), SetCollectibleResellableInstancesModule (upval), p1 (upval), SendCounterModule (upval), ConstantsModule (upval)
				local ItemInstances = Result and Result.itemInstances
				
				if ItemInstances then
					p3:dispatch(SetCollectibleResellableInstancesModule(p1, ItemInstances))
				end
				if ItemInstances then
					p3:dispatch(SendCounterModule(ConstantsModule.Counters.GetCollectibleResellableInstances .. ConstantsModule.CounterSuffix.RequestSucceeded))
				else
					p3:dispatch(SendCounterModule(ConstantsModule.Counters.GetCollectibleResellableInstancesRequestSucceededWithoutResult))
				end
			end, function(_)
				-- upvalues: p3 (upval), SendCounterModule (upval), ConstantsModule (upval)
				p3:dispatch(SendCounterModule(ConstantsModule.Counters.GetCollectibleResellableInstances .. ConstantsModule.CounterSuffix.RequestRejected))
			end)
		end)(p3):catch(function(_)
			-- upvalues: p3 (copy), SendCounterModule (upval), ConstantsModule (upval)
			p3:dispatch(SendCounterModule(ConstantsModule.Counters.GetCollectibleResellableInstances .. ConstantsModule.CounterSuffix.RequestFailed))
		end)
	end)
end