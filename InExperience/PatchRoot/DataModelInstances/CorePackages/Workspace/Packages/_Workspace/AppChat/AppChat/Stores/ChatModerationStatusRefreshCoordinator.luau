-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local _ = require(Parent.LuauPolyfill)
local PromiseModule = require(Parent.Promise)
local List = {}
local Flag = false
local Generation = 0
local Callback = nil

local function completeRequest()
	-- upvalues: Flag (ref), Callback (ref)
	Flag = false
	Callback()
end

Callback = function()
	-- upvalues: Flag (ref), List (copy), Callback (ref), PromiseModule (copy)
	if Flag then return end
	local Removed = table.remove(List, 1)
	while Removed and Removed.owner.cancelled do
		Removed.resolve(nil)
		Removed = table.remove(List, 1)
	end
	if Removed then
		local Removed1 = Removed
		Flag = true
		PromiseModule.try(Removed1.request):andThen(function(Result)
			-- upvalues: Removed1 (copy), Flag (upval), Callback (upval)
			Removed1.resolve(Result)
			Flag = false
			Callback()
		end, function(p1)
			-- upvalues: Removed1 (copy), Flag (upval), Callback (upval)
			Removed1.reject(p1)
			Flag = false
			Callback()
		end)
	end
end

return {
	createOwner = function()
		return { cancelled = false }
	end,
	cancelOwner = function(p1)
		p1.cancelled = true
	end,
	enqueue = function(Owner, Request)
		-- upvalues: Generation (ref), PromiseModule (copy), List (copy), Callback (ref)
		Generation += 1
		
		return {
			generation = Generation,
			promise = PromiseModule.new(function(Resolve, Reject)
				-- upvalues: List (upval), Owner (copy), Request (copy), Callback (upval)
				table.insert(List, {
					owner = Owner,
					request = Request,
					resolve = Resolve,
					reject = Reject
				})
				Callback()
			end)
		}
	end,
	isLatestGeneration = function(Generation1): boolean
		-- upvalues: Generation (ref)
		return Generation1 == Generation
	end
}