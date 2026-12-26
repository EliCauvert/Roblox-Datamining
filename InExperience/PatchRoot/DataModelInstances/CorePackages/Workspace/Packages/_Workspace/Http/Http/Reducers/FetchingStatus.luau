-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local UpdateFetchingStatus = require(Http.Actions).UpdateFetchingStatus
local BatchUpdateFetchingStatus = require(Http.Actions).BatchUpdateFetchingStatus
local CryoModule = require(Parent.Cryo)

local function mapStatusToValue(FetchingStatuses)
	-- upvalues: CryoModule (copy)
	local Nones = {}
	
	for _, FetchingStatus in pairs(FetchingStatuses) do
		local Status = FetchingStatus.status
		Nones[FetchingStatus.key] = if Status == nil then CryoModule.None else Status
	end
	return Nones
end

return function(p1, p2)
	-- upvalues: UpdateFetchingStatus (copy), CryoModule (copy), BatchUpdateFetchingStatus (copy), mapStatusToValue (copy)
	local p3 = p1 or {}
	
	if p2.type == UpdateFetchingStatus.name then
		local Status = p2.status
		p3 = CryoModule.Dictionary.join(p3, {
			[p2.key] = if Status == nil then CryoModule.None else Status
		})
	end
	if p2.type == BatchUpdateFetchingStatus.name then
		p3 = CryoModule.Dictionary.join(p3, (mapStatusToValue(p2.fetchingStatuses)))
	end
	return p3
end