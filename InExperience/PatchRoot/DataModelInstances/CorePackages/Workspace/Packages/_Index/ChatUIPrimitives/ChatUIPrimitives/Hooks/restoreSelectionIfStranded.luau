-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local function isSelectionOnScreen(SelectedCoreObject) --[[ Line: 8 | Recovered 1 call inlined by the compiler ]]
	if SelectedCoreObject == nil then
		return false
	else
		local Success, Result = pcall(function()
			-- upvalues: SelectedCoreObject (copy)
			return SelectedCoreObject:IsDescendantOf(game)
		end)
		
		return Success and Result
	end
end

return function(p1, SelectedCoreObject)
	-- upvalues: isSelectionOnScreen (copy)
	if SelectedCoreObject == nil then return end
	local SelectedCoreObject1 = p1.SelectedCoreObject
	local IsSelectionOnScreen = isSelectionOnScreen(SelectedCoreObject1)
	if not IsSelectionOnScreen then
		p1.SelectedCoreObject = SelectedCoreObject
	end
end