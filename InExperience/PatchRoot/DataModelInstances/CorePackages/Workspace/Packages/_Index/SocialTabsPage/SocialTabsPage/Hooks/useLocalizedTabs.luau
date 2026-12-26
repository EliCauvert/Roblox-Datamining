-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local CryoModule = require(Parent.Cryo)
local ReactModule = require(Parent.React)
local UseLocalizationFunction = require(Parent.Localization).Hooks.useLocalization
local _ = require(SocialTabsPage.Common.Types)

return function(p1)
	-- upvalues: ReactModule (copy), UseLocalizationFunction (copy), CryoModule (copy)
	local UseLocalizationResult = UseLocalizationFunction((ReactModule.useMemo(function()
		-- upvalues: p1 (copy)
		local TabLabelKeys = {}
		
		for _, Value in p1 do
			TabLabelKeys[Value.id] = Value.tabLabelKey
		end
		return TabLabelKeys
	end, { p1 })))
	
	return ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), p1 (copy), UseLocalizationResult (copy)
		return CryoModule.List.map(p1, function(p2)
			-- upvalues: UseLocalizationResult (upval)
			return { id = p2.id, text = UseLocalizationResult[p2.id] }
		end)
	end, { p1, UseLocalizationResult })
end