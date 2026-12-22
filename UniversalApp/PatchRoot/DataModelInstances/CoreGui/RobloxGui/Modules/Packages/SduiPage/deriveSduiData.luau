local _ = script:FindFirstAncestor("SduiPage").Parent
local PageResourcesModule = require(script.Parent.pageResources)

return function(p1, Callback)
	-- upvalues: PageResourcesModule (copy)
	local ConfigKey = p1.configKey
	local ContentIdentifier = p1.contentIdentifier
	local Text = if ContentIdentifier then `{ConfigKey}_{ContentIdentifier}` else nil
	
	local function readData(p2)
		-- upvalues: PageResourcesModule (upval), ConfigKey (copy), Text (copy)
		local FindResult = PageResourcesModule.find(ConfigKey)
		local DataResult = if FindResult then FindResult.resource.data(p2) else nil
		
		if DataResult == nil then
			return nil
		else
			local Input = (if Text then DataResult.inputData[Text] else nil) or DataResult.inputData[ConfigKey]
			
			return if Input then Input.get(p2) else nil
		end
	end
	
	return table.freeze({
		readData = readData,
		deriveData = table.freeze({
			status = function(p2): string
				-- upvalues: PageResourcesModule (upval), ConfigKey (copy), Callback (copy), readData (copy)
				local FindResult = PageResourcesModule.find(ConfigKey)
				
				if FindResult == nil then
					return "waiting"
				end
				local UiStatusResult = FindResult.resource.uiStatus(p2)
				
				if UiStatusResult == "Error" then
					Callback()
					
					return "failed"
				else
					return if UiStatusResult == "Resolved" and readData(p2) ~= nil then "ready" else "waiting"
				end
			end,
			begin = function()
				-- upvalues: PageResourcesModule (upval), ConfigKey (copy)
				local FindResult = PageResourcesModule.find(ConfigKey)
				
				if FindResult == nil then return end
				if FindResult.resource.uiStatus(false) == "Error" then
					FindResult.resource.refresh({ cause = "retry" })
					
					return
				else
					FindResult.resource.load("mount")
				end
			end,
			refresh = function(Cause, Input)
				-- upvalues: PageResourcesModule (upval), ConfigKey (copy)
				local FindResult = PageResourcesModule.find(ConfigKey)
				
				return if FindResult then FindResult.resource.refresh({ cause = Cause, input = Input }) else nil
			end
		})
	})
end