-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script.Parent.Parent.Parent
local Parent1 = Parent.Parent
local Types = Parent.Types
local RoduxModule = require(Parent1.Rodux)
local DashModule = require(Parent1.Dash)
local _ = require(Types.ActionTypes)
local _ = require(Types.ReducerTypes)
local GetDeepValueFunction = require(Parent1.LuaSocialLibrariesDeps).SocialLibraries.config({}).Dictionary.getDeepValue
local T = {}

return function(p1)
	-- upvalues: RoduxModule (copy), T (copy), GetDeepValueFunction (copy), DashModule (copy)
	return RoduxModule.createReducer(T, {
		[p1.networkingContacts.UploadContactsByUser.Succeeded.name] = function(_, p2)
			-- upvalues: GetDeepValueFunction (upval), DashModule (upval)
			if GetDeepValueFunction(p2, "responseBody.matchedContactFields") then
				local T = {}
				DashModule.forEach(p2.responseBody.matchedContactFields, function(p3)
					-- upvalues: T (copy)
					if not T[p3.idAssignedByFE] then
						T[p3.idAssignedByFE] = {}
					end
					T[p3.idAssignedByFE][p3.userContactId] = true
				end)
				
				return T
			else
				return {}
			end
		end
	})
end