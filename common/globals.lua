-- Nomes das janelas do HUD
WINDOW_NAMES = {
	settings = "CHN Settings",
	pedals = "CHN Pedals",
	pitLane = "CHN Pit Lane",
	sessionLaps = "CHN Session Laps",
	startingLights = "CHN Starting Lights",
	sessionFlags = "CHN Session Flags",
	deltaBar = "CHN Delta Bar",
	map = "CHN Map",
	leaderboard = "CHN Leaderboard",
	tyres = "CHN Tyres",
	fuel = "CHN Fuel",
	radar = "CHN Radar",
}

-- Tempo de execução do aplicativo, atualizado a cada frame
TIMER = 0

-- Atual estado do simulador
SIM = ac.getSim()

-- Carro atualmente focado no simulador
CAR = ac.getCar(SIM.focusedCar)

-- Carro do jogador (índice 0)
MY_CAR = ac.getCar(0)

-- Interface do usuário do simulador
USER_UI = ac.getUI()

-- Tabela de carros atualizada a cada frame
DRIVERS = {}

-- Cores utilizadas no HUD
COLOR = {
	TRANSPARENT = rgbm(1, 1, 1, 0),
	RED = rgbm.from0255(255, 0, 0, 1),
	RED_DARK = rgbm.from0255(200, 0, 0, 1),
	GREEN = rgbm.from0255(90, 212, 51, 1),
	BLUE = rgbm.from0255(0, 89, 208, 1),
	BLUE_SKY = rgbm.from0255(0, 191, 255, 1),
	YELLOW = rgbm.from0255(255, 255, 0, 1),
	YELLOW_DARK = rgbm.from0255(255, 203, 0, 1),
	WHITE = rgbm.from0255(255, 255, 255, 1),
	BLACK = rgbm.from0255(0, 0, 0, 1),
	GRAY = rgbm.from0255(119, 118, 124, 0.3),
	GRAY_BG = rgbm.from0255(55, 55, 63, 0.85),
	GRAY_LIGHT = rgbm.from0255(130, 130, 130, 1),
	WHITE_LINE = rgbm.from0255(255, 255, 255, 0.8),
}

local settings = require("src.settings.settings")
-- Indica se a tela de configurações está ativa ou não
SETTINGS_ACTIVE = false

-- Cor das janelas do HUD definida nas configurações
WINDOWS_COLOR = settings.store.windowsColor

-- Unidade de medida de velocidade selecionada nas configurações (km/h ou mph)
SELECTED_ESPEED = settings.store.selectedSpeed

-- Unidade de medida de temperatura selecionada nas configurações (Celsius ou Fahrenheit)
SELECTED_TEMPERATURE = settings.store.selectedTemperature

-- Medida de combustível selecionada nas configurações (litros ou galões)
SELECTED_FUEL = settings.store.selectedFuel
