-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local IconName = require(script:FindFirstAncestor("SocialCards").Parent.Foundation).Enums.IconName
local CallCardStatusModule = require(script.Parent.CallCardStatus)

local function formatDuration(DurationSeconds: number): string --[[ Line: 36 | Recovered 1 call inlined by the compiler ]]
	return if DurationSeconds >= 60 then `{math.floor(DurationSeconds / 60)} min` else `{DurationSeconds} sec`
end

return function(p1, p2, p3, p4)
	-- upvalues: CallCardStatusModule (copy), IconName (copy), formatDuration (copy)
	local IsStatusMatch: boolean = p1.status == CallCardStatusModule.Ringing or p1.status == CallCardStatusModule.Active
	local PhoneArrowDiagonalUp = if p1.isInitiator then IconName.PhoneArrowDiagonalUp else IconName.PhoneArrowDiagonalDown
	local Title = "Voice call"
	local Description = nil
	local OnActivated = nil
	
	if IsStatusMatch then
		Description = "Ringing"
		OnActivated = if p1.isInitiator then nil else p2
	elseif p1.status == CallCardStatusModule.Ongoing then
		Description = "Ongoing"
		OnActivated = p4
	elseif p1.status == CallCardStatusModule.Answered or p1.status == CallCardStatusModule.Ended then
		if p1.durationSeconds == nil then
			Description = nil
		else
			local DurationSeconds: number = p1.durationSeconds
			Description = formatDuration(DurationSeconds)
		end
		OnActivated = p3
	elseif p1.isInitiator then
		Description = "No answer"
		OnActivated = p3
	else
		Title = "Missed voice call"
		Description = "Tap to call back"
		OnActivated = p3
	end
	return {
		icon = PhoneArrowDiagonalUp,
		title = Title,
		description = Description,
		isRinging = IsStatusMatch,
		onActivated = OnActivated
	}
end