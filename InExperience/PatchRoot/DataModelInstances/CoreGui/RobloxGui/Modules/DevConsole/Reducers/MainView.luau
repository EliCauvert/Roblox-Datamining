-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ImmutableModule = require(script.Parent.Parent.Immutable)
local SetActiveTabModule = require(script.Parent.Parent.Actions.SetActiveTab)
local SetTabListModule = require(script.Parent.Parent.Actions.SetTabList)
local FFlagDevConsoleTabReselectKeepsClientViewModule = require(script.Parent.Flags.FFlagDevConsoleTabReselectKeepsClientView)

return function(p1, p2)
	-- upvalues: SetActiveTabModule (copy), FFlagDevConsoleTabReselectKeepsClientViewModule (copy), ImmutableModule (copy), SetTabListModule (copy)
	local p3 = p1 or {
		isDeveloperView = false,
		isClientView = true,
		currTabIndex = nil,
		tabList = {}
	}
	
	if p2.type == SetActiveTabModule.name then
		if p3.tabList[p2.newTabIndex] then
			local Data = {
				currTabIndex = p2.newTabIndex,
				isClientView = p2.isClientView
			}
			
			if p3.currTabIndex ~= p2.newTabIndex then
				Data.isClientView = true
			end
			if FFlagDevConsoleTabReselectKeepsClientViewModule and Data.isClientView == nil then
				Data.isClientView = true
			end
			local JoinDictionariesResult = ImmutableModule.JoinDictionaries(p3, Data)
			
			if Data.isClientView == nil then
				JoinDictionariesResult = ImmutableModule.RemoveFromDictionary(JoinDictionariesResult, "isClientView")
			end
			return JoinDictionariesResult
		end
	elseif p2.type == SetTabListModule.name and p2.tabList[p2.initIndex] then
		return ImmutableModule.JoinDictionaries(p3, {
			isClientView = true,
			currTabIndex = p2.initIndex,
			tabList = p2.tabList,
			isDeveloperView = p2.isDeveloperView
		})
	end
	return p3
end