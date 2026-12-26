-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local UserList = script:FindFirstAncestor("UserList")
local EnumsModule = require(UserList.Common.Enums)
local _ = require(UserList.Common.Types)
local TelemetryEmitterModule = require(UserList.Analytics.telemetryEmitter)
local UserListInteractionEventModule = require(UserList.Analytics.userListInteractionEvent)
local ButtonTypes = EnumsModule.ButtonTypes

return function(p1)
	-- upvalues: ButtonTypes (copy), TelemetryEmitterModule (copy), UserListInteractionEventModule (copy)
	if p1 ~= nil then
		pcall(TelemetryEmitterModule.emit, UserListInteractionEventModule, {
			eventName = "ViewCta",
			eventContext = p1.surface,
			subpage = p1.subpage,
			buttonType = ButtonTypes.View
		})
	end
end