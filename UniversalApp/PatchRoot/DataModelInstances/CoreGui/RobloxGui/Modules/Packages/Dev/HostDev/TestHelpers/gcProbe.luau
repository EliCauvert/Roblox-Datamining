local function churnUntil(Callback, p1)
	local t = {}
	
	for i = 1, 200000 do
		if Callback() then return end
		t[i % 8 + 1] = table.create(20000, i)
	end
	error(`gcProbe: {p1} was not collected in {200000} rounds`)
end

local GcProbeModule = {
	watch = function(p2)
		-- upvalues: churnUntil (copy)
		local self = setmetatable({ p2 }, { __mode = "v" })
		
		return {
			isAlive = function(): boolean
				-- upvalues: self (copy)
				return self[1] ~= nil
			end,
			waitUntilCollected = function()
				-- upvalues: churnUntil (upval), self (copy)
				churnUntil(function(): boolean
					-- upvalues: self (upval)
					return not (self[1] ~= nil)
				end, "the watched value")
			end
		}
	end
}

function GcProbeModule.collect()
	-- upvalues: GcProbeModule (copy)
	for _ = 1, 2 do
		GcProbeModule.watch({}).waitUntilCollected()
	end
end

return GcProbeModule