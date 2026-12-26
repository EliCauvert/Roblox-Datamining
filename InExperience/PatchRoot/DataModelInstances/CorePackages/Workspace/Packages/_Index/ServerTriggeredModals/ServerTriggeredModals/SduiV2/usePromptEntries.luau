-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local _ = require(script.Parent.PromptStyle)
local _ = require(script.Parent.Types.PromptEntry)
local GetSduiApiStoreFunction = SduiSharedUtilitiesModule.getSduiApiStore

return function(p1, Category)
	-- upvalues: SignalsReactModule (copy), GetSduiApiStoreFunction (copy), ReactModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState(GetSduiApiStoreFunction().getData(p1).data)
	
	return ReactModule.useMemo(function()
		-- upvalues: UseSignalStateResult (copy), Category (copy)
		local List = {}
		
		if not UseSignalStateResult then
			return List
		end
		for _, Value in UseSignalStateResult do
			local Category1 = Value.category
			
			if Category == nil or Category1 == Category then
				table.insert(List, {
					identifier = Value.identifier,
					robloxComponentType = Value.robloxComponentType,
					title = Value.title,
					promptStyle = Category1,
					config = Value.config
				})
			end
		end
		return List
	end, { UseSignalStateResult, Category })
end