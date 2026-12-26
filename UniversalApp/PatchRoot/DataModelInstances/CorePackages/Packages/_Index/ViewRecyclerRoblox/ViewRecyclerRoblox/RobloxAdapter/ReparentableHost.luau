-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local SlotGeometryModule = require(script:FindFirstAncestor("ViewRecyclerRoblox").RobloxAdapter.SlotGeometry)
local GuiService = game:GetService("GuiService")
local Module = {
	clearSelection = function(Ancestor)
		-- upvalues: GuiService (copy)
		local SelectedObject = GuiService.SelectedObject
		
		if SelectedObject ~= nil and (SelectedObject == Ancestor or SelectedObject:IsDescendantOf(Ancestor)) then
			GuiService.SelectedObject = nil
		end
	end,
	create = function(Name)
		local Frame = Instance.new("Frame")
		Frame.Name = Name
		Frame.BackgroundTransparency = 1
		Frame.BorderSizePixel = 0
		Frame.Position = UDim2.new()
		Frame.Size = UDim2.new()
		
		return Frame
	end,
	place = function(p1, p2)
		-- upvalues: FFlagViewRecyclerReact084 (copy), SlotGeometryModule (copy)
		p1.AutomaticSize = p2.automaticSize
		
		if FFlagViewRecyclerReact084 then
			p1.Position = UDim2.new()
		end
		p1.Size = SlotGeometryModule.getHostSize(p2.automaticSize)
		p1.Parent = p2.placeholder
	end
}

function Module.detach(p1)
	-- upvalues: Module (copy)
	Module.clearSelection(p1)
	p1.Parent = nil
end

function Module.destroy(Object)
	-- upvalues: Module (copy)
	Module.detach(Object)
	Object:Destroy()
end

return Module