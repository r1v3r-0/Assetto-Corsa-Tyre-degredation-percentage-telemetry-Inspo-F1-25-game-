function script.update(dt)

-- background calculations

end

function script.windowMain(dt)

local function drawTyre(x, y, name, wear)

	wear = math.clamp(wear, 0, 1)

	local percentage = wear * 100

	local colour

	if percentage > 70 then 
		colour = rgbm(0.1, 0.85, 0.35, 1)
	elseif percentage > 40 then 
		colour = rgbm(1, 0.75, 0.1, 1)
	elseif percentage > 20 then
		colour = rgbm(1, 0.35, 0.05, 1)
	else
		colour = rgbm(1, 0.1, 0.1, 1)
	end
	-- tyre background
	ui.drawRectFilled(
		vec2(x, y),
		vec2(x + 50, y + 75),
		rgbm(0.08, 0.08, 0.09, 1),
		8
	)

	-- tyre border
	ui.drawRect(
		vec2(x, y),
		vec2(x + 50, y + 75),
		rgbm(0.35, 0.35, 0.4, 1),
		8,
		ui.CornerFlags.All,
		1
	)
	
	-- percentage
	ui.setCursor(vec2(x + 5, y + 25))
	ui.textColored(
		string.format("%.0f%%", percentage), 
		colour
	)
	
	-- wear bar background
	ui.drawRectFilled(
		vec2(x + 5, y + 58),
		vec2(x + 45, y + 64),
		rgbm(0.25, 0.25, 0.28, 1),
		3
	)

	-- wear bar fill
	ui.drawRectFilled(
		vec2(x + 5, y + 58), 
		vec2(x + 5 + (40 * wear), y + 64), 
		colour, 
		3
	)

end


local car = ac.getCar(0)

local FL = car.wheels[0]
local FR = car.wheels[1] 
local RL = car.wheels[2]
local RR = car.wheels[3]


drawTyre(30, 40, "FL", car.wheels[0].tyreWear)
drawTyre(220, 40, "FR", car.wheels[1].tyreWear)

drawTyre(30, 150, "RL", car.wheels[2].tyreWear)
drawTyre(220, 150, "RR", car.wheels[3].tyreWear)

end 
