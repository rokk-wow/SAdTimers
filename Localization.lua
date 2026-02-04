local addonName = ...
local SAdCore = LibStub("SAdCore-1")
local addon = SAdCore:GetAddon(addonName)

-- English
addon.locale.enEN = {
    optionsTitle = "Options",
    instructionsHeader = "Instructions",
    instructionsText = "To create a timer in a macro, use the following commands:\n\n     /buttontimer <seconds> <spell name>\n\n     /bt <seconds> <spell name>\n\n\nExample:\n\n     /bt 20 Renewing Mist",
    appearanceHeader = "Appearance",
    fontColor = "Font Color",
    fontColorTooltip = "Color of the timer text",
    colorUnder5 = "Color Under 6 Seconds",
    colorUnder5Tooltip = "Color when timer is between 3 and 6 seconds",
    colorUnder3 = "Color Under 3 Seconds",
    colorUnder3Tooltip = "Color when timer is under 3 seconds",
    decimalMode = "Decimal Display",
    decimalModeTooltip = "How to display decimal places",
    decimalWhole = "Whole Numbers",
    decimalAlways = "Show Tenths/Sec",
    decimalUnder2 = "Show Tenths/Sec Under 2 Seconds",
    backgroundColor = "Background Color",
    backgroundColorTooltip = "Background color with transparency"
}

-- Spanish
addon.locale.esES = {
    optionsTitle = "Opciones",
    instructionsHeader = "Instrucciones",
    instructionsText = "Para crear un temporizador en una macro, usa los siguientes comandos:\n\n     /buttontimer <segundos> <nombre del hechizo>\n\n     /bt <segundos> <nombre del hechizo>\n\n\nEjemplo:\n\n     /bt 20 Renewing Mist",
    appearanceHeader = "Apariencia",
    fontColor = "Color de Fuente",
    fontColorTooltip = "Color del texto del temporizador",
    colorUnder5 = "Color Bajo 6 Segundos",
    colorUnder5Tooltip = "Color cuando el temporizador está entre 3 y 6 segundos",
    colorUnder3 = "Color Bajo 3 Segundos",
    colorUnder3Tooltip = "Color cuando el temporizador está bajo 3 segundos",
    decimalMode = "Mostrar Decimales",
    decimalModeTooltip = "Cómo mostrar los decimales",
    decimalWhole = "Números Enteros",
    decimalAlways = "Mostrar Décimas/Seg",
    decimalUnder2 = "Mostrar Décimas/Seg Bajo 2 Segundos",
    backgroundColor = "Color de Fondo",
    backgroundColorTooltip = "Color de fondo con transparencia"
}

addon.locale.esMX = addon.locale.esES

-- Portuguese
addon.locale.ptBR = {
    optionsTitle = "Opções",
    instructionsHeader = "Instruções",
    instructionsText = "Para criar um cronômetro em uma macro, use os seguintes comandos:\n\n     /buttontimer <segundos> <nome do feitiço>\n\n     /bt <segundos> <nome do feitiço>\n\n\nExemplo:\n\n     /bt 20 Renewing Mist",
    appearanceHeader = "Aparência",
    fontColor = "Cor da Fonte",
    fontColorTooltip = "Cor do texto do cronômetro",
    colorUnder5 = "Cor Abaixo de 6 Segundos",
    colorUnder5Tooltip = "Cor quando o cronômetro está entre 3 e 6 segundos",
    colorUnder3 = "Cor Abaixo de 3 Segundos",
    colorUnder3Tooltip = "Cor quando o cronômetro está abaixo de 3 segundos",
    decimalMode = "Exibição Decimal",
    decimalModeTooltip = "Como exibir as casas decimais",
    decimalWhole = "Números Inteiros",
    decimalAlways = "Mostrar Décimos/Seg",
    decimalUnder2 = "Mostrar Décimos/Seg Abaixo de 2 Segundos",
    backgroundColor = "Cor de Fundo",
    backgroundColorTooltip = "Cor de fundo com transparência"
}

