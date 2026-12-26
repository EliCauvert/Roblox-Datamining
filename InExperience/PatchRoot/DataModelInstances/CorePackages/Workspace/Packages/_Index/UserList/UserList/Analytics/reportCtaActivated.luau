-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserList = script:FindFirstAncestor("UserList")
local _ = require(UserList.Common.Types)
local TelemetryEmitterModule = require(UserList.Analytics.telemetryEmitter)
local UserListInteractionEventModule = require(UserList.Analytics.userListInteractionEvent)

return function(p1, ButtonType, TargetUserId, AbsolutePosition)
	-- upvalues: TelemetryEmitterModule (copy), UserListInteractionEventModule (copy)
	if p1 ~= nil then
		pcall(TelemetryEmitterModule.emit, UserListInteractionEventModule, {
			eventName = "CtaActivated",
			eventContext = p1.surface,
			subpage = p1.subpage,
			buttonType = ButtonType,
			targetUserId = TargetUserId,
			absolutePosition = AbsolutePosition
		})
	end
end