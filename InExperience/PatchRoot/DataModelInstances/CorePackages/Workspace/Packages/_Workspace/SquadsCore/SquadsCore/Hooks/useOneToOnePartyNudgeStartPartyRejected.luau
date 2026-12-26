-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SquadsCore = script:FindFirstAncestor("SquadsCore")
local Parent = SquadsCore.Parent
local Players = game:GetService("Players")
local ConstantsModule = require(SquadsCore.Common.Constants)
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local FFlagEnablePartyNudgeAfterJoin = require(Parent.SharedFlags).FFlagEnablePartyNudgeAfterJoin

return function(Callback)
	-- upvalues: FFlagEnablePartyNudgeAfterJoin (copy), RealtimeDeliveryModule (copy), ConstantsModule (copy), Players (copy)
	if FFlagEnablePartyNudgeAfterJoin then
		RealtimeDeliveryModule.useRealtimeNamespace(ConstantsModule.PARTY_NUDGE_RTN_NAMESPACE, function(p1)
			-- upvalues: Players (upval), ConstantsModule (upval), Callback (copy)
			if Players.LocalPlayer and p1.nudgeType == ConstantsModule.ONE_TO_ONE_NUDGE_IN_EXPERIENCE_TYPE and p1.inviteeId == Players.LocalPlayer.UserId and p1.status == ConstantsModule.START_PARTY_REJECTED_STATUS then
				Callback(p1)
			end
		end, { Callback })
	end
end