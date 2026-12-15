local Parent = script.Parent.Parent
local GetCaptureObjectModule = require(Parent.Utils.getCaptureObject)
local _ = require(Parent.Types)
local CaptureServiceModule = require(Parent.Services.CaptureService)

return function(p1): boolean
	-- upvalues: GetCaptureObjectModule (copy), CaptureServiceModule (copy)
	local CaptureObjectModule = GetCaptureObjectModule(p1)
	
	if CaptureObjectModule == nil or CaptureObjectModule.CaptureType ~= Enum.CaptureType.Screenshot then
		return false
	else
		local Success, Result = pcall(function()
			-- upvalues: CaptureServiceModule (upval), CaptureObjectModule (copy)
			return CaptureServiceModule:HasSnapshot(CaptureObjectModule)
		end)
		
		return Success and Result == true
	end
end