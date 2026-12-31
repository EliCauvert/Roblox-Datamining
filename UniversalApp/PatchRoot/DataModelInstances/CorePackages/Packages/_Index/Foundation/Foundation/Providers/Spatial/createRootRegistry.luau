local _ = require(script.Parent.resolveTransient)

return function()
	local self = setmetatable({}, { __mode = "k" })
	local t = {}
	
	local function _()
		-- upvalues: t (copy)
		for i in t do
			i()
		end
	end
	
	return {
		registerRoot = function(Key, p1)
			-- upvalues: self (copy), t (copy)
			if self[Key] == p1 then return end
			self[Key] = p1
			
			for i in t do
				i()
			end
		end,
		unregisterRoot = function(Key)
			-- upvalues: self (copy), t (copy)
			if self[Key] == nil then return end
			self[Key] = nil
			
			for i in t do
				i()
			end
		end,
		findOwner = function(Parent)
			-- upvalues: self (copy)
			local Parent1 = Parent
			local SelfEntry = nil
			while Parent1 ~= nil do
				SelfEntry = self[Parent1]
				
				if SelfEntry ~= nil then
					return SelfEntry
				end
				Parent1 = Parent1.Parent
			end
			return nil
		end,
		subscribeRoots = function(Key)
			-- upvalues: t (copy)
			t[Key] = true
			
			return function()
				-- upvalues: t (upval), Key (copy)
				t[Key] = nil
			end
		end
	}
end