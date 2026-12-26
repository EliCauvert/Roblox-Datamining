-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("PageSessionRodux").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local MakeActionCreatorFunction = require(Parent.Rodux).makeActionCreator
local MutedErrorFunction = require(Parent.Loggers).mutedError

return MakeActionCreatorFunction(script.Name, function(Page)
	-- upvalues: AppPage (copy), MutedErrorFunction (copy)
	if AppPage[Page] == nil then
		MutedErrorFunction("SetPageSessionTimestamp action expects page to be a valid page type, %s is not in AppPage", Page)
	end
	return { page = Page, timestamp = tick() }
end)