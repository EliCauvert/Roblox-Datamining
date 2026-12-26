-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local ReactModule = require(Parent.React)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local GetTimeoutStatusStoreModule = require(AvatarExperienceCommon.Stores.TimeoutStatusStore.getTimeoutStatusStore)
local GetTimeoutEndTimeModule = require(AvatarExperienceCommon.Utils.getTimeoutEndTime)

local function getEndTimestampMillis(p1) --[[ Line: 16 | Recovered 1 call inlined by the compiler ]]
	if p1 then
		local Success, Result = pcall(function()
			-- upvalues: p1 (copy)
			return DateTime.fromIsoDate(p1)
		end)
		
		return if Success and Result then Result.UnixTimestampMillis else nil
	else
		return nil
	end
end

return function(): boolean
	-- upvalues: GetTimeoutStatusStoreModule (copy), UseSignalStateFunction (copy), GetTimeoutEndTimeModule (copy), ReactModule (copy), getEndTimestampMillis (copy)
	local UseSignalStateResult = UseSignalStateFunction(GetTimeoutStatusStoreModule().getStatus)
	local TimeoutEndTimeModule = GetTimeoutEndTimeModule(if UseSignalStateResult.details then UseSignalStateResult.details.endDate else nil, if UseSignalStateResult.timeoutAction then UseSignalStateResult.timeoutAction.endTime else nil)
	local EndTimestampMillis = getEndTimestampMillis(TimeoutEndTimeModule)
	local NoEndTimestampMillis: boolean = EndTimestampMillis == nil or DateTime.now().UnixTimestampMillis < EndTimestampMillis
	local UseStateResult, UseStateResult2 = ReactModule.useState(0)
	ReactModule.useEffect(function()
		-- upvalues: NoEndTimestampMillis (copy), EndTimestampMillis (copy), UseStateResult2 (copy)
		if NoEndTimestampMillis and EndTimestampMillis ~= nil then
			local DelayedThread = task.delay((EndTimestampMillis - DateTime.now().UnixTimestampMillis) / 1000, function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(function(A: number): number
					return A + 1
				end)
			end)
			
			return function()
				-- upvalues: DelayedThread (copy)
				task.cancel(DelayedThread)
			end
		else
			return nil
		end
	end, { EndTimestampMillis, NoEndTimestampMillis, UseStateResult })
	
	return NoEndTimestampMillis
end