local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local config = {
	isCancelConfirmed = function(p1, p2)
		if p1.startSequenceId == nil then
			local LatestDoneTurnStartSequenceId = p2.latestDoneTurnStartSequenceId
			
			return LatestDoneTurnStartSequenceId ~= nil and (p1.baselineSequenceId or -1) < LatestDoneTurnStartSequenceId
		else
			return p2.cancelledTurnEnded
		end
	end
}

return if require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI) then require(Parent.BuildUI).ChatCore.cancelledTurnResume else config