-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local GetFFlagExpChatEnableVoiceReverseNudgeModule = require(script:FindFirstAncestor("ExpChat").Flags.GetFFlagExpChatEnableVoiceReverseNudge)

return function(p1, Scale: number, Text, p2): string
	-- upvalues: GetFFlagExpChatEnableVoiceReverseNudgeModule (copy)
	if p1 == "Connecting" then
		return "icons/controls/voice/" .. Text .. "_0_dark"
	end
	if p1 == "Muted" or p1 == "LOCAL_MUTED" then
		return "icons/controls/voice/" .. Text .. "_off_light"
	end
	if p1 == "Inactive" or p1 == "Connecting" then
		return "icons/controls/voice/" .. Text .. "_0_light"
	end
	local Text1 = nil
	if p1 == "Talking" then
		local ScaledFlooredScale = math.floor(Scale * 5 + 0.5) * 20
		Text1 = "icons/controls/voice/" .. Text .. "_" .. tostring(ScaledFlooredScale) .. "_light"
		
		if GetFFlagExpChatEnableVoiceReverseNudgeModule() then
			return "icons/controls/voice/" .. (if p2 then "red_" else "") .. Text .. "_" .. tostring(ScaledFlooredScale) .. "_light"
		end
	else
		Text1 = "icons/controls/voice/" .. Text .. "_error_light"
	end
	return Text1
end