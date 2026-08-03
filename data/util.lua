local TFMG_util = {}

--item mass function
	function TFMG_util.rocket_capacity(capacity) --returns a mass corresponding to the number of items wanted in a rocket
    local rocket_capacity = 1000000 --the default rocket lift weight. data.raw["utility-constants"]["default"].rocket_lift_weight
    local weight = rocket_capacity/capacity
	return weight end

return TFMG_util