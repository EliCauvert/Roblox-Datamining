local TelemetrySinkCheckModule = require(script:FindFirstAncestor("SduiBuilderDev").Parent.Parent.Dev.HostDev.telemetrySinkCheck)

return function(Callback, p1, p2)
	-- upvalues: TelemetrySinkCheckModule (copy)
	local P1 = p2 or Enum.UserInputType.Gamepad1
	local config = {
		UserInputType = P1,
		KeyCode = if P1 == Enum.UserInputType.Gamepad1 then Enum.KeyCode.ButtonA else Enum.KeyCode.None,
		UserInputState = Enum.UserInputState.End
	}
	TelemetrySinkCheckModule.markInput()
	
	return Callback(p1, config, 1)
end