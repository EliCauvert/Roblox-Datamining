-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local ReactModule = require(Parent.React)
local FoundationModule = require(Parent.Foundation)
local Tooltip = FoundationModule.Tooltip
local PopoverSide = FoundationModule.Enums.PopoverSide
local PopoverAlign = FoundationModule.Enums.PopoverAlign
local Data = {
	Top = PopoverSide.Top,
	Bottom = PopoverSide.Bottom,
	Left = PopoverSide.Left,
	Right = PopoverSide.Right
}
local Data1 = {
	Start = PopoverAlign.Start,
	Center = PopoverAlign.Center,
	End = PopoverAlign.End
}

return ReactModule.memo(function(p1)
	-- upvalues: ReactModule (copy), Tooltip (copy), Data (copy), Data1 (copy)
	if p1.anchor == nil then
		return nil
	else
		return ReactModule.createElement(Tooltip, {
			title = p1.title or "",
			text = p1.text,
			shortcut = if p1.shortcut and #p1.shortcut > 0 then p1.shortcut else nil,
			side = Data[p1.side or ""],
			align = Data1[p1.align or ""],
			LayoutOrder = p1.layoutOrder
		}, p1.anchor)
	end
end)