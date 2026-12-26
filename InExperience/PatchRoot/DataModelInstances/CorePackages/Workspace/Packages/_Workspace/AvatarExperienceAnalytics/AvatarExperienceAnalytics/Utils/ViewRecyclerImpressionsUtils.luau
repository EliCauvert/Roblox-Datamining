-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local function findRowRoot(Parent, Ancestor)
	local Parent1 = Parent
	while Parent1 ~= nil and Parent1 ~= Ancestor do
		if Parent1:GetAttribute("RecycledFeedRowKey") ~= nil then
			return Parent1
		end
		Parent1 = Parent1.Parent
	end
	return nil
end

return {
	ROW_KEY_ATTRIBUTE = "RecycledFeedRowKey",
	isInHiddenRow = function(p1, Ancestor): boolean
		-- upvalues: findRowRoot (copy)
		local RowRoot = findRowRoot(p1, Ancestor)
		
		if RowRoot == nil or Ancestor ~= nil and not RowRoot:IsDescendantOf(Ancestor) then
			return false
		end
		local Parent = RowRoot.Parent
		while Parent ~= nil and Parent ~= Ancestor do
			if Parent:IsA("GuiObject") and not Parent.Visible then
				return true
			end
			Parent = Parent.Parent
		end
		return false
	end,
	getRowRelativeName = function(Parent): string?
		local List = {}
		local Parent1 = Parent
		local RecycledFeedRowKeyAttribute = nil
		while Parent1 ~= nil do
			RecycledFeedRowKeyAttribute = Parent1:GetAttribute("RecycledFeedRowKey")
			
			if RecycledFeedRowKeyAttribute ~= nil then
				return "row|" .. tostring(RecycledFeedRowKeyAttribute) .. "|" .. table.concat(List, ".")
			end
			table.insert(List, 1, Parent1.Name)
			Parent1 = Parent1.Parent
		end
		return nil
	end
}