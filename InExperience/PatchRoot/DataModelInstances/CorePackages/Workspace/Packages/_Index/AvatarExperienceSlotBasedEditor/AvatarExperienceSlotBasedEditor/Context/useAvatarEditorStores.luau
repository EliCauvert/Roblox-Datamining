-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ReactModule = require(script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent.React)
local AvatarEditorStoresModule = require(script.Parent.AvatarEditorStores)
local CreateAvatarEditorStoresModule = require(script.Parent.Parent.Stores.createAvatarEditorStores)

return function()
	-- upvalues: ReactModule (copy), AvatarEditorStoresModule (copy), CreateAvatarEditorStoresModule (copy)
	local UseContextResult = ReactModule.useContext(AvatarEditorStoresModule)
	
	if UseContextResult then
		return UseContextResult
	else
		warn("useAvatarEditorStores was used without an AvatarEditorStores context provider. Providing a temporary default value instead.")
		
		return CreateAvatarEditorStoresModule()
	end
end