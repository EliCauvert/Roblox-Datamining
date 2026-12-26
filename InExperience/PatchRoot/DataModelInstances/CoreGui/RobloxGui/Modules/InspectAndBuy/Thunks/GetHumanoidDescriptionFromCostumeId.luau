-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local PerformFetch = require(game:GetService("CorePackages").Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local ThunkModule = require(Parent.Thunk)
local NetworkModule = require(Parent.Services.Network)
local CreateInspectAndBuyKeyMapperModule = require(Parent.createInspectAndBuyKeyMapper)
local SendCounterModule = require(Parent.Thunks.SendCounter)
local ConstantsModule = require(Parent.Constants)
local List = { NetworkModule }
local GetHumanoidDescriptionFromCostumeId = CreateInspectAndBuyKeyMapperModule("getHumanoidDescriptionFromCostumeId")

return function(p1, Callback)
	-- upvalues: ThunkModule (copy), List (copy), NetworkModule (copy), GetHumanoidDescriptionFromCostumeId (copy), PerformFetch (copy), SendCounterModule (copy), ConstantsModule (copy)
	return ThunkModule.new(script.Name, List, function(p2, p3)
		-- upvalues: NetworkModule (upval), GetHumanoidDescriptionFromCostumeId (upval), p1 (copy), PerformFetch (upval), Callback (copy), SendCounterModule (upval), ConstantsModule (upval)
		local v1 = p3[NetworkModule]
		
		return PerformFetch.Single(GetHumanoidDescriptionFromCostumeId(p2:getState().storeId, p1), function()
			-- upvalues: v1 (copy), p1 (upval), Callback (upval), p2 (copy), SendCounterModule (upval), ConstantsModule (upval)
			return v1.getHumanoidDescriptionFromCostumeId(p1):andThen(function(Result)
				-- upvalues: Callback (upval), p2 (upval), SendCounterModule (upval), ConstantsModule (upval)
				Callback(Result)
				p2:dispatch(SendCounterModule(ConstantsModule.Counters.GetHumanoidDescriptionFromCostumeId .. ConstantsModule.CounterSuffix.RequestSucceeded))
			end, function(_)
				-- upvalues: p2 (upval), SendCounterModule (upval), ConstantsModule (upval)
				p2:dispatch(SendCounterModule(ConstantsModule.Counters.GetHumanoidDescriptionFromCostumeId .. ConstantsModule.CounterSuffix.RequestRejected))
			end)
		end)(p2):catch(function(_)
			-- upvalues: p2 (copy), SendCounterModule (upval), ConstantsModule (upval)
			p2:dispatch(SendCounterModule(ConstantsModule.Counters.GetHumanoidDescriptionFromCostumeId .. ConstantsModule.CounterSuffix.RequestFailed))
		end)
	end)
end