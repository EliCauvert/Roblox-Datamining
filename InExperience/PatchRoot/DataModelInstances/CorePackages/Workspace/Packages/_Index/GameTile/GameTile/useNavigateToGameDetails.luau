-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("GameTile").Parent
local ReactModule = require(Parent.React)
local OpenGameDetailsFunction = require(Parent.GameDetail).OpenGameDetails
local UseDispatchFunction = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local UseNavigationFunction = require(Parent.Navigation).useNavigation
local UseRoactServiceFunction = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking

return function()
	-- upvalues: UseDispatchFunction (copy), UseNavigationFunction (copy), UseRoactServiceFunction (copy), RoactNetworking (copy), ReactModule (copy), OpenGameDetailsFunction (copy)
	local UseDispatchResult = UseDispatchFunction()
	local UseNavigationResult = UseNavigationFunction()
	local UseRoactServiceResult = UseRoactServiceFunction(RoactNetworking)
	local UseRefResult = ReactModule.useRef(UseNavigationResult)
	UseRefResult.current = UseNavigationResult
	
	return ReactModule.useCallback(function(p1, p2)
		-- upvalues: UseDispatchResult (copy), OpenGameDetailsFunction (upval), UseRefResult (copy), UseRoactServiceResult (copy)
		UseDispatchResult(OpenGameDetailsFunction(p1, UseRefResult.current, p2, UseRoactServiceResult))
	end, { UseDispatchResult, UseRoactServiceResult })
end