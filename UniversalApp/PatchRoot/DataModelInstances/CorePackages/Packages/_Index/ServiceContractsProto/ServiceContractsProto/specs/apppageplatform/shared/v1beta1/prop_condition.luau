return {
	messages = {
		PropCondition = "PropCondition|1,comparison,,m,ComparisonCondition,oneof:kind;2,is_null,,m,IsNullCondition,oneof:kind;3,is_not_null,,m,IsNotNullCondition,oneof:kind;4,and_condition,,m,AndCondition,oneof:kind;5,or_condition,,m,OrCondition,oneof:kind;6,is_empty,,m,IsEmptyCondition,oneof:kind;7,is_not_empty,,m,IsNotEmptyCondition,oneof:kind;8,contains,,m,ContainsCondition,oneof:kind",
		ComparisonCondition = "ComparisonCondition|1,field,,s,,;2,op,,e,ComparisonCondition_Op,;3,string_value,,s,,oneof:kind;4,bool_value,,b,,oneof:kind;5,int32_value,,i,,oneof:kind;6,int64_value,,l,,oneof:kind;7,float_value,,f,,oneof:kind;8,double_value,,d,,oneof:kind;9,binding_path_value,,s,,oneof:kind",
		IsNullCondition = "IsNullCondition|1,field,,s,,",
		IsNotNullCondition = "IsNotNullCondition|1,field,,s,,",
		IsEmptyCondition = "IsEmptyCondition|1,field,,s,,",
		IsNotEmptyCondition = "IsNotEmptyCondition|1,field,,s,,",
		ContainsCondition = "ContainsCondition|1,field,,s,,;2,string_value,,s,,oneof:kind;3,binding_path_value,,s,,oneof:kind",
		AndCondition = "AndCondition|1,conditions,,m,PropCondition,repeated",
		OrCondition = "OrCondition|1,conditions,,m,PropCondition,repeated"
	},
	enums = {
		ComparisonCondition_Op = "OP_INVALID=0,OP_LT=1,OP_LTE=2,OP_GT=3,OP_GTE=4,OP_E=5,OP_NE=6"
	},
	exports = {
		"PropCondition", "ComparisonCondition", "ComparisonCondition_Op",
		"IsNullCondition", "IsNotNullCondition", "IsEmptyCondition",
		"IsNotEmptyCondition", "ContainsCondition", "AndCondition", "OrCondition"
	}
}