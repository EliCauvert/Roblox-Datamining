-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperiencePlaytestLaunch = script:FindFirstAncestor("BuildExperiencePlaytestLaunch")
local LinkingProtocolModule = require(BuildExperiencePlaytestLaunch.Parent.LinkingProtocol)
local LeaveExperienceModule = require(BuildExperiencePlaytestLaunch.leaveExperience)
local DeepLinkSource = LinkingProtocolModule.Enums.DeepLinkSource
local Default = LinkingProtocolModule.LinkingProtocol.default

return function(p1, p2)
	-- upvalues: Default (copy), DeepLinkSource (copy), LeaveExperienceModule (copy)
	if Default:isInternalDlicEnabled() then
		local InternalDlic = Default:createInternalDlic(p1, DeepLinkSource.LuaInternal)
		
		if p2 then
			LeaveExperienceModule(function()
				-- upvalues: Default (upval), InternalDlic (copy)
				Default:detectDeeplinkIntent(InternalDlic)
			end)
		else
			Default:detectDeeplinkIntent(InternalDlic)
		end
	elseif p2 then
		LeaveExperienceModule(function()
			-- upvalues: Default (upval), p1 (copy)
			Default:detectURL(p1)
		end)
	else
		Default:detectURL(p1)
	end
end