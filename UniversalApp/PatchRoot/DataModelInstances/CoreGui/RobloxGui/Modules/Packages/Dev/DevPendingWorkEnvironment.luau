local JestEnvironmentLuauModule = require(game:GetService("CorePackages").Packages._Index.JestEnvironmentLuau.JestEnvironmentLuau)
local self = setmetatable({}, { __index = JestEnvironmentLuauModule })
self.__index = self

local function _(Object)
	local Success, Result = pcall(game.GetService, game, "CoreScriptSyncService")
	
	if Success and Result then
		local Success1, Result1 = pcall(Result.GetScriptFilePath, Result, Object)
		
		if Success1 and Result1 then
			return Result1
		end
	end
	return Object:GetFullName()
end

function self.new(p1, p2)
	-- upvalues: JestEnvironmentLuauModule (copy), self (copy)
	local self1 = setmetatable(JestEnvironmentLuauModule.new(p1), self)
	local Callback: (any) -> () = print
	local v1 = "file start: %*"
	local TestPath = p2.testPath
	local Success, Result = pcall(game.GetService, game, "CoreScriptSyncService")
	local FullName = nil
	repeat
		if Success and Result then
			local Success1, Result1 = pcall(Result.GetScriptFilePath, Result, TestPath)
			
			if Success1 and Result1 then
				FullName = Result1
				break
			end
		end
		FullName = TestPath:GetFullName()
	until true
	Callback((v1:format(FullName)))
	self1.rootCursor = 0
	self1.fileRoots = {}
	
	return self1
end

local _ = function()
	local t = {}
	
	for _, child in game:GetService("CoreGui"):GetChildren() do
		t[child] = true
	end
	return t
end

function self:claimRoots()
	local ReactRootsSinceResult = shared.reactRootsSince(self.rootCursor)
	self.rootCursor += #ReactRootsSinceResult
	
	return ReactRootsSinceResult
end

local function lastTest(DescribeBlock)
	-- upvalues: lastTest (copy)
	local Child1 = nil
	for i = #DescribeBlock.children, 1, -1 do
		local Child = DescribeBlock.children[i]
		Child1 = if Child.type == "test" then Child else lastTest(Child)
		
		if Child1 then
			return Child1
		end
	end
	return nil
end

function self:handleTestEvent(_, p1)
	-- upvalues: self (copy), lastTest (copy)
	if p1.name == "test_start" then
		if not self.coreGuiBaseline then
			local CoreGuiBaseline = {}
			
			for _, child in game:GetService("CoreGui"):GetChildren() do
				CoreGuiBaseline[child] = true
			end
			self.coreGuiBaseline = CoreGuiBaseline
		end
		for _, value in self.claimRoots(self) do
			table.insert(self.fileRoots, value)
		end
		return
	elseif p1.name == "test_done" then
		for _, value1 in self.claimRoots(self) do
			if value1.mounted then
				table.insert(p1.test.errors, {
					`A React root was left mounted: call root:unmount() (RTL render unmounts by itself in cleanup)\n{value1.trace}`,
					p1.test.asyncError
				})
			end
		end
		return
	else
		if p1.name == "run_describe_finish" and p1.describeBlock.parent == nil then
			for _, value2 in self.claimRoots(self) do
				table.insert(self.fileRoots, value2)
			end
			local LastTestResult = lastTest(p1.describeBlock)
			
			for _, fileRoot in self.fileRoots do
				if fileRoot.mounted and LastTestResult then
					table.insert(LastTestResult.errors, {
						`A React root was left mounted: call root:unmount() (RTL render unmounts by itself in cleanup) (created outside a test)\n{fileRoot.trace}`,
						LastTestResult.asyncError
					})
				end
			end
			local CoreGuiBaseline = self.coreGuiBaseline
			
			if CoreGuiBaseline and LastTestResult then
				local List = {}
				local t = {}
				
				for _, child1 in game:GetService("CoreGui"):GetChildren() do
					t[child1] = true
				end
				for i in t do
					if not CoreGuiBaseline[i] then
						table.insert(List, `{i.ClassName} {i.Name}`)
					end
				end
				if #List > 0 then
					table.sort(List)
					table.insert(LastTestResult.errors, {
						`CoreGui children were left behind by this file: {table.concat(List, ", ")}. Destroy what a test creates there`,
						LastTestResult.asyncError
					})
				end
			end
		end
	end
end

return self