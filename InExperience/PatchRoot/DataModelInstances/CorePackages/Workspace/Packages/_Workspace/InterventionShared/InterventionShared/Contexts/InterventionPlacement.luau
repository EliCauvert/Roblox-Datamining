-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local InterventionShared = script:FindFirstAncestor("InterventionShared")
local Parent = InterventionShared.Parent
local ConstantsModule = require(InterventionShared.Utils.Constants)

return (require(Parent.React).createContext(ConstantsModule.InterventionPlacementType.Unknown))