-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.4ms ]]

local RoactModule = require(script.Parent.Parent.Parent.Roact)
local Module1 = {}
Module1.__index = Module1

function Module1.new(Callback)
	-- upvalues: Module1 (copy)
	local T = {}
	setmetatable(T, { __index = Module1 })
	T.callback = Callback
	T.connected = true
	T.isMock = 231
	
	return T
end

function Module1:Fire(p1)
	if self.connected then
		self.callback(p1)
	end
end

function Module1:Disconnect()
	self.connected = false
end

local Module2 = {}
Module2.__index = Module2

function Module2.new()
	-- upvalues: Module2 (copy)
	local T = {}
	setmetatable(T, { __index = Module2 })
	T.connections = {}
	
	return T
end

function Module2:Connect(Callback)
	-- upvalues: Module1 (copy)
	local NewModule = Module1.new(Callback)
	table.insert(self.connections, NewModule)
	
	return NewModule
end

function Module2.Fire(p1, p2)
	for _, Connection in p1.connections do
		Connection:Fire(p2)
	end
end

local Module = {}
Module.__index = Module

function Module.new(p3, p4, p5)
	-- upvalues: Module (copy)
	local T = {}
	setmetatable(T, { __index = Module })
	T.mockContentProviderProceedWithLoad = false
	T.contentResolved = false
	T.assetFetchStatuses = {}
	T.signals = {}
	T.preloadAsyncCalled = false
	T.isMock = true
	T.ultimatelySuccessfulContentIds = p3 or {}
	T.ultimatelyTimedOutContentIds = p4 or {}
	T.ultimatelyFailedContentIds = p5 or {}
	
	return T
end

function Module:mockReload(p3, p4)
	self.mockContentProviderProceedWithLoad = false
	self:_staggeredProgress(nil, p3, p4 or Enum.AssetFetchStatus.Success)
end

function Module:proceedWithLoad()
	-- upvalues: RoactModule (copy)
	self.mockContentProviderProceedWithLoad = true
	RoactModule.act(function()
		task.wait(0.1)
	end)
end

function Module:_setAssetFetchStatus(p3, Loading)
	self.assetFetchStatuses[p3] = Loading
	
	if self.signals[p3] then
		self.signals[p3]:Fire(Loading)
	end
end

function Module:_staggeredProgress(Callback, p3, Failure)
	self.contentResolved = false
	task.spawn(function()
		-- upvalues: self (copy), p3 (copy), Callback (copy), Failure (copy)
		while true do
			if self.mockContentProviderProceedWithLoad then
				if self.contentResolved then
					break
				end
				self:_setAssetFetchStatus(p3, Enum.AssetFetchStatus.Loading)
				
				if Callback then
					Callback(p3, Enum.AssetFetchStatus.Loading)
				end
				self.contentResolved = true
				self.mockContentProviderProceedWithLoad = false
			end
			task.wait()
		end
		self:_setAssetFetchStatus(p3, Failure)
		
		if Callback then
			Callback(p3, Failure)
		end
		self.mockContentProviderProceedWithLoad = false
	end)
end

function Module:_makeMockSignal()
	-- upvalues: Module2 (copy)
	return (Module2.new())
end

function Module:GetAssetFetchStatusChangedSignal(p4)
	if self.signals[p4] == nil then
		self.signals[p4] = self:_makeMockSignal()
	end
	return self.signals[p4]
end

function Module.GetAssetFetchStatus(p4, p5)
	return if p4.assetFetchStatuses[p5] == nil then Enum.AssetFetchStatus.None else p4.assetFetchStatuses[p5]
end

function Module:PreloadAsync(List, Callback)
	self.preloadAsyncCalled = true
	
	for _, Value in ipairs(List) do
		if self.ultimatelySuccessfulContentIds[Value] then
			self:_staggeredProgress(Callback, Value, Enum.AssetFetchStatus.Success)
		elseif self.ultimatelyTimedOutContentIds[Value] then
			self:_staggeredProgress(Callback, Value, Enum.AssetFetchStatus.TimedOut)
		elseif self.ultimatelyFailedContentIds[Value] then
			self:_staggeredProgress(Callback, Value, Enum.AssetFetchStatus.Failure)
		else
			task.delay(0, function()
				-- upvalues: self (copy), Value (copy), Callback (copy)
				self:_setAssetFetchStatus(Value, Enum.AssetFetchStatus.Success)
				
				if Callback then
					Callback(Value, Enum.AssetFetchStatus.Success)
				end
			end)
		end
	end
end

return Module