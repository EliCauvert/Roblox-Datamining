-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local GuiService = game:GetService("GuiService")
local ReactModule = require(script:FindFirstAncestor("GuiObjectUtils").Parent.React)

local function isGuiObjectSelected(p1): boolean --[[ Line: 12 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: GuiService (copy)
	return p1.current ~= nil and (GuiService.SelectedCoreObject == p1.current or GuiService.SelectedObject == p1.current)
end

return function(p1)
	-- upvalues: ReactModule (copy), GuiService (copy), isGuiObjectSelected (copy)
	local UseStateResult, UseStateResult2 = ReactModule.useState(function(): boolean
		-- upvalues: p1 (copy), GuiService (upval), isGuiObjectSelected (upval)
		return isGuiObjectSelected(p1)
	end)
	ReactModule.useEffect(function()
		-- upvalues: UseStateResult2 (copy), p1 (copy), GuiService (upval), isGuiObjectSelected (upval)
		UseStateResult2(isGuiObjectSelected(p1))
	end, { p1 })
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), UseStateResult2 (copy)
		local List = {}
		local Current = p1.current
		
		if Current then
			table.insert(List, Current.SelectionGained:Connect(function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(true)
			end))
			table.insert(List, Current.SelectionLost:Connect(function()
				-- upvalues: UseStateResult2 (upval)
				UseStateResult2(false)
			end))
		end
		return function()
			-- upvalues: List (copy)
			for _, Connection in ipairs(List) do
				Connection:Disconnect()
			end
		end
	end, { p1 })
	
	return UseStateResult
end