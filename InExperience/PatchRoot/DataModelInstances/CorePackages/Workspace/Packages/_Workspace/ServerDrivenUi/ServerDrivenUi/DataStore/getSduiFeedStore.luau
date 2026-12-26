-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local _ = require(ServerDrivenUi.Parent.RobloxAppEnums)
local _ = require(ServerDrivenUi.DataStore.SduiFeedStoreTypes)
local CreateSduiFeedStoreModule = require(ServerDrivenUi.DataStore.createSduiFeedStore)
local T = {}

return function(Key)
	-- upvalues: T (copy), CreateSduiFeedStoreModule (copy)
	local Entry = T[Key]
	
	if Entry == nil then
		T[Key] = CreateSduiFeedStoreModule()
		Entry = T[Key]
	end
	return Entry
end