-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local GetBuildPillMenuPortalStoreModule = require(BuildExperience.Stores.GetBuildPillMenuPortalStore)
local View = FoundationModule.View

return ReactModule.memo(function(p1)
	-- upvalues: GetBuildPillMenuPortalStoreModule (copy), ReactModule (copy), View (copy)
	local BuildPillMenuPortalStoreModule = GetBuildPillMenuPortalStoreModule()
	local UseResult = ReactModule.useCallback(function(p2)
		-- upvalues: BuildPillMenuPortalStoreModule (copy)
		BuildPillMenuPortalStoreModule.setPortalTarget(p2)
	end, { BuildPillMenuPortalStoreModule })
	ReactModule.useEffect(function()
		-- upvalues: BuildPillMenuPortalStoreModule (copy)
		return function()
			-- upvalues: BuildPillMenuPortalStoreModule (upval)
			BuildPillMenuPortalStoreModule.setPortalTarget(nil)
		end
	end, { BuildPillMenuPortalStoreModule })
	
	return ReactModule.createElement(View, {
		tag = "auto-xy",
		AnchorPoint = p1.anchorPoint,
		LayoutOrder = p1.layoutOrder,
		Position = p1.position,
		ref = UseResult,
		testId = p1.testId or "build-pill-menu-portal-host"
	})
end)