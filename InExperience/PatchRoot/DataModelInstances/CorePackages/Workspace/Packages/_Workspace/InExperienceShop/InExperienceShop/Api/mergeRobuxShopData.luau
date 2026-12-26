-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local RobuxCategoryName = ConstantsModule.ROBUX_CATEGORY_NAME

local function isRobuxNamed(p1): boolean --[[ Line: 12 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: RobuxCategoryName (copy)
	return p1.name == RobuxCategoryName
end

local function findRobux(List)
	-- upvalues: RobuxCategoryName (copy), isRobuxNamed (copy)
	for _, Value in ipairs(List) do
		if isRobuxNamed(Value) then
			return Value
		end
	end
	return nil
end

local function replaceOrRemoveRobux(List, p1)
	-- upvalues: RobuxCategoryName (copy)
	local Buffer = table.create(#List)
	local Flag = false
	
	for _, Value in ipairs(List) do
		if Value.name ~= RobuxCategoryName then
			table.insert(Buffer, Value)
			continue
		end
		if p1 ~= nil then
			table.insert(Buffer, p1)
		end
		Flag = true
	end
	if not Flag and p1 ~= nil then
		table.insert(Buffer, p1)
	end
	return Buffer
end

return function(p2, p3, p4)
	-- upvalues: RobuxCategoryName (copy), replaceOrRemoveRobux (copy), isRobuxNamed (copy)
	local v1 = nil
	
	for _, Section in ipairs(p4.sections) do
		if isRobuxNamed(Section) then
			v1 = Section
			break
		end
	end
	local v2 = nil
	if v1 == nil then
		v2 = nil
	else
		v2 = nil
		
		for _, Category in ipairs(p4.categories) do
			if isRobuxNamed(Category) then
				v2 = Category
				break
			end
		end
	end
	return replaceOrRemoveRobux(p2, v2), (replaceOrRemoveRobux(p3, v1))
end