local InputTypesModule = require(script:FindFirstAncestor("AppFocus").Parent.Adaptivity.Input.inputTypes)

return function(Callback)
	-- upvalues: InputTypesModule (copy)
	local LastInputTypeChangedConnection = game:GetService("UserInputService").LastInputTypeChanged:Connect(function(LastInputType)
		-- upvalues: InputTypesModule (upval), Callback (copy)
		if InputTypesModule.isPointerPress(LastInputType) then
			Callback()
		end
	end)
	
	return function()
		-- upvalues: LastInputTypeChangedConnection (copy)
		LastInputTypeChangedConnection:Disconnect()
	end
end