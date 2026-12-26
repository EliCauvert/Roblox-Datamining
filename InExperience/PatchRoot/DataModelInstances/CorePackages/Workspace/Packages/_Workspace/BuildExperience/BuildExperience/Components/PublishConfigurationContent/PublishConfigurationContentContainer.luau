-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)
local PublishConfigurationContentViewModule = require(script.Parent.PublishConfigurationContentView)
local UsePublishConfigurationContentViewModelModule = require(script.Parent.usePublishConfigurationContentViewModel)

return function(p1)
	-- upvalues: UsePublishConfigurationContentViewModelModule (copy), ReactModule (copy), PublishConfigurationContentViewModule (copy)
	return ReactModule.createElement(PublishConfigurationContentViewModule, (UsePublishConfigurationContentViewModelModule(p1)))
end