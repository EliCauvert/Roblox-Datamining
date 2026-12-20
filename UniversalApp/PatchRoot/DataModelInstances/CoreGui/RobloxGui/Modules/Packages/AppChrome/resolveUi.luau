local AffixedElementsModule = require(script.Parent.affixedElements)

local function expressedOf(Id, p1)
	return if Id == "navigationRail" then p1.isNavigationShown and p1.placement == "rail" elseif Id == "navigationBar" then p1.isNavigationShown and p1.placement == "bottom" elseif Id == "screenTop" then p1.hasScreenTop and not p1.isScreenTopHiddenByRequest elseif Id == "headerBar" then p1.isHeaderBarShown elseif Id == "headerBelowRow" then p1.hasHeaderBelowRow and p1.isHeaderBarShown elseif Id == "subtab" then p1.hasSubtab and (p1.isContainer and p1.isHeaderBarShown) else p1.isScreenBottomShown
end

return function(p1)
	-- upvalues: AffixedElementsModule (copy), expressedOf (copy)
	local Affixed = {}
	local Navigation = false
	
	for _, Id in AffixedElementsModule.order do
		local Row = AffixedElementsModule.rows[Id]
		local IsPersistent = Row.kind == "persistent" or expressedOf(Id, p1)
		
		if IsPersistent and Row.region == "navigation" then
			Navigation = true
		end
		Affixed[#Affixed + 1] = {
			id = Id,
			region = Row.region,
			kind = Row.kind,
			expressed = IsPersistent
		}
	end
	local IgnoredRequests = {}
	
	if p1.isScreenTopHiddenByRequest and not p1.hasScreenTop then
		IgnoredRequests[#IgnoredRequests + 1] = "screenTop"
	end
	return {
		variant = p1.variant,
		regions = {
			content = true,
			navigation = Navigation,
			support = p1.variant ~= "default"
		},
		affixed = Affixed,
		ignoredRequests = IgnoredRequests
	}
end