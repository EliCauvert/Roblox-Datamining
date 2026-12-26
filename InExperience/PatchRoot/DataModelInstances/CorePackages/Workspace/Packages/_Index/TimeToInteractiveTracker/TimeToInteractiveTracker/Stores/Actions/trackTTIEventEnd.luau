-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.7ms ]]

local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local Parent = TimeToInteractiveTracker.Parent
local NewResult = require(TimeToInteractiveTracker.Logger):new(script.Name)
local _ = require(script.Parent.Parent.types)
local NowModule = require(script.Parent.Parent.Parent.Utils.now)
local SendTTIStatModule = require(TimeToInteractiveTracker.Utils.sendTTIStat)
local SendTTIStatAtFirstFrameModule = require(TimeToInteractiveTracker.Utils.sendTTIStatAtFirstFrame)
local BuildTTIStatArgsModule = require(TimeToInteractiveTracker.Utils.buildTTIStatArgs)
local UtilModule = require(TimeToInteractiveTracker.Utils.Util)
local FFlagLuaAppNavTTIMeasurementV2 = require(Parent.SharedFlags).FFlagLuaAppNavTTIMeasurementV2
local FFlagTTIEventStreamPlaySessionContext = require(Parent.SharedFlags).FFlagTTIEventStreamPlaySessionContext

