-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local MemStorageService = game:GetService("MemStorageService")

return function(Key, Callback: () -> ())
	-- upvalues: MemStorageService (copy)
	if Callback == nil then return end
	if not MemStorageService:HasItem(Key) then
		MemStorageService:SetItem(Key, "true")
		Callback()
	end
end