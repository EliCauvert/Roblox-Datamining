-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script.Parent.Parent
local Parent1 = Parent.Parent
local _ = require(Parent.roduxFriendsTypes)
local SelectRecommendationsForUserIdModule = require(script.Parent.selectRecommendationsForUserId)
local LuauPolyfillModule = require(Parent1.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local Array = LuauPolyfillModule.Array

local function v7(p1, p2)
	return (p1.rank or 0) - (p2.rank or 0)
end

return function(p1)
	-- upvalues: SelectRecommendationsForUserIdModule (copy), Array (copy), Object (copy), v7 (copy)
	return function(p2)
		-- upvalues: SelectRecommendationsForUserIdModule (upval), p1 (copy), Array (upval), Object (upval), v7 (upval)
		return function(p3, p4)
			-- upvalues: SelectRecommendationsForUserIdModule (upval), p1 (upval), p2 (copy), Array (upval), Object (upval), v7 (upval)
			return Array.map(Array.sort(Object.values((SelectRecommendationsForUserIdModule(p1)(p2)(p3, p4))), v7), function(p5)
				return p5.id
			end)
		end
	end
end