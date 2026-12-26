-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local PromiseModule = require(PurchasePrompt.Promise)
local PurchaseErrorModule = require(PurchasePrompt.Enums.PurchaseError)
local _ = require(PurchasePrompt.types)

local function expectField(p1, p2)
	-- upvalues: PromiseModule (copy), PurchaseErrorModule (copy)
	return function(Result)
		-- upvalues: p1 (copy), p2 (copy), PromiseModule (upval), PurchaseErrorModule (upval)
		if type(Result) == "table" and type(Result[p1]) == p2 then
			return Result
		else
			return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
		end
	end
end

return function(p1, p2, p3)
	-- upvalues: PromiseModule (copy), PurchaseErrorModule (copy)
	local Data = { friendsAllowed = p3.friendsAllowed }
	
	if #p3.usersToAdd > 0 then
		local UsersToAdd = {}
		
		for _, Value in p3.usersToAdd do
			table.insert(UsersToAdd, (tostring(Value)))
		end
		Data.usersToAdd = UsersToAdd
	end
	local Str = "friendsAllowed"
	local Str1 = "boolean"
	local List = {
		p1.updateVIPServerPermissions(p2, Data):andThen(function(Result)
			-- upvalues: Str (copy), Str1 (copy), PromiseModule (upval), PurchaseErrorModule (upval)
			if type(Result) == "table" and type(Result[Str]) == Str1 then
				return Result
			else
				return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
			end
		end)
	}
	local Name = nil
	
	if p3.name ~= nil then
		local Str2 = "name"
		local ValueType = "string"
		table.insert(List, p1.updateVIPServer(p2, { name = p3.name }):andThen(function(Result)
			-- upvalues: Str2 (copy), ValueType (copy), PromiseModule (upval), PurchaseErrorModule (upval)
			if type(Result) == "table" and type(Result[Str2]) == ValueType then
				return Result
			else
				return PromiseModule.reject(PurchaseErrorModule.UnknownFailure)
			end
		end):andThen(function(Result)
			-- upvalues: Name (ref)
			Name = Result.name
		end))
	end
	return PromiseModule.all(List):andThen(function()
		-- upvalues: Name (ref)
		return Name
	end)
end