-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Module = {}
Module.__index = Module

function Module.new()
	-- upvalues: Module (copy)
	return (setmetatable({ isSorted = false, keys = {} }, Module))
end

function Module:insert(p1)
	table.insert(self.keys, p1)
	self.isSorted = false
end

function Module:setKeys(Keys)
	self.keys = Keys
	self.isSorted = false
end

function Module:finalize()
	if self.isSorted then return end
	table.sort(self.keys)
	local Index = 0
	local v1 = nil
	
	for _, Key in self.keys do
		if Key ~= v1 then
			Index += 1
			self.keys[Index] = Key
			v1 = Key
		end
	end
	for i = Index + 1, #self.keys do
		self.keys[i] = nil
	end
	self.isSorted = true
end

local function findFirstAtOrAfter(Keys, Segment): number
	local A = 1
	local B = #Keys + 1
	while A < B do
		local Floored = math.floor((A + B) / 2)
		
		if Keys[Floored] < Segment then
			A = Floored + 1
		else
			B = Floored
		end
	end
	return A
end

function Module:autocomplete(Segment)
	-- upvalues: findFirstAtOrAfter (copy)
	self:finalize()
	local Keys = {}
	
	for i = findFirstAtOrAfter(self.keys, Segment), #self.keys do
		local Key: string = self.keys[i]
		
		if string.sub(Key, 1, #Segment) ~= Segment then break end
		table.insert(Keys, Key)
	end
	return Keys
end

return Module