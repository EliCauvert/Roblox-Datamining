-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local CryoModule = require(script:FindFirstAncestor("AppChat").Parent.Cryo)

return {
	init = function()
		-- upvalues: CryoModule (copy)
		local function generate(Id)
			return {
				presenceImage = "",
				alias = "(alias)",
				id = Id,
				title = string.format("default dog chat no. %d", Id),
				thumbnails = { "rbxassetid://2610133241" },
				messages = {
					keys = { "messageId" },
					values = {
						messageId = { content = "a message placeholder 🎷🐛" }
					}
				},
				shortRelativeTime = "now+" .. Id
			}
		end
		
		local List = {}
		
		for i = 0, 200 do
			table.insert(List, (generate(i)))
		end
		return {
			getItemList = function()
				-- upvalues: List (copy)
				return List
			end,
			loadNext = function(p1)
				-- upvalues: CryoModule (upval), generate (copy)
				return CryoModule.List.join(p1, { (generate(p1[#p1].id + 1)) })
			end,
			loadPrevious = function(Entry)
				-- upvalues: CryoModule (upval), generate (copy)
				return CryoModule.List.join({ (generate(Entry[1].id - 1)) }, Entry)
			end
		}
	end
}