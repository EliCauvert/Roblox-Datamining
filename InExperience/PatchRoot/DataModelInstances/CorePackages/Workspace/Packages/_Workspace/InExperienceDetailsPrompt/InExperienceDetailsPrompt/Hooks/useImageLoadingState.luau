-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ContentProvider = game:GetService("ContentProvider")
local ReactModule = require(script:FindFirstAncestor("InExperienceDetailsPrompt").Parent.React)

return function(ContentId)
	-- upvalues: ReactModule (copy), ContentProvider (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(false)
	ReactModule.useEffect(function()
		-- upvalues: ContentId (copy), UseStateResult2 (copy), ContentProvider (upval)
		if not ContentId or ContentId == "" then
			UseStateResult2(false)
			
			return
		end
		if ContentProvider:GetAssetFetchStatus(ContentId) == Enum.AssetFetchStatus.Success then
			UseStateResult2(true)
			
			return
		end
		UseStateResult2(false)
		local Flag = true
		task.spawn(function()
			-- upvalues: ContentProvider (upval), ContentId (upval), Flag (ref), UseStateResult2 (upval)
			ContentProvider:PreloadAsync({ ContentId }, function(ContentId1, AssetFetchStatus)
				-- upvalues: Flag (upval), ContentId (upval), UseStateResult2 (upval)
				if Flag and ContentId1 == ContentId and AssetFetchStatus == Enum.AssetFetchStatus.Success then
					UseStateResult2(true)
				end
			end)
		end)
		
		return function()
			-- upvalues: Flag (ref)
			Flag = false
		end
	end, { ContentId })
	
	return UseStateResult
end