-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local ReadSceneOutfitIdFromTextModule = require(script.Parent.readSceneOutfitIdFromText)

return function(p1)
	-- upvalues: ReadSceneOutfitIdFromTextModule (copy)
	local RbxmData = nil
	for _, Value in p1.tracks or {} do
		for _, Value1 in Value.slots or {} do
			local Content = Value1.content
			
			if Content ~= nil and Content.type == "visual" then
				local Content1 = Content.value.content
				
				if Content1 ~= nil and Content1.type == "scene" then
					RbxmData = Content1.value.rbxm_data
					
					if typeof(RbxmData) == "buffer" and buffer.len(RbxmData) > 0 then
						return ReadSceneOutfitIdFromTextModule(buffer.tostring(RbxmData))
					end
				end
			end
		end
	end
	return nil
end