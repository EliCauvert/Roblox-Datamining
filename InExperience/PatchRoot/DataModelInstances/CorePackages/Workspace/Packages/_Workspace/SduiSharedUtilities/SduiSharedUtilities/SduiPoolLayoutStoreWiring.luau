-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local ReactModule = require(Parent.React)
local CollectionViewsModule = require(Parent.CollectionViews)
local SduiPoolStore = require(Parent.SduiCoreSystem).SduiPoolStore

return function(p1)
	-- upvalues: ReactModule (copy), CollectionViewsModule (copy), SduiPoolStore (copy)
	local UseContextResult = ReactModule.useContext(CollectionViewsModule.CollectionLayoutStoreContext)
	ReactModule.useEffect(function()
		-- upvalues: UseContextResult (copy), SduiPoolStore (upval), p1 (copy)
		if UseContextResult == nil then return end
		local SduiPoolStore1 = SduiPoolStore.getSduiPoolStore(p1.configKey)
		SduiPoolStore1.setLayoutStore(UseContextResult)
		
		return function()
			-- upvalues: SduiPoolStore1 (copy)
			SduiPoolStore1.setLayoutStore(nil)
		end
	end, { p1.configKey, UseContextResult })
	
	return nil
end