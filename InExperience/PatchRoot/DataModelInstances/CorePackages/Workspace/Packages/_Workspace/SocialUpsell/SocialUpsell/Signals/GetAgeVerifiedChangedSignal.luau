-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("SocialUpsell").Parent
local AppCommonLibModule = require(Parent.AppCommonLib)
local RealtimeDeliveryModule = require(Parent.RealtimeDelivery)
local FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace = require(Parent.SharedFlags).FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace
local NewResult = RealtimeDeliveryModule.RobloxEventReceiver.new((game:GetService("NotificationService")))
local Signal = AppCommonLibModule.Signal
local NewResult1 = nil

return function()
	-- upvalues: NewResult1 (ref), Signal (copy), FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace (copy), NewResult (copy)
	if not NewResult1 then
		NewResult1 = Signal.new()
		
		if FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace and #FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace > 0 then
			NewResult:observeEvent(FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace, function(p1)
				-- upvalues: NewResult1 (upval)
				if NewResult1 then
					NewResult1:fire(p1)
				end
			end)
		end
	end
	return NewResult1
end