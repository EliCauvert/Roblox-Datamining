-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CorePackages = game:GetService("CorePackages")
local FFlagEnableConsoleExpControls = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableConsoleExpControls
local EnabledFunction = require(CorePackages.Workspace.Packages.Chrome).Enabled
local FFlagTopBarDeprecateGamepadNavigationDialogRoduxModule = require(script.Parent.FFlagTopBarDeprecateGamepadNavigationDialogRodux)
local CoreGuiCommonModule = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommonModule.Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommonModule.Flags.FFlagTopBarSignalizeKeepOutAreas
local FFlagTopBarSignalizeScreenSize = CoreGuiCommonModule.Flags.FFlagTopBarSignalizeScreenSize

return game:DefineFastFlag("TopBarDeprecateDisplayOptionsRodux2", false) and (EnabledFunction() and (FFlagEnableConsoleExpControls and (FFlagTopBarDeprecateGamepadNavigationDialogRoduxModule and (FFlagTopBarSignalizeMenuOpen and (FFlagTopBarSignalizeKeepOutAreas and FFlagTopBarSignalizeScreenSize)))))