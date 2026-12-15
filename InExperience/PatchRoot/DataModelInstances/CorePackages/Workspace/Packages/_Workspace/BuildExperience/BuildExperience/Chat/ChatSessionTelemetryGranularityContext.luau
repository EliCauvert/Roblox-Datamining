local BuildExperience = script:FindFirstAncestor("BuildExperience")
local _ = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

return require(BuildExperience.Parent.React).createContext(nil)