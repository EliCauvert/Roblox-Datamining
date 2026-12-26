-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local _ = require(SduiSharedUtilities.SduiLoadTimer)
local CreateTemplateApiPrewarmRequestConfigModule = require(SduiSharedUtilities.createTemplateApiPrewarmRequestConfig)
local GetSduiApiStoreModule = require(SduiSharedUtilities.getSduiApiStore)
local PromiseModule = require(Parent.Promise)

return function(p1, p2)
	-- upvalues: CreateTemplateApiPrewarmRequestConfigModule (copy), PromiseModule (copy), GetSduiApiStoreModule (copy)
	local TemplateApiPrewarmRequestConfigModule = CreateTemplateApiPrewarmRequestConfigModule(p1)
	
	if TemplateApiPrewarmRequestConfigModule == nil then
		return PromiseModule.reject("No valid SDUI surfaceKeys provided")
	else
		return GetSduiApiStoreModule().fetchIfNeeded(TemplateApiPrewarmRequestConfigModule, p2)
	end
end