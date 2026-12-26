-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Lumberyak = require(script.Parent.dependencies).Lumberyak
local Logger = Lumberyak.Logger
local ToastNotificationEventLoggingLevel = game:DefineFastString("ToastNotificationEventLoggingLevel", Lumberyak.Logger.Levels.Warning)
local ToastNotification = Logger.new(nil, "ToastNotification")
ToastNotification:setContext({ prefix = "[ToastNotification] - " })
ToastNotification:addSink({
	maxLevel = ToastNotificationEventLoggingLevel,
	log = function(_, p1, _)
		print(p1)
	end
})

return ToastNotification