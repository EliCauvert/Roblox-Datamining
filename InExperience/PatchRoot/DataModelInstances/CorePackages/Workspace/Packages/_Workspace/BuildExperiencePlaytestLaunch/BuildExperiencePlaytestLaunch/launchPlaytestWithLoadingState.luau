-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local FFlagLuaAppPlayButtonShowedMaturityRating = require(BuildExperiencePlaytestLaunch.Parent.SharedFlags).FFlagLuaAppPlayButtonShowedMaturityRating
local GetPlaytestLoadingStoreModule = require(BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore)
local PlaytestExperienceModule = require(script.Parent.playtestExperience)
local ReleaseAnyFocusModule = require(script.Parent.releaseAnyFocus)

return function(p1, p2, IsTeamTest, Callback, IsEarlyTesting, p3): boolean
	-- upvalues: GetPlaytestLoadingStoreModule (copy), ReleaseAnyFocusModule (copy), PlaytestExperienceModule (copy), FFlagLuaAppPlayButtonShowedMaturityRating (copy)
	local PlaytestLoadingStoreModule = GetPlaytestLoadingStoreModule()
	
	if PlaytestLoadingStoreModule.getIsPlaytestLoadingForPlaceId(p1)() then
		return false
	else
		PlaytestLoadingStoreModule.setPlaytestStatusForPlaceId(p1, "Loading")
		task.defer(function()
			-- upvalues: ReleaseAnyFocusModule (upval), PlaytestExperienceModule (upval), p1 (copy), p2 (copy), IsTeamTest (copy), IsEarlyTesting (copy), FFlagLuaAppPlayButtonShowedMaturityRating (upval), p3 (copy), PlaytestLoadingStoreModule (copy), Callback (copy)
			local Traceback = nil
			local v1 = "experience_launch"
			
			if not xpcall(function()
				-- upvalues: ReleaseAnyFocusModule (upval), v1 (ref), PlaytestExperienceModule (upval), p1 (upval), p2 (upval), IsTeamTest (upval), IsEarlyTesting (upval), FFlagLuaAppPlayButtonShowedMaturityRating (upval), p3 (upval), PlaytestLoadingStoreModule (upval), Callback (upval)
				ReleaseAnyFocusModule()
				v1 = PlaytestExperienceModule(p1, p2, {
					isTeamTest = IsTeamTest,
					isEarlyTesting = IsEarlyTesting,
					showedMaturityRating = if FFlagLuaAppPlayButtonShowedMaturityRating then p3 else nil,
					onTeleportFailed = function()
						-- upvalues: PlaytestLoadingStoreModule (upval), p1 (upval), Callback (upval)
						PlaytestLoadingStoreModule.setPlaytestStatusForPlaceId(p1, "Idle")
						
						if Callback ~= nil then
							Callback()
						end
					end
				})
			end, function(Err)
				-- upvalues: Traceback (ref)
				Traceback = debug.traceback(tostring(Err), 2)
			end) then
				PlaytestLoadingStoreModule.setPlaytestStatusForPlaceId(p1, "Idle")
				
				if Callback ~= nil then
					Callback()
				end
				error(Traceback or "Failed to launch playtest", 0)
			end
			if v1 ~= "teleport_pending" then
				PlaytestLoadingStoreModule.setPlaytestStatusForPlaceId(p1, "Completed")
			end
		end)
		
		return true
	end
end