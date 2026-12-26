-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local PromiseModule = require(Parent.Promise)
local Url = require(Parent.Http).Url
local RemoveDuplicatesPlaceMediaAssets = game:DefineFastFlag("RemoveDuplicatesPlaceMediaAssets", false)

return function(Callback, p1)
	-- upvalues: Url (copy), RemoveDuplicatesPlaceMediaAssets (copy), PromiseModule (copy)
	local List = {}
	local T = {}
	
	return Callback(string.format("%sv2/games/%s/media", Url.GAME_URL, p1), "GET"):andThen(function(Result)
		-- upvalues: RemoveDuplicatesPlaceMediaAssets (upval), T (copy), List (copy)
		if Result and Result.responseBody and Result.responseBody.data then
			for _, Entry in ipairs(Result.responseBody.data) do
				if Entry.imageId then
					if RemoveDuplicatesPlaceMediaAssets then
						local Text = tostring(Entry.imageId)
						
						if not T[Text] then
							T[Text] = true
							table.insert(List, Text)
						end
					else
						table.insert(List, (tostring(Entry.imageId)))
					end
				end
			end
		end
	end):finally(function()
		-- upvalues: PromiseModule (upval), List (copy)
		return PromiseModule.resolve(List)
	end)
end