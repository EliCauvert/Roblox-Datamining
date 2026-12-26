-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local SharedFlagsModule = require(script:FindFirstAncestor("SplitPane").Parent.SharedFlags)
local SplitPaneVariantModule = require(script.Parent.SplitPaneVariant)
local FFlagEnableSplitPane = SharedFlagsModule.FFlagEnableSplitPane
local FFlagEnableSplitPaneAvatarOverlay = SharedFlagsModule.FFlagEnableSplitPaneAvatarOverlay
local FFlagSplitPaneEducationalTour = SharedFlagsModule.FFlagSplitPaneEducationalTour

return function()
	-- upvalues: FFlagEnableSplitPane (copy), FFlagEnableSplitPaneAvatarOverlay (copy), FFlagSplitPaneEducationalTour (copy), SplitPaneVariantModule (copy)
	return FFlagEnableSplitPane and (FFlagEnableSplitPaneAvatarOverlay and (FFlagSplitPaneEducationalTour and SplitPaneVariantModule.isEducationModalEnabled()))
end