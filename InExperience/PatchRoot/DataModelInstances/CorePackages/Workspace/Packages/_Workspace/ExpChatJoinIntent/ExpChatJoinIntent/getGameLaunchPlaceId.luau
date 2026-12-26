-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Patterns = {
	"^roblox://placeid=",
	"^robloxmobile://placeid=",
	"^roblox://experiences/start%?",
	"^robloxmobile://experiences/start%?"
}
local List = { "roblox.com", "robloxlabs.com" }

local function isRobloxWebHost(Text: string): boolean
	-- upvalues: List (copy)
	for _, Value in List do
		if Text == Value or string.sub(Text, -(#Value + 1)) == "." .. Value then
			return true
		end
	end
	return false
end

local function isGameLaunchUrl(Text: string)
	-- upvalues: Patterns (copy), isRobloxWebHost (copy)
	for _, Pattern in Patterns do
		if string.find(Text, Pattern) then
			return true
		end
	end
	local Match: string? = string.match(Text, "^https?://([^/]+)/games/start%?")
	
	return Match ~= nil and isRobloxWebHost(Match)
end

return function(Text: string)
	-- upvalues: isGameLaunchUrl (copy)
	local Lowered = string.lower(Text)
	
	if isGameLaunchUrl(Lowered) then
		local Match: string? = string.match(Lowered, "[/?&]placeid=(%d+)")
		
		return if Match then tonumber(Match) else nil
	else
		return nil
	end
end