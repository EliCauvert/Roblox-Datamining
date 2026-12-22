local Parent = script.Parent.Parent.Parent.Parent
local _ = require(Parent.JestTypes)
local ExpectModule = require(Parent.Expect)
local JestSnapshotModule = require(Parent.JestSnapshot)
local AddSerializer = JestSnapshotModule.addSerializer
local ToMatchSnapshot = JestSnapshotModule.toMatchSnapshot
local ToThrowErrorMatchingSnapshot = JestSnapshotModule.toThrowErrorMatchingSnapshot

return {
	default = function(p1)
		-- upvalues: ExpectModule (copy), ToMatchSnapshot (copy), ToThrowErrorMatchingSnapshot (copy), AddSerializer (copy)
		ExpectModule.setState({ expand = p1.expand })
		ExpectModule.extend({
			toMatchSnapshot = ToMatchSnapshot,
			toThrowErrorMatchingSnapshot = ToThrowErrorMatchingSnapshot
		})
		ExpectModule.addSnapshotSerializer = AddSerializer
		
		return ExpectModule
	end
}