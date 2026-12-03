local IsPioneerLaunchFunction = require(script:FindFirstAncestor("InExperienceSideSheetUtils").Parent.PioneerUtils).isPioneerLaunch

return game:DefineFastFlag("EnableSideSheet10", false) or IsPioneerLaunchFunction()