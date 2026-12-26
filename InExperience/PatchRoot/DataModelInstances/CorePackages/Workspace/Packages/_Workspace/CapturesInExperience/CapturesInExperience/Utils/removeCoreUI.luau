-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local CoreGui = game:GetService("CoreGui")
local ConstantsModule = require(script.Parent.Parent.Constants)
local CapturesRecursiveCoreUIRemoval = game:DefineFastFlag("CapturesRecursiveCoreUIRemoval", false)

return function()
	-- upvalues: ConstantsModule (copy), CapturesRecursiveCoreUIRemoval (copy), CoreGui (copy)
	local List = {}
	
	local function shouldRemoveUI(Object): boolean --[[ Line: 11 | Recovered 3 calls inlined by the compiler ]]
		-- upvalues: ConstantsModule (upval)
		return if Object:IsA("LayerCollector") then not Object:IsA("BillboardGui") and (if Object.Enabled then Object.Name ~= ConstantsModule.OverlayName else false) else false
	end
	
	if CapturesRecursiveCoreUIRemoval then
		local function searchInstance(Object)
			-- upvalues: ConstantsModule (upval), List (copy), searchInstance (copy), shouldRemoveUI (copy)
			if Object:IsA("Folder") or Object:IsA("CoreGui") then
				for _, Child in Object:GetChildren() do
					searchInstance(Child)
				end
			elseif shouldRemoveUI(Object) then
				Object.Enabled = false
				table.insert(List, Object)
			end
		end
		
		searchInstance(CoreGui)
	else
		for _, Child in CoreGui:GetChildren() do
			if Child:IsA("Folder") then
				for _, Child1 in Child:GetChildren() do
					if shouldRemoveUI(Child1) then
						Child1.Enabled = false
						table.insert(List, Child1)
					end
				end
			end
			if shouldRemoveUI(Child) then
				Child.Enabled = false
				table.insert(List, Child)
			end
		end
	end
	return function()
		-- upvalues: List (copy)
		for _, Value in List do
			Value.Enabled = true
		end
	end
end