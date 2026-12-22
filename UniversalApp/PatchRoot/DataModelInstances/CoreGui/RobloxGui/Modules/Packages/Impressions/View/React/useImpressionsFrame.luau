local Parent = script:FindFirstAncestor("Impressions").Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ImpressionFramesModule = require(Parent.Impressions.impressionFrames)

local function noSlot()
	return nil
end

return function(p1, p2, p3)
	-- upvalues: TypedReactModule (copy), ImpressionFramesModule (copy), noSlot (copy)
	local v1 = p1 ~= nil
	local UseMemoResult = TypedReactModule.useMemo(if v1 then ImpressionFramesModule.newSlot else noSlot, { v1 })
	TypedReactModule.useLayoutEffect(function()
		-- upvalues: UseMemoResult (copy), ImpressionFramesModule (upval), p1 (copy), p2 (copy), p3 (copy)
		if UseMemoResult ~= nil then
			ImpressionFramesModule.write(UseMemoResult, p1, p2, p3)
		end
	end, { UseMemoResult, p1, p2, p3 })
	
	return if UseMemoResult == nil then ImpressionFramesModule.noopRef else UseMemoResult.ref
end