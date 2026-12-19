local Parent = script:FindFirstAncestor("SduiCollections").Parent

local function _(p1, p2)
	-- upvalues: Parent (copy)
	return function(p3, p4, p5, p6, p7, p8, p9, p10)
		-- upvalues: Parent (upval), p1 (copy), p2 (copy)
		require(Parent.DiscoverySdui.Analytics.sendGameImpressionsForSdui)(p3, p4, p5, p6, p7, p8, p9, if p1 then p1() else nil, if p2 then p2() else nil, p10)
	end
end

local v1 = nil
local v2 = nil

local function v4(p1, p2, p3, p4, p5, p6, p7, p8)
	-- upvalues: Parent (copy), v1 (copy), v2 (copy)
	require(Parent.DiscoverySdui.Analytics.sendGameImpressionsForSdui)(p1, p2, p3, p4, p5, p6, p7, if v1 then v1() else nil, if v2 then v2() else nil, p8)
end

return function(Callback, Callback1)
	-- upvalues: v4 (copy), Parent (copy)
	return if Callback == nil and Callback1 == nil then v4 else function(p1, p2, p3, p4, p5, p6, p7, p8)
		-- upvalues: Parent (upval), Callback (copy), Callback1 (copy)
		require(Parent.DiscoverySdui.Analytics.sendGameImpressionsForSdui)(p1, p2, p3, p4, p5, p6, p7, if Callback then Callback() else nil, if Callback1 then Callback1() else nil, p8)
	end
end