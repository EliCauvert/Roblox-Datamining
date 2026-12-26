-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local _ = require(Parent.SduiCompat)

local function normalizeAvatars(Avatars)
	if typeof(Avatars) ~= "table" then
		return nil
	end
	local List = {}
	
	for _, Avatar in Avatars do
		if typeof(Avatar) == "table" then
			local Number: number? = tonumber(Avatar.userId)
			
			if Number then
				table.insert(List, { userId = Number, userPresence = Avatar.userPresence })
			end
		else
			local Number1: number? = tonumber(Avatar)
			
			if Number1 then
				table.insert(List, { userId = Number1 })
			end
		end
	end
	return List
end

return ReactModule.memo(function(p1)
	-- upvalues: normalizeAvatars (copy), ReactModule (copy), FoundationModule (copy)
	local NormalizeAvatarsResult = normalizeAvatars(p1.avatars)
	
	if NormalizeAvatarsResult then
		return ReactModule.createElement(FoundationModule.AvatarGroup, {
			LayoutOrder = p1.layoutOrder,
			Visible = p1.visible,
			ZIndex = p1.zIndex,
			avatars = NormalizeAvatarsResult,
			backplateStyle = p1.backplateStyle,
			max = p1.max,
			size = p1.size,
			testId = p1.testId,
			type = p1.type
		})
	else
		return nil
	end
end)