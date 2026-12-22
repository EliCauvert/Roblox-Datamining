local Parent = script:FindFirstAncestor("AppChrome").Parent
local SignalsModule = require(Parent.Signals)
local TypedTutilsModule = require(Parent.TypedTutils.TypedTutils)

local function _(p1, p2)
	-- upvalues: TypedTutilsModule (copy)
	return if p1 == nil or p2 == nil then p1 == p2 else TypedTutilsModule.shallowEqual(p1, p2)
end

local function sameItems(List, p1): boolean
	-- upvalues: TypedTutilsModule (copy)
	if #List ~= #p1 then
		return false
	end
	for i, value in List do
		local v1 = p1[i]
		
		if TypedTutilsModule.shallowEqual(value, v1, { badge = true }) then
			local Badge = value.badge
			local Badge1 = v1.badge
			
			if if Badge == nil or Badge1 == nil then Badge == Badge1 else TypedTutilsModule.shallowEqual(Badge, Badge1) then
				continue
			end
		end
		return false
	end
	return true
end

return function(Callback1, Callback, Callback2)
	-- upvalues: SignalsModule (copy), sameItems (copy)
	return SignalsModule.createComputed(function(p2)
		-- upvalues: Callback2 (copy), Callback (copy), Callback1 (copy)
		local Screen = Callback(p2).screen
		local Name = if Screen then Screen.name else nil
		local List = {}
		
		for _, value in Callback1(p2) do
			table.insert(List, {
				route = value.route,
				labelKey = value.labelKey,
				icon = value.icon,
				isSelected = value.route == Name,
				isSecondary = value.secondary == true,
				badge = if Callback2 then Callback2(value.route, p2) else nil
			})
		end
		return List
	end, sameItems)
end