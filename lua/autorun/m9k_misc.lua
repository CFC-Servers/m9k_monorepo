--[[
	Diameters for common objects:

	Head hitbox: 8
	Chest hitbox: 14 <-- Default
	Street sign: 24
]]

function M9K_Spread(distance, diameter)
	diameter = diameter or 14

	local inches = (diameter / 2) / 0.75
	local yards = (range / 0.75) / 36
	local MOA = (inches * 100) / yards

	return math.rad(MOA / 60)
end
