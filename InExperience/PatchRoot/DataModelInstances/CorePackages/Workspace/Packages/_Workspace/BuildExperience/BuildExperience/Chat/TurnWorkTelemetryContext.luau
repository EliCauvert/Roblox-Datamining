local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local _ = require(BuildExperience.Telemetry.createTurnWorkTelemetry)
local Context = require(Parent.React).createContext(nil)

return if require(BuildExperience.Flags.FFlagBuildExperienceUseBuildUI) then require(Parent.BuildUI).ChatCore.TurnWorkTelemetryContext else Context