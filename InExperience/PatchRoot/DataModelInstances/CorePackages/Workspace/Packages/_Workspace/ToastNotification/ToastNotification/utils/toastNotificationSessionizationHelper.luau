-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local SessionService = game:GetService("SessionService")
local Parent = script.Parent.Parent
local ConstantsModule = require(Parent.constants)
local TypeModule = require(Parent.type)

return function(Dismissed)
	-- upvalues: TypeModule (copy), SessionService (copy), ConstantsModule (copy)
	if Dismissed == TypeModule.ToastNotificationActionsEnum.Display then
		SessionService:SetSession(ConstantsModule.ToastStructuralIdentifier.Level1, ConstantsModule.ToastStructuralIdentifier.ToastNotification, ConstantsModule.ToastStructuralIdentifier.ToastNotification)
		
		return
	end
	if Dismissed == TypeModule.ToastNotificationActionsEnum.Dismissed or Dismissed == TypeModule.ToastNotificationActionsEnum.Ignored then
		SessionService:RemoveSession(ConstantsModule.ToastStructuralIdentifier.ToastNotification)
	end
end