return function(Callback, p1)
	-- upvalues: FFlagLuaAppNavTTIMeasurementV2 (copy), NewResult (copy), NowModule (copy), FFlagTTIEventStreamPlaySessionContext (copy), UtilModule (copy), SendTTIStatAtFirstFrameModule (copy), SendTTIStatModule (copy), BuildTTIStatArgsModule (copy)
	local function endEvent(StatName, p2, p3)
		-- upvalues: Callback (copy), FFlagLuaAppNavTTIMeasurementV2 (upval), p1 (copy), NewResult (upval), NowModule (upval), FFlagTTIEventStreamPlaySessionContext (upval), UtilModule (upval), SendTTIStatAtFirstFrameModule (upval), SendTTIStatModule (upval), BuildTTIStatArgsModule (upval)
		local v1 = nil
		local Data = nil
		local IsNotSent = false
		local NoP2 = not p2 or p2.cleanupAfterSend == nil or p2.cleanupAfterSend
		local SamplingRateOverride = if p2 then p2.samplingRateOverride else nil
		Callback(function(Tbl)
			-- upvalues: StatName (copy), FFlagLuaAppNavTTIMeasurementV2 (upval), p1 (upval), NewResult (upval), NowModule (upval), IsNotSent (ref), v1 (ref), Data (ref), SamplingRateOverride (copy), FFlagTTIEventStreamPlaySessionContext (upval), p2 (copy), NoP2 (copy), UtilModule (upval)
			local Entry = Tbl[StatName]
			
			if Entry ~= nil then
				if Entry.startTime == nil then
					NewResult:warning(`called before trackStart for eventName={StatName}`)
					
					return Tbl
				end
				local EndTime = NowModule()
				local ScaledEndTime = (EndTime - Entry.startTime) * 1000
				IsNotSent = Entry.sent ~= true
				
				if IsNotSent then
					v1 = EndTime
					Data = {
						statName = StatName,
						startTime = Entry.startTime,
						metaData = Entry.metadata,
						milestones = Entry.milestones,
						samplingRateOverride = SamplingRateOverride,
						playSessionId = if FFlagTTIEventStreamPlaySessionContext and p2 then p2.playSessionId else nil,
						universeId = if FFlagTTIEventStreamPlaySessionContext and p2 then p2.universeId else nil
					}
				end
				local Copy = table.clone(Tbl)
				
				if IsNotSent and NoP2 then
					Copy[StatName] = nil
					
					return Copy
				else
					Copy[StatName] = {
						sent = true,
						startTime = Entry.startTime,
						endTime = EndTime,
						deltaMs = ScaledEndTime,
						metadata = table.clone(Entry.metadata),
						milestones = if Entry.milestones then UtilModule.deepCloneMilestones(Entry.milestones) else nil
					}
					
					return Copy
				end
			elseif FFlagLuaAppNavTTIMeasurementV2 and p1 and p1[StatName] then
				return Tbl
			else
				NewResult:warning(`called before trackStart for eventName={StatName}`)
				
				return Tbl
			end
		end)
		
		if Data == nil or v1 == nil then return end
		if p3 then
			SendTTIStatAtFirstFrameModule(Data, if NoP2 then nil else Callback)
		else
			SendTTIStatModule(BuildTTIStatArgsModule(Data, v1))
		end
	end
	
	return function(StatName, p4)
		-- upvalues: Callback (copy), FFlagLuaAppNavTTIMeasurementV2 (upval), p1 (copy), NewResult (upval), NowModule (upval), FFlagTTIEventStreamPlaySessionContext (upval), UtilModule (upval), SendTTIStatModule (upval), BuildTTIStatArgsModule (upval)
		local v2 = nil
		local Data = nil
		local IsNotSent = false
		local NoP5 = not p4 or p4.cleanupAfterSend == nil or p4.cleanupAfterSend
		local SamplingRateOverride = if p4 then p4.samplingRateOverride else nil
		Callback(function(Tbl)
			-- upvalues: StatName (copy), FFlagLuaAppNavTTIMeasurementV2 (upval), p1 (upval), NewResult (upval), NowModule (upval), IsNotSent (ref), v2 (ref), Data (ref), SamplingRateOverride (copy), FFlagTTIEventStreamPlaySessionContext (upval), p4 (copy), NoP5 (copy), UtilModule (upval)
			local Entry = Tbl[StatName]
			
			if Entry ~= nil then
				if Entry.startTime == nil then
					NewResult:warning(`called before trackStart for eventName={StatName}`)
					
					return Tbl
				end
				local EndTime = NowModule()
				local ScaledEndTime = (EndTime - Entry.startTime) * 1000
				IsNotSent = Entry.sent ~= true
				
				if IsNotSent then
					v2 = EndTime
					Data = {
						statName = StatName,
						startTime = Entry.startTime,
						metaData = Entry.metadata,
						milestones = Entry.milestones,
						samplingRateOverride = SamplingRateOverride,
						playSessionId = if FFlagTTIEventStreamPlaySessionContext and p4 then p4.playSessionId else nil,
						universeId = if FFlagTTIEventStreamPlaySessionContext and p4 then p4.universeId else nil
					}
				end
				local Copy = table.clone(Tbl)
				
				if IsNotSent and NoP5 then
					Copy[StatName] = nil
					
					return Copy
				else
					Copy[StatName] = {
						sent = true,
						startTime = Entry.startTime,
						endTime = EndTime,
						deltaMs = ScaledEndTime,
						metadata = table.clone(Entry.metadata),
						milestones = if Entry.milestones then UtilModule.deepCloneMilestones(Entry.milestones) else nil
					}
					
					return Copy
				end
			elseif FFlagLuaAppNavTTIMeasurementV2 and p1 and p1[StatName] then
				return Tbl
			else
				NewResult:warning(`called before trackStart for eventName={StatName}`)
				
				return Tbl
			end
		end)
		
		if Data ~= nil and v2 ~= nil then
			SendTTIStatModule(BuildTTIStatArgsModule(Data, v2))
		end
	end, function(StatName, p5)
		-- upvalues: Callback (copy), FFlagLuaAppNavTTIMeasurementV2 (upval), p1 (copy), NewResult (upval), NowModule (upval), FFlagTTIEventStreamPlaySessionContext (upval), UtilModule (upval), SendTTIStatAtFirstFrameModule (upval)
		local v3 = nil
		local Data = nil
		local IsNotSent = false
		local NoP7 = not p5 or p5.cleanupAfterSend == nil or p5.cleanupAfterSend
		local SamplingRateOverride = if p5 then p5.samplingRateOverride else nil
		Callback(function(Tbl)
			-- upvalues: StatName (copy), FFlagLuaAppNavTTIMeasurementV2 (upval), p1 (upval), NewResult (upval), NowModule (upval), IsNotSent (ref), v3 (ref), Data (ref), SamplingRateOverride (copy), FFlagTTIEventStreamPlaySessionContext (upval), p5 (copy), NoP7 (copy), UtilModule (upval)
			local Entry = Tbl[StatName]
			
			if Entry ~= nil then
				if Entry.startTime == nil then
					NewResult:warning(`called before trackStart for eventName={StatName}`)
					
					return Tbl
				end
				local EndTime = NowModule()
				local ScaledEndTime = (EndTime - Entry.startTime) * 1000
				IsNotSent = Entry.sent ~= true
				
				if IsNotSent then
					v3 = EndTime
					Data = {
						statName = StatName,
						startTime = Entry.startTime,
						metaData = Entry.metadata,
						milestones = Entry.milestones,
						samplingRateOverride = SamplingRateOverride,
						playSessionId = if FFlagTTIEventStreamPlaySessionContext and p5 then p5.playSessionId else nil,
						universeId = if FFlagTTIEventStreamPlaySessionContext and p5 then p5.universeId else nil
					}
				end
				local Copy = table.clone(Tbl)
				
				if IsNotSent and NoP7 then
					Copy[StatName] = nil
					
					return Copy
				else
					Copy[StatName] = {
						sent = true,
						startTime = Entry.startTime,
						endTime = EndTime,
						deltaMs = ScaledEndTime,
						metadata = table.clone(Entry.metadata),
						milestones = if Entry.milestones then UtilModule.deepCloneMilestones(Entry.milestones) else nil
					}
					
					return Copy
				end
			elseif FFlagLuaAppNavTTIMeasurementV2 and p1 and p1[StatName] then
				return Tbl
			else
				NewResult:warning(`called before trackStart for eventName={StatName}`)
				
				return Tbl
			end
		end)
		
		if Data ~= nil and v3 ~= nil then
			SendTTIStatAtFirstFrameModule(Data, if NoP7 then nil else Callback)
		end
	end
end