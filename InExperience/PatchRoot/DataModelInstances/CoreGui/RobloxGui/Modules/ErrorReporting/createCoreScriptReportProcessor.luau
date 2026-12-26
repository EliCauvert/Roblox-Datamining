-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local ContentProvider = game:GetService("ContentProvider")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local function getStaticAttributes()
	-- upvalues: RunService (copy), ContentProvider (copy), UserInputService (copy), HttpService (copy)
	return {
		LocalVersion = RunService:GetRobloxVersion(),
		BaseUrl = ContentProvider.BaseUrl,
		PlaceId = game.PlaceId,
		Platform = UserInputService:GetPlatform().Name,
		UserAgent = HttpService:GetUserAgent(),
		CoreScriptVersion = RunService:GetCoreScriptVersion()
	}
end

return function(p1)
	-- upvalues: getStaticAttributes (copy), Players (copy), RunService (copy)
	local p2 = p1 or getStaticAttributes()
	
	return function(p3)
		-- upvalues: p2 (copy), Players (upval), RunService (upval)
		p3:addAttributes(p2)
		p3:addAttributes({ PlayerCount = #Players:GetPlayers() })
		p3:addAttributes({ RobloxChannel = RunService:GetRobloxClientChannel() })
		
		return p3
	end, p2
end