-- French
addon.locale.frFR = {
    optionsTitle = "Options",
    instructionsHeader = "Instructions",
    instructionsText = "Pour créer un minuteur dans une macro, utilisez les commandes suivantes:\n\n     /buttontimer <secondes> <nom du sort>\n\n     /bt <secondes> <nom du sort>\n\n\nExemple:\n\n     /bt 20 Renewing Mist",
    appearanceHeader = "Apparence",
    fontColor = "Couleur de Police",
    fontColorTooltip = "Couleur du texte du minuteur",
    colorUnder5 = "Couleur Sous 6 Secondes",
    colorUnder5Tooltip = "Couleur lorsque le minuteur est entre 3 et 6 secondes",
    colorUnder3 = "Couleur Sous 3 Secondes",
    colorUnder3Tooltip = "Couleur lorsque le minuteur est sous 3 secondes",
    decimalMode = "Affichage Décimal",
    decimalModeTooltip = "Comment afficher les décimales",
    decimalWhole = "Nombres Entiers",
    decimalAlways = "Afficher Dixièmes/Sec",
    decimalUnder2 = "Afficher Dixièmes/Sec Sous 2 Secondes",
    backgroundColor = "Couleur de Fond",
    backgroundColorTooltip = "Couleur de fond avec transparence"
}

-- German
addon.locale.deDE = {
    optionsTitle = "Optionen",
    instructionsHeader = "Anleitung",
    instructionsText = "Um einen Timer in einem Makro zu erstellen, verwenden Sie die folgenden Befehle:\n\n     /buttontimer <Sekunden> <Zaubername>\n\n     /bt <Sekunden> <Zaubername>\n\n\nBeispiel:\n\n     /bt 20 Renewing Mist",
    appearanceHeader = "Aussehen",
    fontColor = "Schriftfarbe",
    fontColorTooltip = "Farbe des Timer-Textes",
    colorUnder5 = "Farbe unter 6 Sekunden",
    colorUnder5Tooltip = "Farbe, wenn der Timer zwischen 3 und 6 Sekunden ist",
    colorUnder3 = "Farbe unter 3 Sekunden",
    colorUnder3Tooltip = "Farbe, wenn der Timer unter 3 Sekunden ist",
    decimalMode = "Dezimalanzeige",
    decimalModeTooltip = "Wie Dezimalstellen angezeigt werden",
    decimalWhole = "Ganze Zahlen",
    decimalAlways = "Zehntel/Sek anzeigen",
    decimalUnder2 = "Zehntel/Sek unter 2 Sekunden anzeigen",
    backgroundColor = "Hintergrundfarbe",
    backgroundColorTooltip = "Hintergrundfarbe mit Transparenz"
}

-- Russian
addon.locale.ruRU = {
    optionsTitle = "Настройки",
    instructionsHeader = "Инструкции",
    instructionsText = "Чтобы создать таймер в макросе, используйте следующие команды:\n\n     /buttontimer <секунды> <название заклинания>\n\n     /bt <секунды> <название заклинания>\n\n\nПример:\n\n     /bt 20 Renewing Mist",
    appearanceHeader = "Внешний вид",
    fontColor = "Цвет шрифта",
    fontColorTooltip = "Цвет текста таймера",
    colorUnder5 = "Цвет до 6 секунд",
    colorUnder5Tooltip = "Цвет, когда таймер между 3 и 6 секундами",
    colorUnder3 = "Цвет до 3 секунд",
    colorUnder3Tooltip = "Цвет, когда таймер меньше 3 секунд",
    decimalMode = "Отображение десятичных",
    decimalModeTooltip = "Как отображать десятичные знаки",
    decimalWhole = "Целые числа",
    decimalAlways = "Показывать десятые/сек",
    decimalUnder2 = "Показывать десятые/сек до 2 секунд",
    backgroundColor = "Цвет фона",
    backgroundColorTooltip = "Цвет фона с прозрачностью"
}
