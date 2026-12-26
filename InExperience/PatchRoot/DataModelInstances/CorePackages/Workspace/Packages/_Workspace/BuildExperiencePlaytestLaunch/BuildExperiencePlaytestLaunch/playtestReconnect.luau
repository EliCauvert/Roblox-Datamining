-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local BuildModeLaunchModule = require(script.Parent.BuildModeLaunch)
local PlaytestRejoinModule = require(script.Parent.PlaytestRejoin)
local LeaveExperienceModule = require(script.Parent.leaveExperience)
local TeamCreateUtilsModule = require(script.Parent.teamCreateUtils)

local function isTeamTest(p1): boolean
	local Success, Result = pcall(function()
		-- upvalues: p1 (copy)
		return p1:GetService("RunService"):IsTeamTest()
	end)
	
	return Success and Result == true
end

return {
	getRelaunchPlaceId = function(p1)
		-- upvalues: BuildModeLaunchModule (copy), TeamCreateUtilsModule (copy)
		local p2 = p1 or game
		
		if not BuildModeLaunchModule:hasBuildMode() or TeamCreateUtilsModule.isViewer(p2) then
			return nil
		end
		if p2.PlaceId ~= 0 then
			local Success, Result = pcall(function()
				-- upvalues: p2 (copy)
				return p2:GetService("RunService"):IsTeamTest()
			end)
			
			if Success then
				Success = Result == true
			end
			if Success then
				return p2.PlaceId
			end
		end
		return BuildModeLaunchModule:getTeamTestPlaceId()
	end,
	relaunch = function(p1)
		-- upvalues: PlaytestRejoinModule (copy), LeaveExperienceModule (copy)
		PlaytestRejoinModule.request(p1, "BuildPlaytestReconnect", true)
		LeaveExperienceModule()
	end
}