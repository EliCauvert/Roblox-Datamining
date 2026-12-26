-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local OpenGameDetailsFunction = require(Parent.GameDetail).OpenGameDetails
local ExperienceTileModule = require(ProfilePlatform.BaseComponents.Tiles.ExperienceTile)
local _ = require(ProfilePlatform.Common.Types)

return function(ImpressionsTag, p1, Callback, ShowFooter)
	-- upvalues: UseDispatchFunction (copy), UseNavigationFunction (copy), ReactModule (copy), OpenGameDetailsFunction (copy), ExperienceTileModule (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local p2 = p1 or "ProfileExperienceTile_"
	local UseResult = ReactModule.useCallback(function(p3, p4, p5)
		-- upvalues: Callback (copy), UseDispatchResult (copy), OpenGameDetailsFunction (upval), UseNavigationResult (copy)
		return function()
			-- upvalues: Callback (upval), p3 (copy), p4 (copy), p5 (copy), UseDispatchResult (upval), OpenGameDetailsFunction (upval), UseNavigationResult (upval)
			if Callback then
				Callback(p3, p4, p5)
			end
			UseDispatchResult(OpenGameDetailsFunction(p3.experienceId, UseNavigationResult, { mountAsFullView = false, showBackButton = true }))
		end
	end, { Callback, UseDispatchResult, UseNavigationResult })
	
	return (ReactModule.useCallback(function(Item, Index, _, p3)
		-- upvalues: ReactModule (upval), ExperienceTileModule (upval), UseResult (copy), ImpressionsTag (copy), ShowFooter (copy), p2 (ref)
		return ReactModule.createElement(ExperienceTileModule, {
			item = Item,
			index = Index,
			onActivated = UseResult(Item, Index, p3),
			impressionsTag = ImpressionsTag,
			showFooter = ShowFooter
		}), `{p2}{Item.experienceId}_`
	end, { ImpressionsTag, UseResult, p2 }))
end