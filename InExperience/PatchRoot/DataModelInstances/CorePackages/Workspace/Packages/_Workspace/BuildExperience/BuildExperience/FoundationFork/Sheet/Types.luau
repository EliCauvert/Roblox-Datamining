-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local Foundation = game:GetService("CorePackages").Packages._Index.Foundation.Foundation
local Parent = Foundation.Parent
local ConstantsModule = require(Foundation.Constants)
local _ = require(Foundation.Enums.DialogSize)
local _ = require(Parent.React)

return {
	nonSelectable = ConstantsModule.MODAL.DISABLE_SELECTION,
	isolatedSelectionGroup = ConstantsModule.MODAL.TRAP_FOCUS
}