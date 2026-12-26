-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SetCentralOverlayModule = require(script:FindFirstAncestor("CentralOverlay").Actions.SetCentralOverlay)

return function()
	-- upvalues: SetCentralOverlayModule (copy)
	return function(p1)
		-- upvalues: SetCentralOverlayModule (upval)
		if not p1:getState().CentralOverlay.Configs.DisableBackButtonClose then
			p1:dispatch(SetCentralOverlayModule())
		end
	end
end