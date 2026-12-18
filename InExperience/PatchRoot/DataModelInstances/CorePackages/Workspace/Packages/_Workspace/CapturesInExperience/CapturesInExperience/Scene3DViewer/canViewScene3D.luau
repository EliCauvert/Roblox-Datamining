local Parent = script.Parent.Parent
local GetCaptureObjectModule = require(Parent.Utils.getCaptureObject)
local _ = require(Parent.Types)

return function(p1): boolean
	-- upvalues: GetCaptureObjectModule (copy)
	if p1.CaptureType == nil then
		local CaptureObjectModule = GetCaptureObjectModule(p1)
		
		return CaptureObjectModule ~= nil and (CaptureObjectModule.CaptureType == Enum.CaptureType.Screenshot and CaptureObjectModule.SourceUniverseId == game.GameId)
	else
		return false
	end
end