-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Foundation = script:FindFirstAncestor("Foundation")
local DialogSizeModule = require(Foundation.Enums.DialogSize)
local _ = require(Foundation.Providers.Style.Tokens)
local DialogSizes = require(script.Parent.useDialogVariants).DIALOG_SIZES

return function(p1, Large, p2)
	-- upvalues: DialogSizeModule (copy), DialogSizes (copy)
	local ScaledEntry = ({
		[DialogSizeModule.Small] = p2.Padding.Large,
		[DialogSizeModule.Medium] = p2.Padding.XLarge,
		[DialogSizeModule.Large] = p2.Padding.XLarge
	})[Large] * 2
	local Scale = p2.Config.UI.Scale
	
	return if p1 <= DialogSizes[DialogSizeModule.Medium] * Scale + ScaledEntry and Large ~= DialogSizeModule.Small then DialogSizeModule.Small elseif p1 <= DialogSizes[DialogSizeModule.Large] * Scale + ScaledEntry and Large == DialogSizeModule.Large then DialogSizeModule.Medium else Large
end