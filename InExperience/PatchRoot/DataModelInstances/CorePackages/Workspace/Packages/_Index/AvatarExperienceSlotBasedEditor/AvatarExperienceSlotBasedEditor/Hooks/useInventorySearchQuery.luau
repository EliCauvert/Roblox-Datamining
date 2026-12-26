-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local AvatarExperienceSlotBasedEditor = script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")
local Parent = AvatarExperienceSlotBasedEditor.Parent
local SignalsModule = require(Parent.Signals)
local UseSignalStateFunction = require(Parent.SignalsReact).useSignalState
local UseAvatarEditorStoresModule = require(AvatarExperienceSlotBasedEditor.Context.useAvatarEditorStores)
local Signal = SignalsModule.createSignal("")

return function()
	-- upvalues: UseAvatarEditorStoresModule (copy), UseSignalStateFunction (copy), Signal (copy)
	local InventorySearchStore = UseAvatarEditorStoresModule().inventorySearchStore
	
	return UseSignalStateFunction(if InventorySearchStore then InventorySearchStore.getQuery else Signal)
end