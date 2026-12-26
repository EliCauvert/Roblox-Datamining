-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local UseProfileJsonComponentModule = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local Parent = ProfilePlatform.Parent
local ReactModule = require(Parent.React)
local CryoModule = require(Parent.Cryo)
local EnumsModule = require(ProfilePlatform.Common.Enums)
local RoactUtilsModule = require(Parent.RoactUtils)
local UseDispatchFunction = RoactUtilsModule.Hooks.RoactRodux.useDispatch
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local GetDeepValueFunction = require(Parent.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local NetworkingGamesModule = require(ProfilePlatform.Networking.NetworkingGames)
local ExperiencesModule = require(ProfilePlatform.Components.Experiences.Experiences)
local ExperiencesSkeletonModule = require(ProfilePlatform.Components.Experiences.ExperiencesSkeleton)
local FetchGameVotes = require(Parent.GameVotesRodux).GameVotes.FetchGameVotes
local MyRoduxNetworkingImplModule = require(ProfilePlatform.Networking.myRoduxNetworkingImpl)
local FFlagEnableCommunityProfileLoadingSkeletonsModule = require(ProfilePlatform.Flags.FFlagEnableCommunityProfileLoadingSkeletons)
local T = {}

return function(p1)
	-- upvalues: UseProfileJsonComponentModule (copy), EnumsModule (copy), ReactModule (copy), FFlagEnableCommunityProfileLoadingSkeletonsModule (copy), T (copy), CryoModule (copy), UseDispatchFunction (copy), NetworkingGamesModule (copy), FetchGameVotes (copy), MyRoduxNetworkingImplModule (copy), UseSelectorFunction (copy), GetDeepValueFunction (copy), ExperiencesSkeletonModule (copy), ExperiencesModule (copy)
	local UseProfileJsonComponentModuleResult = UseProfileJsonComponentModule(EnumsModule.Components.Experiences)
	local UseStateResult, UseStateResult2 = ReactModule.useState(if FFlagEnableCommunityProfileLoadingSkeletonsModule then true else false)
	local Experiences = UseProfileJsonComponentModuleResult.experiences or T
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CryoModule (upval), Experiences (copy)
		return CryoModule.List.map(Experiences, function(p2, _): string
			return (tostring(p2.universeId))
		end)
	end, { Experiences })
	local UseDispatchResult = UseDispatchFunction()
	ReactModule.useEffect(function()
		-- upvalues: CryoModule (upval), UseMemoResult (copy), UseDispatchResult (copy), NetworkingGamesModule (upval), FFlagEnableCommunityProfileLoadingSkeletonsModule (upval), UseStateResult2 (copy), FetchGameVotes (upval), MyRoduxNetworkingImplModule (upval)
		if not CryoModule.isEmpty(UseMemoResult) then
			UseDispatchResult(NetworkingGamesModule.GetExperiencesDetails.API(UseMemoResult)):catch(function(_) end):finally(function()
				-- upvalues: FFlagEnableCommunityProfileLoadingSkeletonsModule (upval), UseStateResult2 (upval)
				if FFlagEnableCommunityProfileLoadingSkeletonsModule then
					UseStateResult2(false)
				end
			end)
			
			for _, Value in UseMemoResult do
				UseDispatchResult(FetchGameVotes.Fetch(MyRoduxNetworkingImplModule, Value)):catch(function(_) end)
			end
		elseif FFlagEnableCommunityProfileLoadingSkeletonsModule then
			UseStateResult2(false)
		end
	end, { UseMemoResult })
	local UseSelectorResult = UseSelectorFunction(function(p2)
		-- upvalues: GetDeepValueFunction (upval), T (upval)
		return GetDeepValueFunction(p2, "ProfilePlatform.Games.byGameId") or T
	end)
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), UseSelectorResult (copy)
		local List = {}
		
		for _, Value in UseMemoResult do
			if UseSelectorResult[Value] then
				table.insert(List, UseSelectorResult[Value])
			end
		end
		return List
	end, { UseMemoResult, UseSelectorResult })
	
	if FFlagEnableCommunityProfileLoadingSkeletonsModule and UseStateResult then
		return ReactModule.createElement(ExperiencesSkeletonModule, {
			layoutOrder = p1.layoutOrder,
			numSkeletons = #Experiences
		})
	elseif #UseMemoResult1 == 0 then
		return nil
	else
		return ReactModule.createElement(ExperiencesModule, {
			layoutOrder = p1.layoutOrder,
			experienceDetails = UseMemoResult1
		})
	end
end