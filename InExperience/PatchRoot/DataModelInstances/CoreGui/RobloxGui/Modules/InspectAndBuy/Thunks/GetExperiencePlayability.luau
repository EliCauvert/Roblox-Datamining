-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local PerformFetch = require(game:GetService("CorePackages").Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local ThunkModule = require(Parent.Thunk)
local NetworkModule = require(Parent.Services.Network)
local CreateInspectAndBuyKeyMapperModule = require(Parent.createInspectAndBuyKeyMapper)
local ExperienceInfoModule = require(Parent.Models.ExperienceInfo)
local SetExperienceInfoModule = require(Parent.Actions.SetExperienceInfo)
local SendCounterModule = require(Parent.Thunks.SendCounter)
local ConstantsModule = require(Parent.Constants)
local List = { NetworkModule }
local GetExperiencePlayabilityStatus = CreateInspectAndBuyKeyMapperModule("getExperiencePlayabilityStatus")

return function(p1)
	-- upvalues: ThunkModule (copy), List (copy), NetworkModule (copy), GetExperiencePlayabilityStatus (copy), PerformFetch (copy), ExperienceInfoModule (copy), SetExperienceInfoModule (copy), SendCounterModule (copy), ConstantsModule (copy)
	return ThunkModule.new(script.Name, List, function(p2, p3)
		-- upvalues: NetworkModule (upval), GetExperiencePlayabilityStatus (upval), p1 (copy), PerformFetch (upval), ExperienceInfoModule (upval), SetExperienceInfoModule (upval), SendCounterModule (upval), ConstantsModule (upval)
		local v1 = p3[NetworkModule]
		
		return PerformFetch.Single(GetExperiencePlayabilityStatus(p2:getState().storeId, p1), function()
			-- upvalues: v1 (copy), p1 (upval), ExperienceInfoModule (upval), p2 (copy), SetExperienceInfoModule (upval), SendCounterModule (upval), ConstantsModule (upval)
			return v1.getExperiencePlayability(p1):andThen(function(Entry)
				-- upvalues: ExperienceInfoModule (upval), p2 (upval), SetExperienceInfoModule (upval), SendCounterModule (upval), ConstantsModule (upval)
				p2:dispatch(SetExperienceInfoModule((ExperienceInfoModule.fromGetPlayabilityStatus(Entry[1]))))
				p2:dispatch(SendCounterModule(ConstantsModule.Counters.GetExperiencePlayability .. ConstantsModule.CounterSuffix.RequestSucceeded))
			end, function(_)
				-- upvalues: p2 (upval), SendCounterModule (upval), ConstantsModule (upval)
				p2:dispatch(SendCounterModule(ConstantsModule.Counters.GetExperiencePlayability .. ConstantsModule.CounterSuffix.RequestRejected))
			end)
		end)(p2):catch(function(_)
			-- upvalues: p2 (copy), SendCounterModule (upval), ConstantsModule (upval)
			p2:dispatch(SendCounterModule(ConstantsModule.Counters.GetExperiencePlayability .. ConstantsModule.CounterSuffix.RequestFailed))
		end)
	end)
end