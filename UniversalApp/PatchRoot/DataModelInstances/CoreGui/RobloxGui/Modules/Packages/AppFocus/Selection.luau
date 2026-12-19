local IsInsideModule = require(script.isInside)
local IsLiveModule = require(script.isLive)

return {
	isInside = IsInsideModule,
	isLive = IsLiveModule,
	isLiveInsideAny = function(p1, List): boolean
		-- upvalues: IsLiveModule (copy), IsInsideModule (copy)
		if not IsLiveModule(p1) then
			return false
		end
		for _, value in List do
			if IsInsideModule(p1, value) then
				return true
			end
		end
		return false
	end,
	firstSelectable = require(script.firstSelectable)
}