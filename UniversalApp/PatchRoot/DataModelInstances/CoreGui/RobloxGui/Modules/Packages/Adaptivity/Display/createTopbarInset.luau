return function(Callback)
	local GuiService = game:GetService("GuiService")
	local Connection = GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(Callback)
	
	return {
		read = function()
			-- upvalues: GuiService (copy)
			return GuiService.TopbarInset.Height
		end,
		destroy = function()
			-- upvalues: Connection (copy)
			Connection:Disconnect()
		end
	}
end