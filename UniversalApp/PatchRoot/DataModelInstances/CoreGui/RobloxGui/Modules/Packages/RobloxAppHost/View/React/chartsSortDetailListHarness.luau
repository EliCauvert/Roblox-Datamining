local GridTilesFunction = require(script:FindFirstAncestor("RobloxAppHost").Parent.Dev.CollectionViewsDev.stackingProblems).gridTiles

return {
	drawnTiles = function(Gui): number
		-- upvalues: GridTilesFunction (copy)
		local Count = 0
		local Flag = nil
		
		for _, value in GridTilesFunction(Gui) do
			local Gui1 = value
			Flag = true
			while Gui1 ~= nil and Gui1 ~= Gui do
				if not Gui1:IsA("GuiObject") or Gui1.Visible then
					Gui1 = Gui1.Parent
					continue
				end
				Flag = false
				break
			end
			if Flag then
				Count += 1
			end
		end
		return Count
	end,
	chipButton = function(Button, p1)
		local Button2 = nil
		for _, Label in Button:GetDescendants() do
			if Label:IsA("TextLabel") and Label.Text == p1 then
				local Button1 = Label
				while Button1 ~= nil and Button1 ~= Button do
					Button2 = if Button1:IsA("GuiButton") then Button1 else Button1:FindFirstChildWhichIsA("GuiButton", true)
					
					if Button2 ~= nil then
						return Button2
					end
					Button1 = Button1.Parent
				end
			end
		end
		return nil
	end
}