-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local function findBackdrop(Parent)
	local LayerCollector = Parent
	local Backdrop = nil
	
	for _ = 1, 3 do
		if LayerCollector == nil or LayerCollector:IsA("LayerCollector") then
			return nil
		end
		Backdrop = LayerCollector:FindFirstChild("Backdrop")
		
		if Backdrop ~= nil and Backdrop:IsA("GuiObject") then
			return Backdrop
		end
		LayerCollector = LayerCollector.Parent
	end
	return nil
end

return function(Sheet)
	-- upvalues: findBackdrop (copy)
	local ScrollingFrame = Sheet:FindFirstChildOfClass("ScrollingFrame")
	local SheetContainer = if ScrollingFrame == nil then nil else ScrollingFrame:FindFirstChild("SheetContainer")
	
	return if ScrollingFrame == nil or SheetContainer == nil or not SheetContainer:IsA("GuiObject") then {
		scroller = nil,
		container = nil,
		kind = if Sheet.Position.X.Scale == 1 then "side" else "center",
		sheet = Sheet,
		backdrop = findBackdrop(Sheet.Parent)
	} else {
		kind = "bottom",
		sheet = Sheet,
		scroller = ScrollingFrame,
		container = SheetContainer,
		backdrop = findBackdrop(ScrollingFrame)
	}
end