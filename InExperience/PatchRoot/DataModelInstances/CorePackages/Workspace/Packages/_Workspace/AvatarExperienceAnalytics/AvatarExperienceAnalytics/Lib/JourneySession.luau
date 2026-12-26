-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local Data = {
	now = os.time,
	getUserId = function()
		-- upvalues: Players (copy)
		local LocalPlayer = Players.LocalPlayer
		
		return if LocalPlayer then LocalPlayer.UserId else 0
	end,
	timeoutSeconds = game:DefineFastInt("AXJourneySessionTimeoutMinutes", 30) * 60
}
local Guid = ""
local A = 0
local B = 0

return {
	createJourneySession = function(p1)
		-- upvalues: HttpService (copy)
		local Guid = ""
		local UserId = 0
		local v1 = 0
		
		return {
			get = function()
				-- upvalues: p1 (copy), Guid (ref), UserId (ref), v1 (ref), HttpService (upval)
				local NowResult = p1.now()
				local UserId1 = p1.getUserId()
				
				if Guid == "" or UserId1 ~= UserId or p1.timeoutSeconds < NowResult - v1 then
					Guid = HttpService:GenerateGUID(false)
					UserId = UserId1
				end
				v1 = NowResult
				
				return Guid
			end
		}
	end,
	get = ({
		get = function()
			-- upvalues: Data (copy), Guid (ref), A (ref), B (ref), HttpService (copy)
			local NowResult = Data.now()
			local UserId1 = Data.getUserId()
			
			if Guid == "" or UserId1 ~= A or Data.timeoutSeconds < NowResult - B then
				Guid = HttpService:GenerateGUID(false)
				A = UserId1
			end
			B = NowResult
			
			return Guid
		end
	}).get
}