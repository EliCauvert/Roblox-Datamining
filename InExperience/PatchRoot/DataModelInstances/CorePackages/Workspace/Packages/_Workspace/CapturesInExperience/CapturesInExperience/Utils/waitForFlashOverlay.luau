-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local ConstantsModule = require(script.Parent.Parent.Constants)

return function(p1)
	-- upvalues: ConstantsModule (copy)
	if not p1:getState()[ConstantsModule.RoduxKey].IsOverlayFlashActive then return end
	local CurrentTime = tick()
	while p1:getState()[ConstantsModule.RoduxKey].IsOverlayFlashActive and not (ConstantsModule.FlashTimeout < tick() - CurrentTime) do
		task.wait()
	end
end