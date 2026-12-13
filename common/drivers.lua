local drivers = {}

Drivers = {}

-- Atualiza a lista de jogadores
function drivers.update()
	table.clear(Drivers)
    
	for _, car in ac.iterateCars() do
		table.insert(Drivers, {
			index = car.index,
			name = string.sub(car:driverName(), 1, 15),
			position = car.racePosition,
			lapPosition = car.position,
			look = car.look,
			tyre = car:tyresName(),
			lapCount = car.lapCount,
			lastLapTime = car.previousLapTimeMs,
			bestLapTime = car.bestLapTimeMs,
			isConnected = car.isConnected,
			isRetired = car.isRetired,
			isRaceFinished = car.isRaceFinished,
			isInPitlane = car.isInPitlane,
			logoPath = ac.getFolder(ac.FolderID.ContentCars) .. "\\" .. ac.getCarID(car.index) .. "\\ui\\badge.png",
			nationPath = ac.getFolder(ac.FolderID.Root) .. "\\content\\gui\\NationFlags\\" .. car:driverNationCode() .. ".png",
			carSize = vec2(car.aabbSize.x, car.aabbSize.z)
		})
	end

	table.sort(Drivers, function(a, b)
		return a.position < b.position
	end)
end

return drivers