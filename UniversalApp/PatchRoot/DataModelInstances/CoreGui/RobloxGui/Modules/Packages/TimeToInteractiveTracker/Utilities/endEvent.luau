local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local SendTTIStatModule = require(TimeToInteractiveTracker.Utilities.sendTTIStat)
local SendTTIStatAtFirstFrameModule = require(TimeToInteractiveTracker.Utilities.sendTTIStatAtFirstFrame)
local BuildTTIStatArgumentsModule = require(TimeToInteractiveTracker.Utilities.buildTTIStatArguments)
local MilestoneUtilitiesModule = require(TimeToInteractiveTracker.Utilities.MilestoneUtilities)

return function(p1, p2, StatName, p3, p4)
	-- upvalues: MilestoneUtilitiesModule (copy), SendTTIStatAtFirstFrameModule (copy), SendTTIStatModule (copy), BuildTTIStatArgumentsModule (copy)
	local v1 = p1[StatName]
	
	if v1 == nil or v1.startTime == nil then return end
	local StartTime = v1.startTime
	local NoP3 = not p3 or p3.shouldCleanupAfterSend == nil or p3.shouldCleanupAfterSend
	local NowResult = p2.clock.now()
	local ScaledNowResult = (NowResult - StartTime) * 1000
	local IsNotIsSent = v1.isSent ~= true
	local Config = if IsNotIsSent then {
		statName = StatName,
		startTime = StartTime,
		metaData = table.clone(v1.metadata),
		milestones = if v1.milestones then MilestoneUtilitiesModule.deepCloneMilestones(v1.milestones) else nil,
		samplingRateOverride = if p3 then p3.samplingRateOverride else nil,
		playSessionId = if p3 then p3.playSessionId else nil,
		universeId = if p3 then p3.universeId else nil
	} else nil
	
	if IsNotIsSent and NoP3 then
		p1[StatName] = nil
	else
		v1.endTime = NowResult
		v1.deltaMs = ScaledNowResult
		v1.isSent = true
	end
	if Config == nil then return end
	if p4 then
		SendTTIStatAtFirstFrameModule(Config, if NoP3 then nil else function(EndTime, DeltaMs)
			-- upvalues: p1 (copy), StatName (copy), StartTime (copy)
			local v2 = p1[StatName]
			
			if v2 ~= nil and v2.startTime == StartTime and v2.isSent then
				v2.endTime = EndTime
				v2.deltaMs = DeltaMs
				
				return
			end
		end, p2)
		
		return
	else
		SendTTIStatModule(BuildTTIStatArgumentsModule(Config, NowResult))
	end
end