-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.9ms ]]

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local Tabs = FoundationModule.Tabs

local function compact(p1)
	local List = {}
	
	for i = 1, table.maxn(p1) do
		local v1 = p1[i]
		
		if v1 ~= nil then
			table.insert(List, { id = v1.id, text = v1.text, isDisabled = v1.isDisabled })
		end
	end
	return List
end

return ReactModule.memo(function(p2)
	-- upvalues: ReactModule (copy), compact (copy), Tabs (copy)
	local Tabs1 = p2.tabs
	local OnActivatedFunction = p2.onActivated
	
	return ReactModule.createElement(Tabs, {
		tabs = ReactModule.useMemo(function()
			-- upvalues: compact (upval), Tabs1 (copy)
			return (compact(Tabs1 or {}))
		end, { Tabs1 }),
		activeTabId = if p2.activeTabId == "" then nil else p2.activeTabId,
		defaultActiveTabId = p2.defaultActiveTabId,
		onActivated = ReactModule.useCallback(function(Value)
			-- upvalues: OnActivatedFunction (copy)
			if OnActivatedFunction then
				OnActivatedFunction(nil, nil, { value = Value })
			end
		end, { OnActivatedFunction }),
		size = p2.size,
		fillBehavior = p2.fillBehavior,
		LayoutOrder = p2.layoutOrder,
		AnchorPoint = p2.anchorPoint,
		Position = p2.position,
		ZIndex = p2.zIndex,
		testId = p2.testId
	})
end)