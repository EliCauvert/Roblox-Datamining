return function(Callback)
	local ErrorDetailedConnection = game:GetService("ScriptContext").ErrorDetailed:Connect(function(Message, StackTrace)
		-- upvalues: Callback (copy)
		Callback(Message, StackTrace)
	end)
	
	return function()
		-- upvalues: ErrorDetailedConnection (copy)
		ErrorDetailedConnection:Disconnect()
	end
end