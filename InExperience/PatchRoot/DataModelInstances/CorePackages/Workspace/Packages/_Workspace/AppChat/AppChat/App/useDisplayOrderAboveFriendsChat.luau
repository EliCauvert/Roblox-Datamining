-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local UseIsChatBesideSideSheetModule = require(AppChat.App.useIsChatBesideSideSheet)

return function()
	-- upvalues: UseIsChatBesideSideSheetModule (copy), Parent (copy)
	return if UseIsChatBesideSideSheetModule() then require(Parent.InExperienceSideSheetStore.Constants).FriendsChatOverlayDisplayOrder else nil
end