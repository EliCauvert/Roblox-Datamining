-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local AvatarEditorService = game:GetService("AvatarEditorService")
local PromiseModule = require(game:GetService("CorePackages").Packages.Promise)

return function(ItemIds)
	-- upvalues: PromiseModule (copy), AvatarEditorService (copy)
	return PromiseModule.new(function(Callback1: (any) -> (), Callback: () -> ())
		-- upvalues: AvatarEditorService (upval), ItemIds (copy)
		local Success, Result = pcall(function()
			-- upvalues: AvatarEditorService (upval), ItemIds (upval)
			return AvatarEditorService:GetBatchItemDetailsAsync(ItemIds, Enum.AvatarItemType.Asset)
		end)
		
		if not Success then
			Callback()
			
			return
		end
		local Names = {}
		
		for _, Value in ipairs(Result) do
			Names[Value.Id] = Value.Name
		end
		Callback1(Names)
	end)
end