-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.4ms ]]

local Parent = script:FindFirstAncestor("GraphQLServer").Parent
local DataLoader = require(Parent.DataLoader).DataLoader
local CryoModule = require(Parent.Cryo)
local FFlagUserProfilePlatformProfile = require(Parent.SharedFlags).FFlagUserProfilePlatformProfile
local FetchProfilesByIdsFunction = require(script.Parent.Parent.connectors.UserProfileConnector).fetchProfilesByIds
local Module = {}
Module.__index = Module
local UserProfilesDataLoaderClearTimeV1 = game:DefineFastInt("UserProfilesDataLoaderClearTime_v1", 15)
local GetFFlagRemoveDataLoaderTimerFunction = require(Parent.SharedFlags).getFFlagRemoveDataLoaderTimer

function Module.new()
	-- upvalues: Module (copy)
	local Config = {
		loader = nil,
		lastTime = 0,
		fieldsSet = {},
		loadersByFields = {},
		dataLoaderOptions = { batchSize = 50, batchDelay = 0 }
	}
	setmetatable(Config, Module)
	
	return Config
end

function convertToSet(List)
	local T = {}
	
	for _, Value in List do
		T[Value] = true
	end
	return T
end

function Module.getFields(p1)
	local List = {}
	
	for i, _ in p1.fieldsSet do
		table.insert(List, i)
	end
	return List
end

function Module:makeDataLoader(p2, p3, p4)
	-- upvalues: CryoModule (copy), DataLoader (copy), FetchProfilesByIdsFunction (copy), FFlagUserProfilePlatformProfile (copy)
	self.fieldsSet = CryoModule.Dictionary.join(self.fieldsSet, convertToSet(p3))
	local p5 = p4 or self.dataLoaderOptions
	
	return DataLoader.new(function(p6)
		-- upvalues: FetchProfilesByIdsFunction (upval), FFlagUserProfilePlatformProfile (upval), p3 (copy), self (copy), p2 (copy)
		return FetchProfilesByIdsFunction(p6, if FFlagUserProfilePlatformProfile then p3 else self:getFields(), p2)
	end, {
		cache = true,
		maxBatchSize = p5.batchSize,
		batchScheduleFn = function(p6)
			-- upvalues: p5 (copy)
			task.delay(p5.batchDelay, p6)
		end
	})
end

function Module:getLoader(p2, Tbl, p3)
	-- upvalues: FFlagUserProfilePlatformProfile (copy), GetFFlagRemoveDataLoaderTimerFunction (copy), UserProfilesDataLoaderClearTimeV1 (copy), CryoModule (copy)
	if FFlagUserProfilePlatformProfile then
		local Copy = table.clone(Tbl)
		table.sort(Copy)
		local Joined = table.concat(Copy, ",")
		local ClockTime = os.clock()
		local LoadersByField = self.loadersByFields[Joined]
		
		if LoadersByField and (GetFFlagRemoveDataLoaderTimerFunction() or not (UserProfilesDataLoaderClearTimeV1 < ClockTime - LoadersByField.lastTime)) then
			return LoadersByField.loader
		else
			local DataLoader = self:makeDataLoader(p2, Copy, p3)
			self.loadersByFields[Joined] = { loader = DataLoader, lastTime = ClockTime }
			
			return DataLoader
		end
	else
		self.fieldsSet = CryoModule.Dictionary.join(self.fieldsSet, convertToSet(Tbl))
		local ClockTime1 = os.clock()
		local IsClockTimeAbove: boolean = not GetFFlagRemoveDataLoaderTimerFunction() and ClockTime1 - self.lastTime > UserProfilesDataLoaderClearTimeV1
		
		if not self.loader or IsClockTimeAbove then
			self.lastTime = ClockTime1
			self.loader = self:makeDataLoader(p2, Tbl, p3)
		end
		return self.loader
	end
end

return Module