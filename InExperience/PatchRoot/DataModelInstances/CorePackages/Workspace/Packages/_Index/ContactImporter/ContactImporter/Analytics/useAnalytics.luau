-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local React = require(script.Parent.Parent.dependencies).React
local ContactImporterAnalyticsContextModule = require(script.Parent.ContactImporterAnalyticsContext)

return function()
	-- upvalues: React (copy), ContactImporterAnalyticsContextModule (copy)
	return React.useContext(ContactImporterAnalyticsContextModule)
end