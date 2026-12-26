-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local _ = require(script:FindFirstAncestor("InExperienceShop").Types)

local function parseRedeemedEndTime(p1)
	if typeof(p1) == "string" then
		return DateTime.fromIsoDate(p1)
	else
		return nil
	end
end

local function clearPass(p1, GamePassId) --[[ Line: 15 | Recovered 1 call inlined by the compiler ]]
	p1.available[GamePassId] = nil
	p1.active[GamePassId] = nil
	p1.redeemed[GamePassId] = nil
end

return function(List)
	-- upvalues: clearPass (copy)
	local Config = { available = {}, active = {}, redeemed = {} }
	
	for _, Value in List do
		if typeof(Value) == "table" and Value.gamePassId ~= nil then
			local Text = tostring(Value.gamePassId)
			local Status = Value.status
			
			if Status == "Available" or Status == "Active" or Status == "Redeemed" then
				clearPass(Config, Text)
				
				if Status == "Available" then
					Config.available[Text] = true
				elseif Status == "Active" then
					Config.active[Text] = true
				else
					local EndTime = Value.endTime
					Config.redeemed[Text] = {
						gamePassId = Text,
						endTime = if typeof(EndTime) == "string" then DateTime.fromIsoDate(EndTime) else nil
					}
				end
			end
		end
	end
	return Config
end