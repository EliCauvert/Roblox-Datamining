-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

return function(p1)
	return {
		appsflyer = function(p2)
			-- upvalues: p1 (copy)
			return p1.fromString("appsflyer:Ebh5?pid=share&is_retargeting=true&af_dp={mobileUrl}&af_web_dp={webUrl}")({
				mobileUrl = p1.fromString("mobilenav:event_details?eventid={eventId}")(p2),
				webUrl = p1.fromString("www:events/{eventId}")(p2)
			})
		end
	}
end