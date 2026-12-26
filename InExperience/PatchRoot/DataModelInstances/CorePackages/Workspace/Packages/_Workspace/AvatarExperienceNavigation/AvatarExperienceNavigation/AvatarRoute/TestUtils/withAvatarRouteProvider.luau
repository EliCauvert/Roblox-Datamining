-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local AvatarExperienceNavigation = script:FindFirstAncestor("AvatarExperienceNavigation")
local ReactModule = require(AvatarExperienceNavigation.Parent.React)
local _ = require(AvatarExperienceNavigation.AvatarRoute.Types)
local AvatarScreenModule = require(AvatarExperienceNavigation.Enums.AvatarScreen)
local AvatarRouteContextModule = require(AvatarExperienceNavigation.AvatarRoute.Context.AvatarRouteContext)
local AvatarRouteModule = require(AvatarExperienceNavigation.AvatarRoute.AvatarRoute)

local function avatarRouteFromString(Key)
	-- upvalues: AvatarRouteModule (copy)
	local Current = { name = Key, key = Key, params = {} }
	
	return AvatarRouteModule.new({
		isVisible = true,
		isOverlayVisible = false,
		current = Current,
		previousPages = { Current },
		opaque = Current
	})
end

local function avatarRouteFromTable(Key)
	-- upvalues: AvatarScreenModule (copy), AvatarRouteModule (copy)
	local Key1 = Key or {}
	local Current = Key1.current or {}
	local Previous = Key1.previous or {}
	local Opaque = Key1.opaque or {}
	local Name = Current.name or AvatarScreenModule.None
	local Name1 = Previous.name or AvatarScreenModule.None
	local Name2 = Opaque.name or AvatarScreenModule.None
	
	return AvatarRouteModule.new({
		current = {
			name = Name,
			key = Current.key or Name,
			params = Current.params or {}
		},
		previousPages = {
			{
				name = Name1,
				key = Previous.key or Name1,
				params = Previous.params or {}
			}
		},
		opaque = {
			name = Name2,
			key = Opaque.key or Name2,
			params = Opaque.params or {}
		},
		isVisible = Key1.isVisible ~= false,
		isOverlayVisible = Key1.isOverlayVisible == true
	})
end

return function(p1, Key)
	-- upvalues: avatarRouteFromString (copy), avatarRouteFromTable (copy), ReactModule (copy), AvatarRouteContextModule (copy)
	local AvatarRouteFromStringResult = if type(Key) == "string" then avatarRouteFromString(Key) else avatarRouteFromTable(Key)
	
	return ReactModule.forwardRef(function(Tbl, Ref)
		-- upvalues: ReactModule (upval), AvatarRouteContextModule (upval), AvatarRouteFromStringResult (copy), p1 (copy)
		local Copy = table.clone(Tbl)
		Copy.ref = Ref
		
		return ReactModule.createElement(AvatarRouteContextModule.Provider, { value = AvatarRouteFromStringResult }, { component = ReactModule.createElement(p1, Copy) })
	end)
end