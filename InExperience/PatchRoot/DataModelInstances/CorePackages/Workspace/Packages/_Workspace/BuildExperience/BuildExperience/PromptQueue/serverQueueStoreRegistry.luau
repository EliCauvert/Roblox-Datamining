local _ = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.CreatorAgentChat)

local function createServerQueueStoreRegistry()
	local t = {}
	
	local function _(p1, p2): string
		return `{p1}:{p2}`
	end
	
	return {
		acquire = function(p1, p2, Callback)
			-- upvalues: t (copy)
			local Text: string = `{p1}:{p2}`
			local Entry = t[Text]
			
			if Entry == nil then
				local CallbackResult, CallbackResult2 = Callback()
				local config = {
					holders = 1,
					key = Text,
					store = CallbackResult,
					extra = CallbackResult2
				}
				t[Text] = config
				
				return config
			else
				Entry.holders += 1
				
				return Entry
			end
		end,
		release = function(p1)
			-- upvalues: t (copy)
			p1.holders -= 1
			
			if p1.holders <= 0 and t[p1.key] == p1 then
				t[p1.key] = nil
				p1.store.destroy()
			end
		end,
		peek = function(p1, p2)
			-- upvalues: t (copy)
			return t[`{p1}:{p2}`]
		end,
		size = function(): number
			-- upvalues: t (copy)
			local Count = 0
			
			for _ in t do
				Count += 1
			end
			return Count
		end
	}
end

return {
	createServerQueueStoreRegistry = createServerQueueStoreRegistry,
	default = createServerQueueStoreRegistry()
}