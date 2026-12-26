-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local UserInputService = game:GetService("UserInputService")
local List = {}

local function update()
	-- upvalues: List (copy), UserInputService (copy)
	local Item = List[#List]
	
	if Item then
		UserInputService.OverrideMouseIconBehavior = Item[2]
	else
		UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
	end
end

return {
	push = function(p1, p2)
		-- upvalues: List (copy), UserInputService (copy)
		assert(type(p1) == "userdata" or type(p1) == "string", "key")
		assert(typeof(p2) == "EnumItem", "behavior")
		assert(p2.EnumType == Enum.OverrideMouseIconBehavior, "behavior.EnumType")
		
		for i, Value in ipairs(List) do
			if Value[1] == p1 then
				table.remove(List, i)
				break
			end
		end
		table.insert(List, { p1, p2 })
		local Item = List[#List]
		
		if Item then
			UserInputService.OverrideMouseIconBehavior = Item[2]
		else
			UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
		end
	end,
	pop = function(p3)
		-- upvalues: List (copy), UserInputService (copy)
		assert(type(p3) == "userdata" or type(p3) == "string", "key")
		local Index = nil
		
		for i, Value in ipairs(List) do
			if Value[1] == p3 then
				Index = i
				break
			end
		end
		if Index then
			table.remove(List, Index)
		end
		local Item = List[#List]
		
		if Item then
			UserInputService.OverrideMouseIconBehavior = Item[2]
		else
			UserInputService.OverrideMouseIconBehavior = Enum.OverrideMouseIconBehavior.None
		end
	end
}