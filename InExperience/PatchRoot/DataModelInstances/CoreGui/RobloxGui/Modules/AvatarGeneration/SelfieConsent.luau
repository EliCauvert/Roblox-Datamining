-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Dialog = require(game:GetService("CorePackages").Workspace.Packages.SelfieConsent).SelfieConsentDialog.createDialog()
Dialog.mountCoreUI(RobloxGui)

return Dialog