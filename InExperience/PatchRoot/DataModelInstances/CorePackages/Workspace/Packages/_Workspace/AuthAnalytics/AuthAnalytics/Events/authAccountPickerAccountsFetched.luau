-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local CheckAndSendEventModule = require(script.Parent.Parent.Utils.checkAndSendEvent)

return function(p1, List, List1, List2)
	-- upvalues: CheckAndSendEventModule (copy)
	CheckAndSendEventModule(p1, "authAccountPickerAccountsFetched", {
		validSessionUserIds = `[{table.concat(List, ",")}]`,
		shownUserIds = `[{table.concat(List1, ",")}]`,
		appStoragePreviousUserIds = `[{table.concat(List2, ",")}]`
	})
end