local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

return if require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI) then require(Parent.BuildUI).ChatCore.createAppVisibilityTracker else function(AppLifecycleObserverService)
	local Flag = false
	AppLifecycleObserverService.OnHide:Connect(function()
		-- upvalues: Flag (ref)
		Flag = true
	end)
	AppLifecycleObserverService.OnUnhide:Connect(function()
		-- upvalues: Flag (ref)
		Flag = false
	end)
	
	return function()
		-- upvalues: Flag (ref)
		return Flag
	end
end