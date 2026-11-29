-- DOM NA GRANI / BLUE STUDIO / v4.0
-- Paste into Roblox Studio Command Bar in EDIT mode, then Run.
-- Self-contained: no HTTP, external assets, plugins or loadstring.
assert(game:GetService("RunService"):IsStudio(), "Install in Roblox Studio.")
assert(not game:GetService("RunService"):IsRunning(), "Stop Play before installing.")
local RUNTIME = [====[
local CONFIG = {
    ["version"]="4.0",
    ["hazardCount"]=88,
    ["cycleRounds"]=20,
    ["roundSeconds"]=42,
    ["lobbySeconds"]=18,
    ["prepareSeconds"]=8,
    ["saveInStudio"]=false,
    ["autosaveSeconds"]=60,
    ["detailBudget"]=340,
    ["cosmeticBudget"]=360,
    ["weatherParticles"]=8,
    ["maxProjectiles"]=24,
    ["maxDamagePerStep"]=75,
    ["bloomIntensity"]=0.16,
    ["threatGroups"]={{["id"]="water",["name"]="Вода выходит из берегов"},{["id"]="earth",["name"]="Земля больше не опора"},{["id"]="fire",["name"]="Воздух становится горячим"},{["id"]="electric",["name"]="Шторм набирает силу"},{["id"]="cold",["name"]="Холод меняет правила"},{["id"]="extreme",["name"]="Сценарии на пределе"}},
    ["newDisasters"]={{["id"]="flashflood",["name"]="Паводок",["family"]="water",["risk"]=3,["hint"]="Потоки идут по подсвеченным полосам. Держись между руслами или поднимись выше."},{["id"]="waterspout",["name"]="Водяной смерч",["family"]="water",["risk"]=4,["hint"]="Две водяные воронки обходят арену. Не попадай между ними."},{["id"]="roguewave",["name"]="Волна-убийца",["family"]="water",["risk"]=4,["hint"]="Направление волны меняется. Следи за голубой стеной и ищи высокую крышу."},{["id"]="boilingrain",["name"]="Кипящий ливень",["family"]="water",["risk"]=3,["hint"]="Капли оставляют горячие лужи. Укрывайся и не задерживайся в оранжевых пятнах."},{["id"]="icebergs",["name"]="Ледоход",["family"]="water",["risk"]=3,["hint"]="Льдины таранят всё у земли. Уходи с их пути или забирайся на платформу."},{["id"]="avalanche",["name"]="Снежная лавина",["family"]="earth",["risk"]=4,["hint"]="Снежные массы катятся с края арены. Стена или высокая площадка дадут укрытие."},{["id"]="quicksand",["name"]="Зыбучие пески",["family"]="earth",["risk"]=3,["hint"]="Песчаные круги затягивают. Прыгай и выходи из пятна, пока оно не выросло."},{["id"]="rockspires",["name"]="Каменные иглы",["family"]="earth",["risk"]=3,["hint"]="Из отмеченных кругов вырастут скалы. Отойди до начала подъёма."},{["id"]="subsidence",["name"]="Оседание почвы",["family"]="earth",["risk"]=2,["hint"]="Жёлтые участки наклоняются и проседают. Перебирайся на устойчивое основание."},{["id"]="aftershock",["name"]="Афтершоки",["family"]="earth",["risk"]=4,["hint"]="Три кольца толчков идут по земле. Перепрыгивай каждое кольцо."},{["id"]="firefront",["name"]="Огненный фронт",["family"]="fire",["risk"]=4,["hint"]="В стене пламени есть просвет. Двигайся к нему или поднимайся выше огня."},{["id"]="fumaroles",["name"]="Фумаролы",["family"]="fire",["risk"]=3,["hint"]="Каменные жерла выпускают горячий газ по очереди. Избегай светящихся жерл."},{["id"]="pyroclastic",["name"]="Пирокластический поток",["family"]="fire",["risk"]=5,["hint"]="Раскалённая туча стелется низко. Нужна высокая крыша или преграда на пути потока."},{["id"]="embers",["name"]="Огненные искры",["family"]="fire",["risk"]=3,["hint"]="Искры летят сбоку и поджигают место падения. Прячься за стеной, а не за высотой."},{["id"]="thermalpulse",["name"]="Тепловой импульс",["family"]="fire",["risk"]=4,["hint"]="Перед вспышкой небо светлеет. Успей зайти под крышу до импульса."},{["id"]="balllightning",["name"]="Шаровая молния",["family"]="electric",["risk"]=4,["hint"]="Светящийся шар преследует игрока. Обойди препятствие и не подпускай его близко."},{["id"]="chainlightning",["name"]="Цепная молния",["family"]="electric",["risk"]=4,["hint"]="Разряд перескакивает между близкими игроками. Рассредоточьтесь и уходите из кругов."},{["id"]="staticsquall",["name"]="Статический шквал",["family"]="electric",["risk"]=3,["hint"]="На металлическом полу копится заряд. Перейди на дерево, камень или землю."},{["id"]="drymicroburst",["name"]="Микропорыв",["family"]="electric",["risk"]=4,["hint"]="В круг ударит нисходящий поток. Покинь круг или зайди под крышу."},{["id"]="wallcloud",["name"]="Шкваловый вал",["family"]="electric",["risk"]=4,["hint"]="В движущейся туче есть безопасный проход. Совмести свой путь с просветом."},{["id"]="freezingfog",["name"]="Морозный туман",["family"]="cold",["risk"]=3,["hint"]="Облака холода перемещаются у земли. Выходи из них до сильного переохлаждения."},{["id"]="icicles",["name"]="Ледяные пики",["family"]="cold",["risk"]=3,["hint"]="Сосульки падают из-под крыш. Здесь привычное укрытие может оказаться ловушкой."},{["id"]="whiteout",["name"]="Белая мгла",["family"]="cold",["risk"]=4,["hint"]="Почти ничего не видно. Ищи тёплые светящиеся маяки или укрытие."},{["id"]="snowdrifts",["name"]="Снежные заносы",["family"]="cold",["risk"]=2,["hint"]="Сугробы растут и перекрывают пути. Не стой в круге и ищи другой вход."},{["id"]="sleet",["name"]="Ледяная крупа",["family"]="cold",["risk"]=3,["hint"]="Порывы льда меняют направление. Стены защищают, а попадания ненадолго замедляют."},{["id"]="dustdevils",["name"]="Пыльные вихри",["family"]="extreme",["risk"]=3,["hint"]="По земле бродят маленькие воронки. Между ними есть безопасные промежутки."},{["id"]="lahar",["name"]="Вулканический сель",["family"]="extreme",["risk"]=4,["hint"]="Горячая грязь течёт по разветвлённым руслам. Выходи из тёмных полос."},{["id"]="sulfur",["name"]="Серные озёра",["family"]="extreme",["risk"]=4,["hint"]="Жёлтые лужи медленно расширяются. Планируй путь заранее и держись выше них."},{["id"]="meteorswarm",["name"]="Осколочный поток",["family"]="extreme",["risk"]=4,["hint"]="Метеор раскалывается в воздухе. Уходи из всего большого круга, не только из центра."},{["id"]="meteorimpact",["name"]="Падение астероида",["family"]="extreme",["risk"]=5,["hint"]="Отойди от огромного круга, затем перепрыгни ударную волну. После удара останется огонь."}},
    ["chapterFourDisasters"]={{["id"]="surgecross",["name"]="Перекрёстный прибой",["family"]="water",["risk"]=3,["hint"]="Две волны идут поперёк друг друга. Следи за обоими направлениями и ищи высоту."},{["id"]="tidalbasins",["name"]="Приливные чаши",["family"]="water",["risk"]=3,["hint"]="Вода поднимается только внутри голубых чаш. Дождись отлива или выйди за круг."},{["id"]="rainbomb",["name"]="Водяные бомбы",["family"]="water",["risk"]=3,["hint"]="Огромные капли сбивают с ног и оставляют лужи. Покидай отмеченные круги."},{["id"]="ripcurrent",["name"]="Отбойное течение",["family"]="water",["risk"]=4,["hint"]="Потоки уносят к краю карты. Выходи из русла вбок, а не против течения."},{["id"]="pressurejets",["name"]="Гидравлический прорыв",["family"]="water",["risk"]=4,["hint"]="Струи воды поворачиваются. Прячься за стенами или поднимись над струёй."},{["id"]="groundheave",["name"]="Вспучивание грунта",["family"]="earth",["risk"]=3,["hint"]="Подсвеченная земля скоро поднимется. Отойди от границы плиты перед толчком."},{["id"]="rockdomino",["name"]="Каменное домино",["family"]="earth",["risk"]=4,["hint"]="Скальные столбы падают один за другим. Уходи поперёк их цепочки."},{["id"]="fracturegrid",["name"]="Сетка трещин",["family"]="earth",["risk"]=4,["hint"]="Клетки земли исчезают по очереди. Перебегай во время паузы, пока все плиты вернулись."},{["id"]="cliffburst",["name"]="Обвал карниза",["family"]="earth",["risk"]=4,["hint"]="Сверху падают широкие каменные плиты. После удара обломки станут преградами."},{["id"]="rollingfault",["name"]="Бегущий разлом",["family"]="earth",["risk"]=3,["hint"]="Гребень толчка движется по земле. Перепрыгни его или займи устойчивую площадку."},{["id"]="magmafountains",["name"]="Лавовые фонтаны",["family"]="fire",["risk"]=4,["hint"]="Лава летит по дуге. Следи за местом приземления, а не только за жерлом."},{["id"]="firebrands",["name"]="Горящие балки",["family"]="fire",["risk"]=4,["hint"]="Длинные горящие обломки летят сбоку. Стена поможет пережить удар."},{["id"]="steamcurtain",["name"]="Паровая завеса",["family"]="fire",["risk"]=3,["hint"]="Горячие стены пара то включаются, то гаснут. Проходи через них только в паузу."},{["id"]="firestormcells",["name"]="Огненные очаги",["family"]="fire",["risk"]=4,["hint"]="Кольца огня движутся. Центр и разрыв в кольце безопаснее пламени."},{["id"]="cindercones",["name"]="Шлаковые конусы",["family"]="fire",["risk"]=4,["hint"]="Мини-вулканы растут в отмеченных местах. Отойди до выброса горячих камней."},{["id"]="groundarcs",["name"]="Наземные разряды",["family"]="electric",["risk"]=3,["hint"]="Голубые линии скоро станут разрядами. Отойди или перепрыгни их."},{["id"]="rooftopcharge",["name"]="Грозовые крыши",["family"]="electric",["risk"]=4,["hint"]="Подсвеченные крыши накапливают заряд. Сойди с них до вспышки."},{["id"]="ionrain",["name"]="Ионный дождь",["family"]="electric",["risk"]=3,["hint"]="Под открытым небом опасно стоять на месте. Двигайся или найди укрытие."},{["id"]="forkedbolts",["name"]="Разветвлённая гроза",["family"]="electric",["risk"]=4,["hint"]="Разряды соединяют три точки. Не стой ни в кругах, ни между ними."},{["id"]="stormdome",["name"]="Грозовой купол",["family"]="electric",["risk"]=5,["hint"]="Светлый круг сужается и смещается. Держись внутри него."},{["id"]="icefissures",["name"]="Ледяные разломы",["family"]="cold",["risk"]=3,["hint"]="Лёд трескается, если долго стоять на одной плите. Не задерживайся на месте."},{["id"]="frostflowers",["name"]="Кристаллический иней",["family"]="cold",["risk"]=3,["hint"]="Кристаллы распространяются вокруг очагов. Покинь пятно до его расширения."},{["id"]="hailrings",["name"]="Кольцевой град",["family"]="cold",["risk"]=3,["hint"]="Льдины падают по окружности. Между отмеченными точками остаются проходы."},{["id"]="coldpockets",["name"]="Морозные вспышки",["family"]="cold",["risk"]=3,["hint"]="Белые круги быстро замораживают и замедляют. Выйди из них до отсчёта."},{["id"]="snowrollers",["name"]="Снежные рулоны",["family"]="cold",["risk"]=4,["hint"]="Снежные шары растут во время движения. Уходи с их пути заранее."},{["id"]="windborneglass",["name"]="Стеклянный шквал",["family"]="extreme",["risk"]=3,["hint"]="Окна рассыпаются на осколки. Держись подальше от подсвеченных стёкол."},{["id"]="roofcollapse",["name"]="Обрушение перекрытий",["family"]="extreme",["risk"]=4,["hint"]="Отмеченная крыша скоро рухнет. Покинь её и пространство прямо под ней."},{["id"]="gridfailure",["name"]="Авария энергосети",["family"]="extreme",["risk"]=4,["hint"]="Активируйте лечебный маяк, чтобы вернуть свет и остановить новые скачки напряжения."},{["id"]="debrisorbit",["name"]="Вихрь обломков",["family"]="extreme",["risk"]=4,["hint"]="Обломки кружат на разной высоте. Следи за их траекториями, а не только за воронкой."},{["id"]="supercell",["name"]="Суперячейка",["family"]="extreme",["risk"]=5,["hint"]="Безопасный синий сектор меняется. Перейди в него до окончания предупреждения."}},
    ["maps"]={{["id"]="home",["name"]="Дом на грани",["hint"]="Тёплые окна, сад и знакомая крыша среди непогоды.",["ground"]="#3b5e55",["accent"]="#729ec2",["art"]={["hour"]=17.2,["sky"]={153,181,193},["ambient"]={107,128,151}}},{["id"]="city",["name"]="Пустой квартал",["hint"]="Холодный бетон, вечерние фонари и мосты над улицами.",["ground"]="#485668",["accent"]="#79a4c7",["art"]={["hour"]=17.6,["sky"]={138,162,181},["ambient"]={100,119,143}}},{["id"]="island",["name"]="Остров надежды",["hint"]="Бирюзовая вода, песок и свет далёкого маяка.",["ground"]="#bbab7b",["accent"]="#59a7b7",["art"]={["hour"]=16.4,["sky"]={171,211,218},["ambient"]={122,157,163}}},{["id"]="arctic",["name"]="Полярная станция",["hint"]="Синева льда, снежные вершины и научные модули.",["ground"]="#b8d4de",["accent"]="#73acdc",["art"]={["hour"]=11.4,["sky"]={172,204,228},["ambient"]={122,155,186}}},{["id"]="desert",["name"]="Затерянный оазис",["hint"]="Золотой час, древний камень и тихая вода оазиса.",["ground"]="#c09c61",["accent"]="#d9b66b",["art"]={["hour"]=16.8,["sky"]={232,196,153},["ambient"]={168,142,111}}},{["id"]="forest",["name"]="Лес над землёй",["hint"]="Густая зелень, подвесные мосты и янтарные фонари.",["ground"]="#355343",["accent"]="#7f9d69",["art"]={["hour"]=16.7,["sky"]={156,181,167},["ambient"]={104,133,119}}},{["id"]="factory",["name"]="Сектор 07",["hint"]="Стальные резервуары, тёплый свет и индустриальные галереи.",["ground"]="#4d5860",["accent"]="#d7aa64",["art"]={["hour"]=17.4,["sky"]={156,172,184},["ambient"]={106,126,144}}},{["id"]="harbor",["name"]="Последний причал",["hint"]="Морская дымка, грузовые краны и ряды контейнеров.",["ground"]="#637b83",["accent"]="#7fb8cc",["art"]={["hour"]=16.9,["sky"]={148,185,202},["ambient"]={106,141,161}}},{["id"]="castle",["name"]="Синяя крепость",["hint"]="Каменные башни, синие знамёна и свет на крепостных стенах.",["ground"]="#52634d",["accent"]="#a8b8ba",["art"]={["hour"]=17.2,["sky"]={181,190,190},["ambient"]={129,142,146}}},{["id"]="sky",["name"]="Небесные острова",["hint"]="Светлые террасы, невесомые облака и дороги над пустотой.",["ground"]="#a2c3c2",["accent"]="#abd7de",["art"]={["hour"]=15.4,["sky"]={184,218,236},["ambient"]={130,168,190}}},{["id"]="volcanic",["name"]="Край кальдеры",["hint"]="Тёмный базальт, оранжевые разломы и наблюдательная станция.",["ground"]="#4c4850",["accent"]="#eab072",["art"]={["hour"]=18,["sky"]={180,144,127},["ambient"]={133,113,114}}},{["id"]="railway",["name"]="Нулевой экспресс",["hint"]="Уходящие вдаль рельсы, вагоны и сигналы вечернего депо.",["ground"]="#58636c",["accent"]="#78a7ba",["art"]={["hour"]=17,["sky"]={174,182,187},["ambient"]={124,137,148}}}},
    ["shop"]={{["id"]="boots",["name"]="Быстрые ботинки",["cost"]=120,["description"]="Скорость 20 вместо 16. Навсегда.",["kind"]="permanent"},{["id"]="jump",["name"]="Пружина прыжка",["cost"]=170,["description"]="Более высокий прыжок. Навсегда.",["kind"]="permanent"},{["id"]="medkit",["name"]="Автоаптечка",["cost"]=180,["description"]="+45 HP при низком здоровье, раз за раунд.",["kind"]="permanent"},{["id"]="armor",["name"]="Защитный жилет",["cost"]=220,["description"]="130 HP в начале каждого раунда.",["kind"]="permanent"},{["id"]="regen",["name"]="Регенератор",["cost"]=260,["description"]="Восстановление HP после 6 секунд без урона.",["kind"]="permanent"},{["id"]="parachute",["name"]="Автопарашют",["cost"]=200,["description"]="Замедляет падение. Открывается сам.",["kind"]="permanent"},{["id"]="shield",["name"]="Заряд щита",["cost"]=75,["description"]="Защита на первые 8 секунд следующего раунда.",["kind"]="consumable"},{["id"]="boost",["name"]="Двойные монеты",["cost"]=110,["description"]="Удваивает награду за следующие 3 раунда.",["kind"]="consumable"}},
    ["quests"]={{["id"]="wins",["name"]="Выживи в 3 раундах",["goal"]=3,["reward"]=75},{["id"]="crates",["name"]="Открой 2 ящика",["goal"]=2,["reward"]=55},{["id"]="maps",["name"]="Посети 4 разные карты",["goal"]=4,["reward"]=90}},
    ["achievements"]={{["id"]="first",["name"]="Первый шаг",["reward"]=40},{["id"]="streak",["name"]="Пять подряд",["reward"]=100},{["id"]="veteran",["name"]="Десять побед",["reward"]=100},{["id"]="explorer",["name"]="Шесть горизонтов",["reward"]=120},{["id"]="atlas",["name"]="Весь атлас",["reward"]=250},{["id"]="collector",["name"]="Снабженец",["reward"]=100},{["id"]="storm",["name"]="Сильнее супершторма",["reward"]=150},{["id"]="perfect",["name"]="Идеальные 20",["reward"]=400}}
}
-- Installer-only changes: the website's presentation remains untouched.
CONFIG.gameRevision = "mobile-118"
CONFIG.hazardCount = 118
CONFIG.cosmeticBudget = 240
CONFIG.weatherParticles = 4
CONFIG.maxProjectiles = 18
CONFIG.maxDebris = 56
CONFIG.stateInterval = 0.5
CONFIG.defaultMode = "laboratory"
CONFIG.lab = {offset = {800, 0, 0}, podCount = 8, monsterHealth = 560, monsterSpeed = 10, flightHeight = 2800, flightSpeed = 42}
table.insert(CONFIG.maps, {id = "laboratory", name = "Лаборатория-АЭС", hint = "Постоянная лаборатория. Эксперимент, монстр и эвакуация в космос без таймера.", special = "laboratory", ground = "#596c75", accent = "#80c9cc", art = {hour = 20.5, sky = {118, 145, 172}, ambient = {99, 125, 150}}})
CONFIG.mobileDisasters = {
    {id = "rainspiral", name = "Дождевая спираль", family = "water", risk = 3, hint = "Тяжёлые капли идут по спирали. Смотри на следующий круг и меняй направление."},
    {id = "countertides", name = "Встречные потоки", family = "water", risk = 4, hint = "Потоки сталкиваются в центре. Отходи вбок до столкновения."},
    {id = "floodislands", name = "Затопленные островки", family = "water", risk = 3, hint = "Вода поднимается. Найди крышу или одну из спасательных площадок с лестницей."},
    {id = "stormdrains", name = "Бурные стоки", family = "water", risk = 3, hint = "Стоки затягивают по очереди. Выйди из светящегося круга или перепрыгни его."},
    {id = "floodgates", name = "Прорыв шлюзов", family = "water", risk = 4, hint = "Шлюзы открываются по очереди. Следи за полосами потока и ищи высоту."},
    {id = "seismicchecker", name = "Сейсмические клетки", family = "earth", risk = 3, hint = "Толчок ударит по оранжевым клеткам. Перебеги на спокойный участок или прыгни."},
    {id = "stonehail", name = "Каменный ливень", family = "earth", risk = 3, hint = "Мелкие камни бьют часто. Прочная крыша остановит их."},
    {id = "faultpockets", name = "Локальные землетолчки", family = "earth", risk = 3, hint = "Короткие толчки начинаются в кругах. Прыгай в момент удара или отойди."},
    {id = "cragfall", name = "Падение каменных арок", family = "earth", risk = 4, hint = "Каменные балки рушатся на отмеченные места. Не стой под ними."},
    {id = "ridgeweave", name = "Перекрёстные гребни", family = "earth", risk = 4, hint = "По земле идут два гребня. Перепрыгивай их, не попадая на пересечение."},
    {id = "ashcolumns", name = "Пепельные колонны", family = "fire", risk = 3, hint = "В колоннах копится удушающий пепел. Выйди из облака, чтобы восстановить дыхание."},
    {id = "ignitiongrid", name = "Пожарная сетка", family = "fire", risk = 4, hint = "Клетки загораются после предупреждения. Используй незажжённые промежутки."},
    {id = "lavachannels", name = "Лавовые рукава", family = "fire", risk = 4, hint = "Лава заполняет извилистые русла. Уходи поперёк них, пока поток не разросся."},
    {id = "hotshards", name = "Раскалённые осколки", family = "fire", risk = 3, hint = "Осколки разлетаются веером. Отойди от источника и спрячься за стеной."},
    {id = "heatmirrors", name = "Горячие поверхности", family = "fire", risk = 3, hint = "Подсвеченные крыши раскаляются. Не стой на них, пока они не остынут."},
    {id = "stormbeads", name = "Грозовые бусины", family = "electric", risk = 3, hint = "Небольшие электрические шары движутся по петлям. Не пересекай их траектории."},
    {id = "lightningfences", name = "Электрические завесы", family = "electric", risk = 4, hint = "Завесы включаются по очереди. Пересекай их в паузу или поднимайся выше."},
    {id = "chargedrainbands", name = "Полосы грозы", family = "electric", risk = 4, hint = "Разряды бьют только под движущимися тучами. Выйди из их полосы или найди крышу."},
    {id = "staticbursts", name = "Статические взрывы", family = "electric", risk = 3, hint = "Разряд проходит по цепочке узлов. Отойди от следующего светящегося узла."},
    {id = "chargedmist", name = "Заряженная дымка", family = "electric", risk = 4, hint = "Опасен средний слой воздуха. Держись ниже дымки или выше неё."},
    {id = "icecombs", name = "Ледяные гребёнки", family = "cold", risk = 3, hint = "Гребни льда идут с просветом. Выбирай свободный проход."},
    {id = "snoweddies", name = "Снежные завихрения", family = "cold", risk = 3, hint = "Вихри выбрасывают льдины в стороны. Избегай снарядов и используй укрытия."},
    {id = "iceplates", name = "Скользящие ледяные плиты", family = "cold", risk = 3, hint = "Плиты сдвигают и уносят к краю. Сойди с движущегося льда."},
    {id = "frostbreath", name = "Дыхание мороза", family = "cold", risk = 4, hint = "Холодный поток поворачивается. Спрячься за стеной или заберись над ним."},
    {id = "thermalshock", name = "Температурный перепад", family = "cold", risk = 4, hint = "В жару нужна тень, в холод нужно движение. Следи за сменой фазы."},
    {id = "debrislanes", name = "Коридоры обломков", family = "extreme", risk = 3, hint = "Обломки летят по отмеченным коридорам. Перебегай в свободную полосу."},
    {id = "magneticsquall", name = "Магнитный шквал", family = "extreme", risk = 4, hint = "Металлические части срываются с места. Держись дальше от них."},
    {id = "structuralfatigue", name = "Усталость опор", family = "extreme", risk = 4, hint = "Подсвеченные опоры и крыша над ними скоро обрушатся. Покинь эту часть здания."},
    {id = "ashribbons", name = "Пепельные ленты", family = "extreme", risk = 3, hint = "Полосы пепла извиваются у земли. Пересекай их поперёк или поднимись выше."},
    {id = "calmeye", name = "Блуждающий глаз бури", family = "extreme", risk = 5, hint = "Следуй за спокойным кругом. Работающий маяк притянет и расширит его."}
}
for _, item in ipairs({
    {id = "grip", name = "Шипованные накладки", cost = 190, description = "Замедления не снижают скорость ниже 65% обычной.", kind = "permanent"},
    {id = "weathercoat", name = "Штормовой плащ", cost = 280, description = "На 15% меньше урона от воды и холода.", kind = "permanent"},
    {id = "magnet", name = "Магнит припасов", cost = 260, description = "Автоматически собирает ящики в радиусе 6 студов.", kind = "permanent"},
    {id = "compass", name = "Поисковый компас", cost = 120, description = "Подсвечивает ближайший ящик во время раунда.", kind = "permanent"}
}) do table.insert(CONFIG.shop, item) end
table.insert(CONFIG.quests, {id = "support", name = "Помоги маяку 3 раза", goal = 3, reward = 80})
table.insert(CONFIG.quests, {id = "earned", name = "Заработай 100 монет", goal = 100, reward = 70})
-- DOM NA GRANI 4.0: one server script. Existing v2 profiles are preserved.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Storage = game:GetService("ServerStorage")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local RunService = game:GetService("RunService")
local DataStoreService = game:GetService("DataStoreService")
local world = workspace:WaitForChild("BlueHouse20")
local templates = Storage:WaitForChild("BlueHouse20Maps")
local spawn = world:WaitForChild("Lobby"):WaitForChild("LobbySpawn")
local ORIGIN = world:GetAttribute("Origin")
local V, C = Vector3.new, Color3.fromRGB
local rng = Random.new()
CONFIG.autosaveSeconds = math.clamp(tonumber(CONFIG.autosaveSeconds) or 60, 30, 90)
CONFIG.cosmeticBudget = math.clamp(tonumber(CONFIG.cosmeticBudget) or 360, 100, 700)
CONFIG.weatherParticles = math.clamp(math.floor(tonumber(CONFIG.weatherParticles) or 8), 2, 12)
CONFIG.maxProjectiles = math.clamp(math.floor(tonumber(CONFIG.maxProjectiles) or 24), 8, 40)
CONFIG.maxDamagePerStep = math.clamp(tonumber(CONFIG.maxDamagePerStep) or 75, 30, 100)
CONFIG.maxDebris = math.clamp(math.floor(tonumber(CONFIG.maxDebris) or 56), 16, 85)
CONFIG.stateInterval = math.clamp(tonumber(CONFIG.stateInterval) or 0.5, 0.3, 2)
local ROUND_SECONDS, INTERMISSION, PREPARE = CONFIG.roundSeconds, CONFIG.lobbySeconds, CONFIG.prepareSeconds
local CYCLE = CONFIG.cycleRounds
local arena = world:WaitForChild("Arena")
local effects = Instance.new("Folder")
effects.Name = "DisasterEffects"
effects.Parent = world
local roundItems = Instance.new("Folder")
roundItems.Name = "RoundItems"
roundItems.Parent = world
local participants, boundPlayers, cycleWins = {}, {}, {}
local currentRound, phase = 0, "lobby"
local currentMap, modeName = arena:GetAttribute("MapName"), "КЛАССИКА"
local closing, roundSerial = false, 0
local mapSpawns, mapDamage = {}, {}
local Progress = {profiles = {}, store = nil}
local Lobby = {votes = {}, options = {}, terminals = {}, recent = {}, obby = {}}
local Lab = {origin = world:GetAttribute("LabOrigin"), state = "idle", incident = 1, pods = {}, flights = {}, cars = {}, officers = {}, rubble = {}, awarded = {}, clock = 0, policeState = "none", serial = 0}
local Network = {ready = {}, sentAt = {}, signature = {}, requests = {}, catalogAt = {}}
local previousNetwork = ReplicatedStorage:FindFirstChild("BlueHouse20Network")
assert(not previousNetwork or previousNetwork:GetAttribute("BlueHouseGenerated"), "Network name belongs to another system")
if previousNetwork then previousNetwork:Destroy() end
Network.folder = Instance.new("Folder")
Network.folder.Name = "BlueHouse20Network"
Network.folder:SetAttribute("BlueHouseGenerated", true)
Network.folder.Parent = ReplicatedStorage
Network.bridge = Instance.new("RemoteEvent")
Network.bridge.Name = "Bridge"
Network.bridge.Parent = Network.folder
local Threat = {frame = 0, elapsed = 0, active = nil, scale = 1, damage = {}, sources = {}, slows = {}, alerts = {}, cover = {}, cache = {parts = {}, roofs = {}, grounds = {}, destructibles = {}, metals = {}}}
Threat.solids = Instance.new("Folder")
Threat.solids.Name = "TemporaryCover"
Threat.solids.Parent = world
local refreshHUD
local released = 0
local hudState = {title = "ДОМ НА ГРАНИ", hint = "Следующий раунд скоро начнётся.", seconds = 0, progress = 1}
local originalLighting = {}
for _, key in ipairs({"ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "FogColor", "FogStart", "FogEnd", "ExposureCompensation", "EnvironmentDiffuseScale", "EnvironmentSpecularScale"}) do originalLighting[key] = Lighting[key] end
local originalWind = workspace.GlobalWind
local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
local originalAtmosphere = atmosphere and {Density = atmosphere.Density, Haze = atmosphere.Haze, Color = atmosphere.Color, Decay = atmosphere.Decay, Glare = atmosphere.Glare, Offset = atmosphere.Offset} or nil
local tint = Instance.new("ColorCorrectionEffect")
tint.Name = "BlueHouseWeather"
tint.Parent = Lighting
local Visual = {ambient = nil}
local bloom = Instance.new("BloomEffect")
bloom.Name = "BlueHouseBloom"
bloom.Intensity = math.clamp(tonumber(CONFIG.bloomIntensity) or 0.16, 0, 0.35)
bloom.Size, bloom.Threshold, bloom.Enabled = 24, 0.95, false
bloom.Parent = Lighting

local disasters = {
    {id = "quake", name = "Землетрясение", hint = "Подпрыгивай во время толчков. Держись подальше от падающих стен."},
    {id = "flood", name = "Наводнение", hint = "Вода поднимается. Ищи лестницу и забирайся выше."},
    {id = "tornado", name = "Торнадо", hint = "Не приближайся к воронке. Следи, куда она движется."},
    {id = "meteor", name = "Метеоритный дождь", hint = "Уходи из оранжевых кругов. Крыша не выдержит прямого попадания."},
    {id = "lightning", name = "Гроза", hint = "Синие круги предупреждают об ударе. Не стой на крыше."},
    {id = "tsunami", name = "Цунами", hint = "Большая волна идёт с севера. Срочно поднимайся на крышу."},
    {id = "wildfire", name = "Лесной пожар", hint = "Огонь распространяется по участку. Не наступай на горящие места."},
    {id = "acid", name = "Кислотный дождь", hint = "Прячься под целой крышей. Открытое небо опасно."},
    {id = "blizzard", name = "Метель", hint = "Оставайся под крышей. На улице быстро замерзаешь."},
    {id = "sand", name = "Песчаная буря", hint = "Ветер несёт песок. Укройся внутри дома."},
    {id = "volcano", name = "Извержение вулкана", hint = "Избегай раскалённых камней и луж лавы после попадания."},
    {id = "lava", name = "Подъём лавы", hint = "Пол становится лавой. Поднимайся на второй этаж или крышу."},
    {id = "hail", name = "Град", hint = "Крупные льдины падают с неба. Найди прочное укрытие."},
    {id = "landslide", name = "Оползень", hint = "Валуны катятся с запада. Поднимайся выше первого этажа."},
    {id = "sinkhole", name = "Провалы грунта", hint = "Оранжевая земля скоро исчезнет. Перебегай на целые участки."},
    {id = "heat", name = "Аномальная жара", hint = "На солнце растёт перегрев. Остывай в тени дома."},
    {id = "freeze", name = "Ледяной фронт", hint = "Синяя волна замораживает всё снаружи. Укройся в доме."},
    {id = "gas", name = "Вулканический газ", hint = "Ядовитый туман стелется низко. Поднимайся на второй этаж."},
    {id = "hurricane", name = "Ураган", hint = "Сильный ветер и летящие обломки. Держись внутри дома."},
    {id = "superstorm", name = "Супершторм", hint = "Финал: ветер, молнии и вода. Следи за кругами и уровнем воды.", duration = 55},
    {id = "ash", name = "Пеплопад", hint = "Пепел опасен на открытом воздухе. Найди крышу и следи за её целостностью."},
    {id = "rockfall", name = "Камнепад", hint = "Серые круги отмечают падающие глыбы. Отходи от места удара."},
    {id = "mudflow", name = "Селевой поток", hint = "Грязевая волна сбивает с ног. Поднимись выше первого этажа."},
    {id = "whirlpool", name = "Водоворот", hint = "Воронка затягивает тех, кто внизу. Спасайся на высокой платформе."},
    {id = "geyser", name = "Гейзеры", hint = "Голубые круги скоро станут струями кипятка. Не стой над ними."},
    {id = "fissure", name = "Тектонический разлом", hint = "Светящаяся полоса расколет землю. Перейди на другую сторону заранее."},
    {id = "firewhirl", name = "Огненный вихрь", hint = "Воронка оставляет огонь. Избегай её пути и горящих следов."},
    {id = "airburst", name = "Воздушный взрыв", hint = "От ударной волны спасают стены или высокая крыша."},
}
for _, disaster in ipairs(CONFIG.newDisasters) do table.insert(disasters, disaster) end
for _, disaster in ipairs(CONFIG.chapterFourDisasters) do table.insert(disasters, disaster) end
for _, disaster in ipairs(CONFIG.mobileDisasters) do table.insert(disasters, disaster) end
local disasterById = {}
local legacyFamilies = {quake = "earth", flood = "water", tornado = "electric", meteor = "extreme", lightning = "electric", tsunami = "water", wildfire = "fire", acid = "fire", blizzard = "cold", sand = "electric", volcano = "fire", lava = "fire", hail = "cold", landslide = "earth", sinkhole = "earth", heat = "fire", freeze = "cold", gas = "fire", hurricane = "electric", superstorm = "extreme", ash = "fire", rockfall = "earth", mudflow = "water", whirlpool = "water", geyser = "water", fissure = "earth", firewhirl = "fire", airburst = "extreme"}
local classicRisk = {meteor = 4, tsunami = 4, tornado = 4, volcano = 4, hurricane = 4, superstorm = 5, firewhirl = 4}
local terrainChanges = {sinkhole = true, fissure = true, subsidence = true, groundheave = true, fracturegrid = true, rollingfault = true, icefissures = true}
for _, disaster in ipairs(disasters) do
    assert(not disasterById[disaster.id], "Duplicate disaster: " .. disaster.id)
    disaster.family = disaster.family or legacyFamilies[disaster.id] or "extreme"
    disaster.risk = disaster.risk or classicRisk[disaster.id] or 3
    disaster.terrainChange = terrainChanges[disaster.id] or false
    disasterById[disaster.id] = disaster
end

local function characterParts(player)
    local character = player.Character
    if not character then return nil end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not humanoid or not root or humanoid.Health <= 0 then return nil end
    return character, humanoid, root
end
local function hurt(humanoid, amount, cause)
    local character = humanoid.Parent
    local player = character and Players:GetPlayerFromCharacter(character)
    if not player or participants[player] ~= character or humanoid.Health <= 0 or character:FindFirstChildOfClass("ForceField") then return end
    local profile = Progress.profiles[player]
    if not cause and profile and profile.data.Owned.weathercoat and Threat.active and (Threat.active.family == "water" or Threat.active.family == "cold") then amount = amount * 0.85 end
    local budget = Threat.damage[player]
    if not budget or budget.frame ~= Threat.frame then budget = {frame = Threat.frame, value = 0}; Threat.damage[player] = budget end
    amount = math.clamp(amount * Threat.scale, 0, math.max(0, CONFIG.maxDamagePerStep - budget.value))
    if amount <= 0 then return end
    if profile and profile.round and profile.data.Owned.medkit and not profile.round.medicineUsed and humanoid.Health - amount <= 35 then
        profile.round.medicineUsed = true
        humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + math.max(0, 45 - amount))
        amount = math.max(0, amount - 45)
        Progress.notice(profile, "Автоаптечка: экстренное восстановление при ударе.")
    end
    local before = humanoid.Health
    local source = cause or (Threat.active and Threat.active.name) or "Опасность на арене"
    if amount > 0 then Threat.sources[player] = {name = source, time = os.clock()} end
    humanoid:TakeDamage(amount)
    local taken = math.max(0, before - humanoid.Health)
    budget.value = budget.value + taken
    if profile and profile.round and taken > 0 then
        profile.round.lastDamage = os.clock()
        profile.round.damageTaken = (profile.round.damageTaken or 0) + taken
    end
end
local function lobbyTeleport(player, heal)
    if player:GetAttribute("BlueMode") ~= "classic" then return end
    local character, humanoid, root = characterParts(player)
    if not character then return end
    root.AssemblyLinearVelocity = V(0, 0, 0)
    root.AssemblyAngularVelocity = V(0, 0, 0)
    character:PivotTo(CFrame.new(spawn.Position + V(rng:NextNumber(-8, 8), 4, rng:NextNumber(-5, 5))))
    humanoid.WalkSpeed = 16
    humanoid.JumpPower = 50
    humanoid.JumpHeight = 7.2
    humanoid.MaxHealth = 100
    for _, child in ipairs(character:GetChildren()) do
        if child:GetAttribute("BlueEquipment") then child:Destroy() end
    end
    if heal then humanoid.Health = humanoid.MaxHealth end
end
local function eachAlive(callback)
    for player, character in pairs(participants) do
        local current, humanoid, root = characterParts(player)
        if player.Parent == Players and current == character then callback(player, humanoid, root, character) end
    end
end
local function aliveCount()
    local count = 0
    eachAlive(function() count = count + 1 end)
    return count
end
local function horizontal(a, b)
    local delta = a - b
    return math.sqrt(delta.X * delta.X + delta.Z * delta.Z)
end
local function queryParams()
    if not Threat.params then
        Threat.params = RaycastParams.new()
        Threat.params.FilterType = Enum.RaycastFilterType.Include
        Threat.params.FilterDescendantsInstances = {arena, Threat.solids}
    end
    return Threat.params
end
local function sheltered(root)
    local cached = Threat.cover[root]
    if cached and cached.frame == Threat.frame and os.clock() - cached.at < 0.2 then return cached.covered end
    local covered = workspace:Raycast(root.Position + V(0, 2.5, 0), V(0, 95, 0), queryParams()) ~= nil
    Threat.cover[root] = {frame = Threat.frame, covered = covered, at = os.clock()}
    return covered
end
local function surfaceAt(x, z)
    local result = workspace:Raycast(ORIGIN + V(x, 110, z), V(0, -145, 0), queryParams())
    return result and result.Position or ORIGIN + V(x, 0, z)
end
local function targetPoint()
    local choices = {}
    eachAlive(function(_, _, root) table.insert(choices, root.Position - ORIGIN) end)
    if #choices > 0 and rng:NextNumber() < 0.65 then
        local p = choices[rng:NextInteger(1, #choices)]
        return surfaceAt(math.clamp(p.X + rng:NextNumber(-10, 10), -62, 62), math.clamp(p.Z + rng:NextNumber(-10, 10), -62, 62))
    end
    return surfaceAt(rng:NextNumber(-57, 57), rng:NextNumber(-57, 57))
end
local function uiText(parent, name, text, position, size, fontSize, color, alignment)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Text = text
    label.Position = position
    label.Size = size
    label.TextSize = fontSize
    label.TextColor3 = color
    label.Font = Enum.Font.GothamMedium
    label.BackgroundTransparency = 1
    label.TextWrapped = true
    label.TextXAlignment = alignment or Enum.TextXAlignment.Center
    label.Parent = parent
    return label
end
refreshHUD = function(player, force)
    if closing or not Network.bridge.Parent or player.Parent ~= Players or not Network.ready[player] then return end
    local now = os.clock()
    if not force and now - (Network.sentAt[player] or -10) < CONFIG.stateInterval then return end
    local profile = Progress.profiles[player]
    local playing = player:GetAttribute("BluePlaying") == true
    local packet = {title = hudState.title, hint = hudState.hint, seconds = hudState.seconds, progress = hudState.progress, phase = phase, round = math.max(1, currentRound), total = CYCLE, map = currentMap, mode = modeName, playing = playing, afk = player:GetAttribute("BlueAFK") == true, ready = profile and profile.ready or false, risk = Threat.currentRisk or 3, stats = {}, quests = {}, votes = {}, voteId = Lobby.voteEpoch or 0}
    packet.gameMode = player:GetAttribute("BlueMode") or CONFIG.defaultMode
    local _, _, root = characterParts(player)
    if root then
        local relative = root.Position - ORIGIN
        packet.inLobby = not playing and math.abs(relative.X) < 62 and relative.Z > 147 and relative.Z < 253 and relative.Y > 30 and relative.Y < 68
        if playing then
            packet.protection = sheltered(root) and "крыша" or "открыто"
            if (player:GetAttribute("BlueWarmUntil") or 0) > now then packet.protection = "тепло" end
            if Lobby.generator and Lobby.generator.active and (root.Position - Lobby.generator.part.Position).Magnitude < 12 then packet.protection = "маяк +HP" end
            local air = player:GetAttribute("BlueAir")
            if air and air > 45 then packet.protection = "пепел " .. math.floor(air) .. "%" end
            if Threat.alerts[player] then packet.alert = math.max(0, math.floor(Threat.alerts[player].remaining * 10) / 10) end
        end
    end
    if packet.gameMode ~= "classic" and Lab.makePacket then Lab.makePacket(player, packet) end
    local counts = {}
    for voter, id in pairs(Lobby.votes) do if voter.Parent == Players and not voter:GetAttribute("BlueAFK") then counts[id] = (counts[id] or 0) + 1 end end
    local signature = {packet.gameMode, packet.phase, tostring(packet.round), packet.title, packet.hint, tostring(packet.seconds), tostring(packet.playing), tostring(packet.afk), packet.protection or "", tostring(packet.alert), tostring(packet.inLobby)}
    if packet.lab then table.insert(signature, packet.lab.state .. ":" .. packet.lab.police .. ":" .. packet.lab.monsterHealth .. ":" .. tostring(packet.lab.canLeave)) end
    if packet.flight then table.insert(signature, packet.flight.name .. ":" .. packet.flight.stage .. ":" .. packet.flight.distance) end
    if packet.gameMode == "classic" then
        for _, option in ipairs(Lobby.options) do
            table.insert(packet.votes, {id = option.id, name = option.name, count = counts[option.id] or 0})
            table.insert(signature, option.id .. tostring(counts[option.id] or 0))
        end
        packet.environment = {clock = Lighting.ClockTime, brightness = Lighting.Brightness, ambient = Lighting.Ambient, outdoor = Lighting.OutdoorAmbient, fogColor = Lighting.FogColor, fogStart = Lighting.FogStart, fogEnd = Lighting.FogEnd, exposure = Lighting.ExposureCompensation, atmosphere = atmosphere and {density = atmosphere.Density, haze = atmosphere.Haze, color = atmosphere.Color, decay = atmosphere.Decay, glare = atmosphere.Glare, offset = atmosphere.Offset} or nil}
    end
    if profile and profile.ready then
        if (profile.messageUntil or 0) <= now and #profile.messages > 0 then
            profile.message, profile.messageUntil = table.remove(profile.messages, 1), now + 3
            profile.noticeSeq = (profile.noticeSeq or 0) + 1
        end
        local data = profile.data
        packet.stats = {coins = data.Coins, level = Progress.level(data.XP), xp = data.XP, wins = data.Wins, owned = data.Owned, mastered = data.Disasters, shields = data.Shields, boost = data.Boost, saveStatus = profile.saveStatus}
        for _, quest in ipairs(CONFIG.quests) do
            local value = quest.id == "maps" and Progress.count(data.Daily.Maps) or (data.Daily[quest.id] or 0)
            table.insert(packet.quests, {id = quest.id, name = quest.name, current = math.min(value, quest.goal), goal = quest.goal, reward = quest.reward, claimed = data.Daily.Claimed[quest.id] == true})
            table.insert(signature, quest.id .. tostring(value) .. tostring(data.Daily.Claimed[quest.id]))
        end
        if (profile.messageUntil or 0) > now then packet.notice = {id = profile.noticeSeq or 0, text = profile.message, remaining = profile.messageUntil - now} end
        table.insert(signature, table.concat({tostring(data.Coins), tostring(data.XP), tostring(data.Wins), tostring(data.Shields), tostring(data.Boost), tostring(Progress.count(data.Owned)), tostring(Progress.count(data.Disasters)), profile.saveStatus, tostring(profile.noticeSeq)}, ":"))
    else table.insert(signature, "loading") end
    local key = table.concat(signature, "|")
    if not force and Network.signature[player] == key then return end
    Network.sentAt[player], Network.signature[player] = now, key
    Network.bridge:FireClient(player, "state", packet)
end
local function setHUD(title, hint, seconds, progress)
    hudState = {title = title, hint = hint, seconds = seconds or 0, progress = progress or 0}
    for _, player in ipairs(Players:GetPlayers()) do
        refreshHUD(player)
        if player:GetAttribute("BlueMode") == "classic" and not player:GetAttribute("BluePlaying") then
            local _, _, root = characterParts(player)
            if root and root.Position.Y < ORIGIN.Y + 22 then lobbyTeleport(player, true) end
        end
    end
end
function Progress.number(value, fallback, maximum)
    if type(value) ~= "number" or value ~= value or value == math.huge or value == -math.huge then return fallback or 0 end
    return math.floor(math.clamp(value, 0, maximum or 1000000000))
end
function Progress.count(values)
    local count = 0
    for _, value in pairs(values or {}) do if value == true then count = count + 1 end end
    return count
end
function Progress.level(xp)
    return 1 + math.floor(math.sqrt(math.max(0, xp) / 70))
end
function Progress.sanitize(raw)
    raw = type(raw) == "table" and raw or {}
    local data = {Coins = Progress.number(raw.Coins, 80), XP = Progress.number(raw.XP), Wins = Progress.number(raw.Wins), Streak = Progress.number(raw.Streak), Best = Progress.number(raw.Best), Cycles = Progress.number(raw.Cycles), Crates = Progress.number(raw.Crates), StormWins = Progress.number(raw.StormWins), Shields = Progress.number(raw.Shields, 0, 3), Boost = Progress.number(raw.Boost, 0, 9), Owned = {}, Maps = {}, Achievements = {}, Disasters = {}}
    for _, item in ipairs(CONFIG.shop) do
        if item.kind == "permanent" and type(raw.Owned) == "table" and raw.Owned[item.id] == true then data.Owned[item.id] = true end
    end
    for _, item in ipairs(CONFIG.maps) do
        if type(raw.Maps) == "table" and raw.Maps[item.id] == true then data.Maps[item.id] = true end
    end
    for _, item in ipairs(CONFIG.achievements) do
        if type(raw.Achievements) == "table" and raw.Achievements[item.id] == true then data.Achievements[item.id] = true end
    end
    for _, item in ipairs(disasters) do
        if type(raw.Disasters) == "table" and raw.Disasters[item.id] == true then data.Disasters[item.id] = true end
    end
    local today = math.floor(os.time() / 86400)
    local daily = type(raw.Daily) == "table" and raw.Daily.Day == today and raw.Daily or {}
    data.Daily = {Day = today, wins = Progress.number(daily.wins), crates = Progress.number(daily.crates), support = Progress.number(daily.support), earned = Progress.number(daily.earned), Maps = {}, Claimed = {}}
    for _, item in ipairs(CONFIG.maps) do
        if type(daily.Maps) == "table" and daily.Maps[item.id] == true then data.Daily.Maps[item.id] = true end
    end
    for _, item in ipairs(CONFIG.quests) do
        if type(daily.Claimed) == "table" and daily.Claimed[item.id] == true then data.Daily.Claimed[item.id] = true end
    end
    return data
end
function Progress.day(profile)
    local today = math.floor(os.time() / 86400)
    if profile.data.Daily.Day ~= today then profile.data.Daily = {Day = today, wins = 0, crates = 0, support = 0, earned = 0, Maps = {}, Claimed = {}} end
end
function Progress.sync(profile)
    local player, data = profile.player, profile.data
    if player.Parent ~= Players then return end
    local stats = player:FindFirstChild("leaderstats")
    if stats then
        stats["Монеты"].Value = data.Coins
        stats["Уровень"].Value = Progress.level(data.XP)
        stats["Выживания"].Value = data.Wins
        stats["Серия"].Value = data.Streak
        stats["Циклы"].Value = data.Cycles
    end
    if refreshHUD then refreshHUD(player) end
end
function Progress.notice(profile, text)
    if not profile or profile.closing then return end
    if (profile.messageUntil or 0) > os.clock() then
        if #profile.messages < 3 then table.insert(profile.messages, text) end
    else
        profile.message, profile.messageUntil = text, os.clock() + 3
        profile.noticeSeq = (profile.noticeSeq or 0) + 1
    end
    if refreshHUD then refreshHUD(profile.player) end
end
function Progress.check(profile)
    Progress.day(profile)
    local data = profile.data
    for _, quest in ipairs(CONFIG.quests) do
        local value = quest.id == "maps" and Progress.count(data.Daily.Maps) or data.Daily[quest.id]
        if not data.Daily.Claimed[quest.id] and value >= quest.goal then
            data.Daily.Claimed[quest.id] = true
            data.Coins = data.Coins + quest.reward
            Progress.notice(profile, "Задание выполнено: " .. quest.name .. "! +" .. quest.reward .. " монет")
        end
    end
    local eligible = {first = data.Wins >= 1, streak = data.Streak >= 5, veteran = data.Wins >= 10, explorer = Progress.count(data.Maps) >= 6, atlas = Progress.count(data.Maps) >= #CONFIG.maps, collector = data.Crates >= 10, storm = data.StormWins >= 1, perfect = data.Cycles >= 1}
    for _, achievement in ipairs(CONFIG.achievements) do
        if eligible[achievement.id] and not data.Achievements[achievement.id] then
            data.Achievements[achievement.id] = true
            data.Coins = data.Coins + achievement.reward
            Progress.notice(profile, "Достижение: " .. achievement.name .. "! +" .. achievement.reward .. " монет")
        end
    end
end
function Progress.reward(profile, coins, xp)
    if not profile or not profile.ready or profile.closing then return end
    local before = Progress.level(profile.data.XP)
    Progress.day(profile)
    profile.data.Daily.earned = profile.data.Daily.earned + coins
    profile.data.Coins = math.min(1000000000, profile.data.Coins + coins)
    profile.data.XP = math.min(1000000000, profile.data.XP + xp)
    Progress.check(profile)
    if Progress.level(profile.data.XP) > before then Progress.notice(profile, "Новый уровень: " .. Progress.level(profile.data.XP)) end
    Progress.sync(profile)
end
function Progress.speed(player)
    local profile = Progress.profiles[player]
    return profile and profile.data.Owned.boots and 20 or 16
end
function Progress.prepare(player, humanoid, root, character)
    local profile = Progress.profiles[player]
    if not profile or not profile.ready then return end
    local data = profile.data
    humanoid.MaxHealth = data.Owned.armor and 130 or 100
    humanoid.Health = humanoid.MaxHealth
    humanoid.WalkSpeed = Progress.speed(player)
    humanoid.JumpPower = data.Owned.jump and 62 or 50
    humanoid.JumpHeight = data.Owned.jump and 10.5 or 7.2
    profile.round = {serial = roundSerial, lastHealth = humanoid.Health, lastDamage = os.clock(), medicineUsed = false, boosted = data.Boost > 0, spentShield = data.Shields > 0, damageTaken = 0, crates = 0, support = 0}
    profile.obbyIndex = 0
    if data.Boost > 0 then data.Boost = data.Boost - 1 end
    if data.Shields > 0 then
        data.Shields = data.Shields - 1
        local shield = Instance.new("ForceField")
        shield.Name = "BlueRoundShield"
        shield:SetAttribute("BlueEquipment", true)
        shield.Parent = character
        Debris:AddItem(shield, PREPARE + 8)
    end
    if data.Owned.parachute then
        local canopy = Instance.new("Part")
        canopy.Name = "BlueParachute"
        canopy:SetAttribute("BlueEquipment", true)
        canopy.Shape = Enum.PartType.Cylinder
        canopy.Size = V(0.35, 6, 6)
        canopy.CFrame = root.CFrame * CFrame.new(0, 4.6, 0) * CFrame.Angles(0, 0, math.pi / 2)
        canopy.Color = C(68, 137, 255)
        canopy.Material = Enum.Material.Neon
        canopy.Transparency = 1
        canopy.Massless = true
        canopy.CanCollide = false
        canopy.CanTouch = false
        canopy.CanQuery = false
        canopy.Parent = character
        local weld = Instance.new("WeldConstraint")
        weld.Part0, weld.Part1 = root, canopy
        weld.Parent = canopy
    end
    Progress.day(profile)
    local id = arena:GetAttribute("MapId")
    data.Maps[id], data.Daily.Maps[id] = true, true
    Progress.check(profile)
    Progress.sync(profile)
end
function Progress.tick(dt)
    eachAlive(function(player, humanoid, root, character)
        local profile = Progress.profiles[player]
        local state = profile and profile.round
        if not state or state.serial ~= roundSerial then return end
        if humanoid.Health < state.lastHealth - 0.01 then state.lastDamage = os.clock() end
        if profile.data.Owned.medkit and not state.medicineUsed and humanoid.Health <= 35 then
            state.medicineUsed = true
            humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + 45)
            Progress.notice(profile, "Автоаптечка: +45 HP. Следующая будет в новом раунде.")
        end
        if profile.data.Owned.regen and os.clock() - state.lastDamage >= 6 then humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + 2 * dt) end
        state.lastHealth = humanoid.Health
        local canopy = character:FindFirstChild("BlueParachute")
        if canopy then
            local velocity = root.AssemblyLinearVelocity
            local falling = velocity.Y < -23 and humanoid.FloorMaterial == Enum.Material.Air
            canopy.Transparency = falling and 0.2 or 1
            if velocity.Y < -26 then root.AssemblyLinearVelocity = V(velocity.X, -24, velocity.Z) end
        end
    end)
end

-- Session leases prevent an older server from overwriting a newer save.
function Progress.save(profile, release)
    if profile.released then return true end
    if not profile.ready or not profile.writable or not Progress.store then return false end
    if release then profile.releaseRequested = true end
    local waitingUntil = os.clock() + 20
    while profile.saving and os.clock() < waitingUntil do task.wait(0.1) end
    if profile.saving then return false end
    if profile.released then return true end
    profile.saving = true
    local saved = false
    for attempt = 1, 3 do
        local finish = release or profile.releaseRequested
        local snapshot = Progress.sanitize(profile.data)
        local success, result = pcall(function()
            return Progress.store:UpdateAsync("player_" .. profile.player.UserId, function(old)
                if type(old) ~= "table" or type(old.Session) ~= "table" or old.Session.id ~= profile.token then return nil end
                return {Schema = 2, Data = snapshot, Session = not finish and {id = profile.token, expires = os.time() + 180} or nil}
            end)
        end)
        if success and result then
            saved = true
            profile.released = finish or false
            profile.saveStatus = "ПРОГРЕСС СОХРАНЁН"
            break
        elseif success then
            profile.writable = false
            profile.saveStatus = "СЕССИЯ БЕЗ СОХРАНЕНИЯ: КОНФЛИКТ ПРОФИЛЯ"
            break
        else
            profile.saveStatus = "НЕ СОХРАНЕНО: ПОВТОР ПОДКЛЮЧЕНИЯ"
            warn("[BlueHouse20 save] " .. tostring(result))
            if attempt < 3 then task.wait(attempt * 1.5) end
        end
    end
    profile.saving = false
    if profile.player.Parent == Players then refreshHUD(profile.player) end
    return saved
end
function Progress.load(profile)
    if not Progress.store then
        profile.ready = true
        profile.saveStatus = RunService:IsStudio() and "ЛОКАЛЬНЫЙ ТЕСТ: БЕЗ ПОСТОЯННОГО СОХРАНЕНИЯ" or "СЕССИЯ БЕЗ СОХРАНЕНИЯ: DATASTORE НЕДОСТУПЕН"
    else
        for attempt = 1, 3 do
            local success, result = pcall(function()
                return Progress.store:UpdateAsync("player_" .. profile.player.UserId, function(old)
                    if old ~= nil and (type(old) ~= "table" or old.Schema ~= 2 or type(old.Data) ~= "table") then return nil end
                    local session = type(old) == "table" and old.Session
                    if type(session) == "table" and session.id ~= profile.token and Progress.number(session.expires, 0, 10000000000) > os.time() then return nil end
                    return {Schema = 2, Data = Progress.sanitize(type(old) == "table" and old.Data or nil), Session = {id = profile.token, expires = os.time() + 180}}
                end)
            end)
            if success and type(result) == "table" and type(result.Session) == "table" and result.Session.id == profile.token then
                profile.data = Progress.sanitize(result.Data)
                profile.writable = true
                profile.saveStatus = "АВТОСОХРАНЕНИЕ ВКЛЮЧЕНО"
                break
            end
            if not success then warn("[BlueHouse20 load] " .. tostring(result)) end
            if attempt < 3 then task.wait(1 + attempt) end
        end
        profile.ready = true
        if not profile.writable then
            profile.saveStatus = "ГОСТЕВАЯ СЕССИЯ: ПРОГРЕСС НЕ СОХРАНЯЕТСЯ"
            Progress.notice(profile, "Прогресс не сохранится: DataStore недоступен.")
        end
    end
    profile.nextSave = os.clock() + rng:NextNumber(CONFIG.autosaveSeconds * 0.6, CONFIG.autosaveSeconds)
    if profile.closing or closing or profile.player.Parent ~= Players then
        profile.closing = true
        Progress.save(profile, true)
        Progress.profiles[profile.player] = nil
        return
    end
    Progress.check(profile)
    Progress.sync(profile)
    if Lab.readyPlayer then Lab.readyPlayer(profile.player) end
end
function Progress.initStorage()
    if game.GameId ~= 0 and (not RunService:IsStudio() or CONFIG.saveInStudio) then
        local success, store = pcall(function() return DataStoreService:GetDataStore("BlueHouseSurvival_v2") end)
        if success then Progress.store = store else warn("[BlueHouse20] DataStore unavailable: " .. tostring(store)) end
    end
end
local function setupPlayer(player)
    if boundPlayers[player] then return end
    boundPlayers[player] = true
    player:SetAttribute("BlueMode", CONFIG.defaultMode)
    player:SetAttribute("BlueInCapsule", false)
    player.RespawnLocation = CONFIG.defaultMode == "laboratory" and Lab.spawn or spawn
    player:SetAttribute("BluePlaying", false)
    player:SetAttribute("BlueAFK", false)
    local profile = {player = player, data = Progress.sanitize(nil), ready = false, writable = false, closing = false, messages = {}, token = game.JobId .. ":" .. player.UserId .. ":" .. os.time() .. ":" .. rng:NextInteger(1, 1000000000), saveStatus = "ЗАГРУЗКА...", obbyIndex = 0, obbyCooldown = 0, interactionAt = 0}
    Progress.profiles[player] = profile
    local stats = player:FindFirstChild("leaderstats") or Instance.new("Folder")
    stats.Name = "leaderstats"
    stats.Parent = player
    for _, name in ipairs({"Монеты", "Уровень", "Выживания", "Серия", "Циклы"}) do
        if not stats:FindFirstChild(name) then
            local value = Instance.new("IntValue")
            value.Name = name
            value.Parent = stats
        end
    end
    local function onCharacter(character)
        if character:GetAttribute("BlueBound") then return end
        character:SetAttribute("BlueBound", true)
        player:SetAttribute("BluePlaying", false)
        local humanoid = character:WaitForChild("Humanoid", 10)
        local root = character:WaitForChild("HumanoidRootPart", 10)
        if not humanoid or not root or player.Character ~= character then return end
        humanoid.Died:Connect(function()
            if player:GetAttribute("BlueMode") ~= "classic" then
                Lab.onDeath(player)
            elseif participants[player] == character then
                participants[player] = nil
                player:SetAttribute("BluePlaying", false)
                profile.data.Streak = 0
                cycleWins[player] = 0
                Progress.sync(profile)
                local source = Threat.sources[player]
                Progress.notice(profile, source and os.clock() - source.time < 5 and ("Последний урон: " .. source.name .. ". Следующий раунд даст новый шанс.") or "Раунд закончен для тебя. В лобби есть магазин и паркур.")
            end
        end)
        task.wait(0.1)
        if player.Character == character and not player:GetAttribute("BluePlaying") then
            if player:GetAttribute("BlueMode") == "classic" then lobbyTeleport(player, true) else Lab.enter(player) end
        end
    end
    player.CharacterAdded:Connect(onCharacter)
    if player.Character then task.spawn(onCharacter, player.Character) end
    refreshHUD(player)
    task.spawn(Progress.load, profile)
end

local function restoreWeather()
    for key, value in pairs(originalLighting) do Lighting[key] = value end
    workspace.GlobalWind = originalWind
    if atmosphere and atmosphere.Parent and originalAtmosphere then
        for key, value in pairs(originalAtmosphere) do atmosphere[key] = value end
    end
    tint.TintColor = Color3.new(1, 1, 1)
    tint.Contrast = 0
    tint.Brightness = 0
    tint.Saturation = 0
    bloom.Enabled = false
    Visual.ambient = nil
    for _, entry in ipairs(Threat.cache.lights or {}) do if entry.light.Parent then entry.light.Enabled = entry.enabled end end
    for _, player in ipairs(Players:GetPlayers()) do
        player:SetAttribute("BlueHeat", nil)
        player:SetAttribute("BlueMudUntil", nil)
        player:SetAttribute("BlueCold", nil)
        player:SetAttribute("BlueCharge", nil)
        player:SetAttribute("BlueWarmUntil", nil)
        player:SetAttribute("BlueAir", nil)
        local _, humanoid = characterParts(player)
        if humanoid and player:GetAttribute("BlueMode") == "classic" then humanoid.WalkSpeed = 16 end
    end
end
function Visual.applyMap(id)
    local art
    for _, map in ipairs(CONFIG.maps) do if map.id == id then art = map.art; break end end
    if not art then return end
    local sky, ambient = C(art.sky[1], art.sky[2], art.sky[3]), C(art.ambient[1], art.ambient[2], art.ambient[3])
    Visual.ambient = ambient
    Lighting.ClockTime, Lighting.Brightness = art.hour, 2.1
    Lighting.Ambient, Lighting.OutdoorAmbient = ambient, ambient:Lerp(C(210, 220, 223), 0.12)
    Lighting.ExposureCompensation = 0.08
    Lighting.EnvironmentDiffuseScale, Lighting.EnvironmentSpecularScale = 0.85, 0.8
    Lighting.FogColor, Lighting.FogStart, Lighting.FogEnd = sky, 90, 420
    if atmosphere and atmosphere.Parent then
        atmosphere.Color, atmosphere.Decay = sky, ambient
        atmosphere.Density, atmosphere.Haze, atmosphere.Glare, atmosphere.Offset = 0.22, 1.1, 0.15, 0.1
    end
    tint.TintColor, tint.Contrast, tint.Saturation = C(255, 253, 249), 0.06, 0.035
    bloom.Enabled = true
end
local function weather(color, visibility, brightness)
    Lighting.FogColor = color
    Lighting.FogStart = 0
    Lighting.FogEnd = visibility
    Lighting.Brightness = brightness or 1
    Lighting.Ambient = color:Lerp(Visual.ambient or C(115, 125, 145), 0.6)
    Lighting.OutdoorAmbient = color:Lerp(Visual.ambient or C(90, 103, 127), 0.55)
    tint.TintColor = color:Lerp(C(255, 255, 255), 0.8)
    tint.Contrast = 0.05
    tint.Saturation = -0.025
    bloom.Enabled = true
    if atmosphere and atmosphere.Parent then
        atmosphere.Density = math.clamp(45 / visibility, 0.18, 0.55)
        atmosphere.Haze = math.clamp(350 / visibility, 0, 4)
        atmosphere.Color = color
    end
end
local function effect(name, size, position, color, material)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.CanCollide = false
    p.CanTouch = false
    p.CanQuery = false
    p.CastShadow = false
    p.Color = color
    p.Material = material or Enum.Material.Neon
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    if name == "WeatherParticle" or name == "HotSteam" or name == "SulfurBubble" then p:SetAttribute("VisualOnly", true) end
    p.Parent = effects
    return p
end
local function contactDamage(part, amount, onArena)
    local lastHit = {}
    part.CanTouch = true
    part.Touched:Connect(function(hit)
        if not part.Parent or part.AssemblyLinearVelocity.Magnitude < 7 then return end
        local character = hit:FindFirstAncestorOfClass("Model")
        local player = character and Players:GetPlayerFromCharacter(character)
        if player and participants[player] == character then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid and os.clock() - (lastHit[player] or -10) > 1 then
                lastHit[player] = os.clock()
                hurt(humanoid, amount, "Летящий обломок")
            end
        elseif onArena and hit:IsDescendantOf(arena) then
            onArena(hit)
        end
    end)
end
local function loosen(part, velocity)
    if released >= CONFIG.maxDebris or not part:IsA("BasePart") or not part.Parent or not part.Anchored or not part:GetAttribute("Destructible") then return end
    released = released + 1
    part.Anchored = false
    part.CanQuery = false
    pcall(function() part:SetNetworkOwner(nil) end)
    part.AssemblyLinearVelocity = velocity or V(rng:NextNumber(-15, 15), rng:NextNumber(12, 22), rng:NextNumber(-15, 15))
    part.AssemblyAngularVelocity = V(rng:NextNumber(-4, 4), rng:NextNumber(-4, 4), rng:NextNumber(-4, 4))
    contactDamage(part, part:GetAttribute("DebrisDamage") or 12)
    Debris:AddItem(part, 6)
end
local function breakNear(position, radius, limit)
    local count = 0
    for _, p in ipairs(Threat.cache.destructibles) do
        if p.Parent and p.Anchored then
            local localPoint = p.CFrame:PointToObjectSpace(position)
            local half = p.Size / 2
            local nearest = V(math.clamp(localPoint.X, -half.X, half.X), math.clamp(localPoint.Y, -half.Y, half.Y), math.clamp(localPoint.Z, -half.Z, half.Z))
            if (localPoint - nearest).Magnitude < radius then
                local offset = p.Position - position
                loosen(p, (offset.Magnitude > 0.1 and offset.Unit or V(0, 1, 0)) * 24 + V(0, 12, 0))
                count = count + 1
                if count >= (limit or 4) then break end
            end
        end
    end
end
local function randomBreak(amount, wind)
    local parts = {}
    for _, p in ipairs(Threat.cache.destructibles) do
        if p.Parent and p.Anchored then table.insert(parts, p) end
    end
    for _ = 1, math.min(amount, #parts) do
        local index = rng:NextInteger(1, #parts)
        loosen(parts[index], wind)
        table.remove(parts, index)
    end
end
local function blast(position, radius, damage, color, destruction)
    local flash = effect("Impact", V(1, 1, 1), position, color)
    flash.Shape = Enum.PartType.Ball
    flash.Transparency = 0.35
    TweenService:Create(flash, TweenInfo.new(0.45), {Size = V(radius * 2, radius * 2, radius * 2), Transparency = 1}):Play()
    Debris:AddItem(flash, 0.5)
    eachAlive(function(_, humanoid, root)
        local distance = (root.Position - position).Magnitude
        if distance < radius then hurt(humanoid, damage * (1 - 0.45 * distance / radius)) end
    end)
    if destruction then breakNear(position, radius + 3, destruction) end
end
local function makeContext(disaster)
    return {time = 0, duration = disaster.duration or ROUND_SECONDS, timers = {}, pending = {}, projectiles = {}, zones = {}, fields = {}, waves = {}, data = {}, disaster = disaster}
end
local function every(ctx, key, interval, dt, callback)
    ctx.timers[key] = (ctx.timers[key] or 0) + dt
    if ctx.timers[key] >= interval then
        ctx.timers[key] = ctx.timers[key] % interval
        callback()
    end
end
local function warning(ctx, position, radius, color, delay, callback)
    if #ctx.pending >= 18 then return false end
    local marker = effect("Warning", V(0.12, radius * 2, radius * 2), position + V(0, 0.2, 0), color)
    marker.Shape = Enum.PartType.Cylinder
    marker.CFrame = CFrame.new(marker.Position) * CFrame.Angles(0, 0, math.pi / 2)
    marker.Transparency = 0.65
    local outline = Instance.new("Highlight")
    outline.Adornee = marker
    outline.FillTransparency = 1
    outline.OutlineTransparency = 0.1
    outline.OutlineColor = color:Lerp(C(255, 255, 255), 0.35)
    outline.DepthMode = Enum.HighlightDepthMode.Occluded
    outline.Parent = marker
    local gui = Instance.new("BillboardGui")
    gui.Size = UDim2.fromOffset(82, 29)
    gui.StudsOffset = V(0, 2, 0)
    gui.MaxDistance = 100
    gui.AlwaysOnTop = true
    gui.Parent = marker
    local label = uiText(gui, "Countdown", string.format("! %.1f с", delay), UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), 15, C(255, 231, 185))
    label.Font = Enum.Font.GothamBold
    label.TextStrokeTransparency = 0.1
    table.insert(ctx.pending, {at = ctx.time + delay, born = ctx.time, marker = marker, callback = callback, label = label, position = position, radius = radius})
    return true
end
local function zone(ctx, position, radius, color, kind, duration)
    local base = effect(kind, V(radius * 1.6, 0.2, radius * 1.6), position + V(0, 0.15, 0), color)
    base.Transparency = 0.15
    if kind == "Fire" then
        local fire = Instance.new("Fire")
        fire.Size = radius * 1.7
        fire.Heat = 9
        fire.Color = C(255, 155, 46)
        fire.SecondaryColor = C(233, 60, 15)
        fire.Parent = base
    end
    table.insert(ctx.zones, {part = base, position = position, radius = radius, untilTime = ctx.time + duration, damage = kind == "Fire" and 16 or 23})
end
local function projectile(ctx, position, target, speed, size, color, damage, radius, kind)
    if #ctx.projectiles >= CONFIG.maxProjectiles then return nil end
    local material = kind == "ice" and Enum.Material.Ice or (kind == "rock" and Enum.Material.Rock or ((kind == "water" or kind == "glass") and Enum.Material.Glass or Enum.Material.Neon))
    local p = effect("Projectile", V(size, size, size), position, color, material)
    p.Shape = Enum.PartType.Ball
    if kind == "water" then p.Transparency = 0.3 end
    if kind == "glass" then p.Shape = Enum.PartType.Block; p.Transparency = 0.25 end
    if kind == "meteor" or kind == "lava" then
        local fire = Instance.new("Fire")
        fire.Size = size * 2.2
        fire.Heat = 5
        fire.Color = color
        fire.Parent = p
    end
    local offset = target - position
    local shot = {part = p, velocity = offset.Magnitude > 0.01 and offset.Unit * speed or V(0, -speed, 0), age = 0, damage = damage, radius = radius, kind = kind, color = color}
    table.insert(ctx.projectiles, shot)
    return shot
end
local function precipitation(ctx, color, snow, dt)
    every(ctx, "precipitation", 0.25, dt, function()
        if #effects:GetChildren() >= CONFIG.cosmeticBudget then return end
        for _ = 1, CONFIG.weatherParticles do
            local position = ORIGIN + V(rng:NextNumber(-65, 65), rng:NextNumber(44, 66), rng:NextNumber(-65, 65))
            local p = effect("WeatherParticle", snow and V(0.4, 0.4, 0.4) or V(0.1, 3.4, 0.1), position, color)
            p.Transparency = snow and 0.2 or 0.5
            local result = workspace:Raycast(position, V(12, -85, 0), queryParams())
            local endpoint = result and result.Position or position + V(12, -85, 0)
            TweenService:Create(p, TweenInfo.new(snow and 2.7 or 0.7, Enum.EasingStyle.Linear), {Position = endpoint, Transparency = 0.9}):Play()
            Debris:AddItem(p, snow and 2.8 or 0.8)
        end
    end)
end
local function risingLayer(ctx, name, top, color, opacity)
    if not ctx.data.layer then
        ctx.data.layer = effect(name, V(142, 1, 142), ORIGIN, color, name == "Lava" and Enum.Material.Neon or Enum.Material.SmoothPlastic)
        ctx.data.layer.Transparency = opacity
    end
    local depth = math.max(0.2, top + 6)
    ctx.data.layer.Size = V(142, depth, 142)
    ctx.data.layer.Position = ORIGIN + V(0, -6 + depth / 2, 0)
end
local function windDamage(dt, strength, damage)
    eachAlive(function(_, humanoid, root)
        if not sheltered(root) then
            root:ApplyImpulse(V(strength, 1, strength * 0.18) * root.AssemblyMass * dt)
            if damage > 0 then hurt(humanoid, damage * dt) end
        end
    end)
end
local function lightningStrike(ctx)
    local position = targetPoint()
    warning(ctx, position, 8.5, C(99, 181, 255), 1.4, function()
        local from = position + V(rng:NextNumber(-7, 7), 72, 0)
        for i = 1, 7 do
            local to = position:Lerp(from, 1 - i / 7) + (i == 7 and V(0, 0, 0) or V(rng:NextNumber(-5, 5), 0, rng:NextNumber(-3, 3)))
            local segment = effect("Lightning", V(0.55, 0.55, (from - to).Magnitude), (from + to) / 2, C(171, 218, 255))
            segment.CFrame = CFrame.lookAt((from + to) / 2, to)
            Debris:AddItem(segment, 0.3)
            from = to
        end
        blast(position, 10, 57, C(156, 211, 255), 2)
    end)
end
local function flyingObject(kind)
    local boulder = kind == "boulder"
    local p = effect(boulder and "RollingBoulder" or "FlyingDebris", boulder and V(7, 7, 7) or V(5, 0.6, 2), ORIGIN + V(-74, boulder and 12 or rng:NextNumber(4, 27), rng:NextNumber(-54, 54)), boulder and C(100, 101, 94) or C(141, 117, 82), boulder and Enum.Material.Rock or Enum.Material.WoodPlanks)
    if boulder then p.Shape = Enum.PartType.Ball end
    p.Anchored = false
    p.CanCollide = true
    p.CustomPhysicalProperties = PhysicalProperties.new(1.8, 0.15, 0.25)
    pcall(function() p:SetNetworkOwner(nil) end)
    p.AssemblyLinearVelocity = V(boulder and 44 or 76, boulder and 3 or 8, rng:NextNumber(-5, 5))
    p.AssemblyAngularVelocity = V(0, 0, boulder and -12 or 6)
    contactDamage(p, boulder and 34 or 21, function(hit)
        if hit:GetAttribute("Destructible") then loosen(hit, V(28, 12, 0)) end
    end)
    Debris:AddItem(p, 7)
end

function Threat.indexArena()
    Threat.params, Threat.cover = nil, {}
    Threat.cache = {parts = {}, roofs = {}, grounds = {}, destructibles = {}, metals = {}, windows = {}, lights = {}}
    for _, p in ipairs(arena:GetDescendants()) do
        if p:IsA("PointLight") or p:IsA("SpotLight") or p:IsA("SurfaceLight") then table.insert(Threat.cache.lights, {light = p, enabled = p.Enabled}) end
        if p:IsA("BasePart") and not p:GetAttribute("Decoration") then
            table.insert(Threat.cache.parts, p)
            if p.Name == "Roof" then table.insert(Threat.cache.roofs, p) end
            if p.Name == "Window" then table.insert(Threat.cache.windows, p) end
            if p:GetAttribute("Ground") then table.insert(Threat.cache.grounds, p) end
            if p:GetAttribute("Destructible") then table.insert(Threat.cache.destructibles, p) end
            if p.Material == Enum.Material.Metal or p.Material == Enum.Material.DiamondPlate or p.Material == Enum.Material.CorrodedMetal then table.insert(Threat.cache.metals, p) end
        end
    end
end
function Threat.pickPlayer()
    local list = {}
    eachAlive(function(player, humanoid, root) table.insert(list, {player = player, humanoid = humanoid, root = root}) end)
    return #list > 0 and list[rng:NextInteger(1, #list)] or nil
end
function Threat.groundPoint()
    for _ = 1, 12 do
        local x, z = rng:NextNumber(-59, 59), rng:NextNumber(-59, 59)
        local hit = workspace:Raycast(ORIGIN + V(x, 100, z), V(0, -110, 0), queryParams())
        if hit and hit.Position.Y < ORIGIN.Y + 3 and hit.Normal.Y > 0.7 then return hit.Position end
    end
    return mapSpawns[1] and mapSpawns[1] - V(0, 1, 0) or ORIGIN + V(0, 0, 48)
end
function Threat.disc(name, position, radius, color, transparency)
    local p = effect(name, V(0.16, math.max(0.1, radius * 2), math.max(0.1, radius * 2)), position, color)
    p.Shape = Enum.PartType.Cylinder
    p.CFrame = CFrame.new(position) * CFrame.Angles(0, 0, math.pi / 2)
    p.Transparency = transparency or 0.3
    return p
end
function Threat.column(name, position, height, diameter, color, transparency)
    local p = effect(name, V(height, diameter, diameter), position + V(0, height / 2, 0), color, Enum.Material.SmoothPlastic)
    p.Shape = Enum.PartType.Cylinder
    p.CFrame = CFrame.new(p.Position) * CFrame.Angles(0, 0, math.pi / 2)
    p.Transparency = transparency or 0.45
    return p
end
function Threat.line(from, to, color, width, lifetime)
    local distance = (to - from).Magnitude
    if distance < 0.05 then return end
    local p = effect("EnergyArc", V(width or 0.16, width or 0.16, distance), (from + to) / 2, color)
    p.CFrame = CFrame.lookAt(p.Position, to)
    Debris:AddItem(p, lifetime or 0.45)
    return p
end
function Threat.inside(root, p, padding)
    local q = p.CFrame:PointToObjectSpace(root.Position)
    local pad = padding or 1.5
    return math.abs(q.X) < p.Size.X / 2 + pad and math.abs(q.Y) < p.Size.Y / 2 + 2.5 and math.abs(q.Z) < p.Size.Z / 2 + pad
end
function Threat.slow(player, multiplier, duration, key)
    local entries = Threat.slows[player] or {}
    Threat.slows[player] = entries
    entries[key or (Threat.active and Threat.active.id) or "slow"] = {untilTime = os.clock() + duration, value = math.clamp(multiplier, 0.25, 1)}
end
function Threat.field(ctx, position, radius, color, duration, options)
    if #ctx.fields >= 18 then return nil end
    options = options or {}
    local field = {position = position, radius = radius, born = ctx.time, expires = ctx.time + duration, options = options}
    field.part = Threat.disc("DangerField", position + V(0, 0.14, 0), radius, color, options.transparency or 0.3)
    table.insert(ctx.fields, field)
    return field
end
function Threat.pulse(ctx, center, color, damage, options)
    if #ctx.waves >= 8 then return end
    options = options or {}
    local p = Threat.disc("ShockRing", center + V(0, 0.3, 0), 0.2, color, 0.92)
    local rim = Instance.new("Highlight")
    rim.Adornee, rim.FillTransparency, rim.OutlineTransparency, rim.OutlineColor = p, 1, 0.15, color
    rim.DepthMode = Enum.HighlightDepthMode.Occluded
    rim.Parent = p
    table.insert(ctx.waves, {part = p, center = center, radius = 0, damage = damage, options = options, hits = {}})
end
function Threat.updateExtra(ctx, dt)
    for i = #ctx.fields, 1, -1 do
        local f = ctx.fields[i]
        if ctx.time >= f.expires or not f.part.Parent then
            f.part:Destroy(); table.remove(ctx.fields, i)
        else
            local o = f.options
            local radius = f.radius + (o.grow or 0) * math.clamp((ctx.time - f.born) / math.max(1, f.expires - f.born), 0, 1)
            f.part.Size = V(0.16, radius * 2, radius * 2)
            eachAlive(function(player, humanoid, root)
                if horizontal(root.Position, f.position) < radius and math.abs(root.Position.Y - f.position.Y) < (o.height or 5.5) then
                    if o.jumpSafe and humanoid.FloorMaterial == Enum.Material.Air then return end
                    if o.coverSafe and sheltered(root) then return end
                    if o.damage then hurt(humanoid, o.damage * dt) end
                    if o.slow then Threat.slow(player, o.slow, 0.4) end
                end
            end)
        end
    end
    for i = #ctx.waves, 1, -1 do
        local wave = ctx.waves[i]
        local before, o = wave.radius, wave.options
        wave.radius = wave.radius + (o.speed or 34) * dt
        wave.part.Size = V(0.16, math.max(0.1, wave.radius * 2), math.max(0.1, wave.radius * 2))
        eachAlive(function(player, humanoid, root)
            local distance = horizontal(root.Position, wave.center)
            if wave.hits[player] or distance < before - 3 or distance > wave.radius + 3 then return end
            wave.hits[player] = true
            if o.jumpSafe and (humanoid.FloorMaterial == Enum.Material.Air or root.Position.Y > wave.center.Y + 6) then return end
            if root.Position.Y > wave.center.Y + (o.height or 27) then return end
            local source = wave.center + V(0, 5, 0)
            if o.cover and workspace:Raycast(source, root.Position - source, queryParams()) then return end
            hurt(humanoid, wave.damage)
            local direction = root.Position - source
            if direction.Magnitude > 0.1 then root:ApplyImpulse((direction.Unit * 13 + V(0, 5, 0)) * root.AssemblyMass) end
        end)
        if wave.radius > (o.limit or 130) then wave.part:Destroy(); table.remove(ctx.waves, i) end
    end
end
function Threat.applyMovement()
    eachAlive(function(player, humanoid)
        local multiplier = 1
        for key, entry in pairs(Threat.slows[player] or {}) do
            if entry.untilTime <= os.clock() then Threat.slows[player][key] = nil else multiplier = math.min(multiplier, entry.value) end
        end
        if (player:GetAttribute("BlueFrozenUntil") or 0) > Threat.elapsed then multiplier = math.min(multiplier, 0.44) end
        if (player:GetAttribute("BlueMudUntil") or 0) > Threat.elapsed then multiplier = math.min(multiplier, 0.44) end
        local profile = Progress.profiles[player]
        if profile and profile.data.Owned.grip then multiplier = math.max(0.65, multiplier) end
        humanoid.WalkSpeed = Progress.speed(player) * multiplier
    end)
end
function Threat.segmentDistance(point, a, b, flat)
    if flat then point = V(point.X, 0, point.Z); a = V(a.X, 0, a.Z); b = V(b.X, 0, b.Z) end
    local direction = b - a
    local length = direction:Dot(direction)
    local t = length > 0.001 and math.clamp((point - a):Dot(direction) / length, 0, 1) or 0
    local closest = a + direction * t
    return (point - closest).Magnitude, closest
end
function Threat.delay(ctx, seconds, callback)
    local marker = effect("ScheduledEvent", V(0.1, 0.1, 0.1), ORIGIN, C(255, 255, 255))
    marker.Transparency = 1
    table.insert(ctx.pending, {at = ctx.time + seconds, marker = marker, callback = callback})
end
function Threat.markPart(p, color, lifetime)
    local mark = Instance.new("Highlight")
    mark.Adornee = p
    mark.FillColor, mark.OutlineColor = color, color:Lerp(C(255, 255, 255), 0.4)
    mark.FillTransparency, mark.OutlineTransparency = 0.82, 0.15
    mark.DepthMode = Enum.HighlightDepthMode.Occluded
    mark.Parent = effects
    Debris:AddItem(mark, lifetime)
    return mark
end
function Threat.moveObject(p, velocity, dt)
    local hit = workspace:Raycast(p.Position, velocity * dt, queryParams())
    if hit then
        if hit.Instance:GetAttribute("Destructible") and hit.Instance.Anchored then loosen(hit.Instance, velocity * 0.65 + V(0, 8, 0))
        else return false end
    end
    p.Position = p.Position + velocity * dt
    return true
end

local handlers = {}
handlers.quake = {
    start = function() weather(C(137, 132, 116), 300, 1.5) end,
    update = function(ctx, dt)
        every(ctx, "quake", 1.6, dt, function()
            randomBreak(2)
            eachAlive(function(_, humanoid, root)
                if humanoid.FloorMaterial ~= Enum.Material.Air then
                    hurt(humanoid, 3)
                    root:ApplyImpulse(V(rng:NextNumber(-12, 12), 9, rng:NextNumber(-12, 12)) * root.AssemblyMass)
                end
            end)
            local shock = effect("Shockwave", V(0.15, 2, 2), ORIGIN + V(0, 0.15, 0), C(220, 178, 101))
            shock.Shape = Enum.PartType.Cylinder
            shock.CFrame = CFrame.new(shock.Position) * CFrame.Angles(0, 0, math.pi / 2)
            shock.Transparency = 0.7
            TweenService:Create(shock, TweenInfo.new(1), {Size = V(0.15, 145, 145), Transparency = 1}):Play()
            Debris:AddItem(shock, 1.1)
        end)
    end,
}
handlers.flood = {
    start = function() weather(C(91, 132, 171), 260, 1.1) end,
    update = function(ctx, dt)
        local top = -3 + (ctx.time / ctx.duration) * 25
        risingLayer(ctx, "Water", top, C(45, 130, 207), 0.42)
        precipitation(ctx, C(144, 192, 229), false, dt)
        eachAlive(function(_, humanoid, root) if root.Position.Y < ORIGIN.Y + top + 0.5 then hurt(humanoid, 9 * dt) end end)
    end,
}
handlers.tornado = {
    start = function(ctx)
        weather(C(93, 111, 128), 240, 0.8)
        ctx.data.rings = {}
        for i = 1, 14 do
            local p = effect("Tornado", V(2.5, 3 + i * 1.6, 3 + i * 1.6), ORIGIN + V(0, i * 3, 0), C(110, 124, 133), Enum.Material.SmoothPlastic)
            p.Shape = Enum.PartType.Cylinder
            p.Transparency = 0.48 + i * 0.015
            table.insert(ctx.data.rings, p)
        end
    end,
    update = function(ctx, dt)
        local center = ORIGIN + V(math.sin(ctx.time * 0.19) * 38, 0, math.cos(ctx.time * 0.23) * 34)
        for i, p in ipairs(ctx.data.rings) do p.CFrame = CFrame.new(center + V(math.sin(ctx.time * 4 + i) * 1.8, i * 3, math.cos(ctx.time * 4 + i) * 1.8)) * CFrame.Angles(0, ctx.time * 3 + i, math.pi / 2) end
        eachAlive(function(_, humanoid, root)
            local delta = center - root.Position
            local distance = horizontal(center, root.Position)
            if distance < 28 then
                local pull = V(delta.X, 0, delta.Z)
                if pull.Magnitude > 0.1 then
                    local tangent = V(-pull.Z, 0, pull.X).Unit
                    root:ApplyImpulse((pull.Unit * 57 + tangent * 34 + V(0, 65, 0)) * root.AssemblyMass * dt)
                end
                hurt(humanoid, 9 * dt)
            end
        end)
        every(ctx, "pull", 0.7, dt, function() breakNear(center + V(0, 13, 0), 25, 3) end)
    end,
}
handlers.meteor = {
    start = function() weather(C(99, 91, 104), 380, 0.8); Lighting.ClockTime = 19 end,
    update = function(ctx, dt)
        every(ctx, "meteor", 1.15, dt, function()
            local target = targetPoint()
            warning(ctx, target, 10, C(255, 139, 56), 1.3, function()
                projectile(ctx, target + V(-16, 85, -12), target, 85, 5, C(255, 127, 45), 62, 13, "meteor")
            end)
        end)
    end,
}
handlers.lightning = {
    start = function() weather(C(73, 95, 128), 260, 0.6); Lighting.ClockTime = 20 end,
    update = function(ctx, dt)
        precipitation(ctx, C(132, 179, 219), false, dt)
        every(ctx, "strike", 2.3, dt, function() lightningStrike(ctx) end)
    end,
}
handlers.tsunami = {
    start = function(ctx)
        weather(C(83, 131, 162), 340, 1.3)
        ctx.data.wave = effect("Tsunami", V(146, 25, 8), ORIGIN + V(0, 12, -90), C(41, 140, 193), Enum.Material.SmoothPlastic)
        ctx.data.wave.Transparency = 0.3
        ctx.data.crest = effect("Foam", V(148, 1.5, 10), ORIGIN, C(201, 239, 247), Enum.Material.SmoothPlastic)
        ctx.data.waveHits = {}
        ctx.data.waveNumber = -1
    end,
    update = function(ctx, dt)
        local number = math.floor(ctx.time / 12)
        if number ~= ctx.data.waveNumber then ctx.data.waveHits = {}; ctx.data.waveNumber = number end
        local z = -93 + (ctx.time % 12) * 16
        ctx.data.wave.Position = ORIGIN + V(0, 12, z)
        ctx.data.crest.Position = ORIGIN + V(0, 25, z - 1)
        eachAlive(function(player, humanoid, root)
            if not ctx.data.waveHits[player] and math.abs(root.Position.Z - ORIGIN.Z - z) < 7 and root.Position.Y < ORIGIN.Y + 26 then
                ctx.data.waveHits[player] = true
                hurt(humanoid, 39)
                root:ApplyImpulse(V(0, 24, 38) * root.AssemblyMass)
            end
        end)
        every(ctx, "erosion", 1, dt, function() breakNear(ORIGIN + V(0, 9, z), 20, 2) end)
    end,
}
handlers.wildfire = {
    start = function() weather(C(166, 119, 81), 230, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "fire", 0.9, dt, function()
            local range = math.max(15, 59 - ctx.time)
            local position = surfaceAt(rng:NextNumber(-range, range), rng:NextNumber(-range, range))
            if rng:NextNumber() < 0.35 then position = ORIGIN + V(rng:NextNumber(-19, 19), 1, rng:NextNumber(-14, 14)) end
            zone(ctx, position, rng:NextNumber(4, 7), C(239, 103, 34), "Fire", 17)
            breakNear(position, 6, 1)
        end)
    end,
}
handlers.acid = {
    start = function() weather(C(129, 158, 73), 230, 1) end,
    update = function(ctx, dt)
        precipitation(ctx, C(172, 255, 77), false, dt)
        eachAlive(function(_, humanoid, root) if not sheltered(root) then hurt(humanoid, 10 * dt) end end)
        every(ctx, "roof", 7, dt, function()
            local roofs = {}
            for _, p in ipairs(arena:GetDescendants()) do if p.Name == "Roof" and p:IsA("BasePart") and p.Anchored then table.insert(roofs, p) end end
            if #roofs > 0 then
                local roof = roofs[rng:NextInteger(1, #roofs)]
                roof.Color = C(112, 140, 52)
                loosen(roof, V(0, -4, 0))
            end
        end)
    end,
}
handlers.blizzard = {
    start = function() weather(C(194, 220, 237), 85, 1.5); workspace.GlobalWind = V(45, 0, 8) end,
    update = function(ctx, dt)
        precipitation(ctx, C(240, 249, 255), true, dt)
        eachAlive(function(player, humanoid, root)
            local outside = not sheltered(root)
            if outside then Threat.slow(player, 0.75, 0.4); hurt(humanoid, 7 * dt) end
        end)
    end,
}
handlers.sand = {
    start = function() weather(C(188, 151, 92), 65, 1.2); workspace.GlobalWind = V(62, 0, 14) end,
    update = function(ctx, dt)
        windDamage(dt, 34, 4)
        precipitation(ctx, C(216, 183, 124), true, dt)
    end,
}
handlers.volcano = {
    start = function()
        weather(C(131, 96, 81), 250, 1)
        for i = 1, 5 do
            local cone = effect("Volcano", V(5, 38 - i * 5, 38 - i * 5), ORIGIN + V(-51, i * 4 - 2, -46), C(83, 77, 72), Enum.Material.Rock)
            cone.Shape = Enum.PartType.Cylinder
            cone.CFrame = CFrame.new(cone.Position) * CFrame.Angles(0, 0, math.pi / 2)
            cone.CanCollide = true
        end
        effect("Crater", V(9, 0.7, 9), ORIGIN + V(-51, 20.7, -46), C(255, 98, 27))
    end,
    update = function(ctx, dt)
        every(ctx, "lavaBomb", 1, dt, function()
            local target = targetPoint()
            warning(ctx, target, 8, C(255, 112, 36), 1, function()
                projectile(ctx, ORIGIN + V(-51, 62, -46), target, 78, 4, C(255, 107, 31), 44, 10, "lava")
            end)
        end)
    end,
}
handlers.lava = {
    start = function() weather(C(174, 106, 72), 300, 1.4) end,
    update = function(ctx, dt)
        local top = -3 + (ctx.time / ctx.duration) * 16
        risingLayer(ctx, "Lava", top, C(255, 100, 24), 0.05)
        eachAlive(function(_, humanoid, root) if root.Position.Y - 2.5 < ORIGIN.Y + top then hurt(humanoid, 32 * dt) end end)
    end,
}
handlers.hail = {
    start = function() weather(C(145, 179, 202), 230, 1.1) end,
    update = function(ctx, dt)
        every(ctx, "hail", 0.3, dt, function()
            for _ = 1, 2 do
                local target = targetPoint()
                projectile(ctx, target + V(-5, 65, -3), target, 74, 2.3, C(181, 231, 255), 21, 4.5, "ice")
            end
        end)
    end,
}
handlers.landslide = {
    start = function() weather(C(153, 139, 112), 270, 1.5) end,
    update = function(ctx, dt) every(ctx, "boulder", 0.85, dt, function() flyingObject("boulder") end) end,
}
handlers.sinkhole = {
    start = function() weather(C(128, 125, 111), 330, 1.4) end,
    update = function(ctx, dt)
        every(ctx, "sink", 2.2, dt, function()
            local tiles = {}
            for _, p in ipairs(arena:GetChildren()) do if p:IsA("BasePart") and p:GetAttribute("Ground") and not p:GetAttribute("Sinking") then table.insert(tiles, p) end end
            if #tiles == 0 then return end
            local tile = tiles[rng:NextInteger(1, #tiles)]
            tile:SetAttribute("Sinking", true)
            tile.Color = C(224, 143, 56)
            warning(ctx, tile.Position + V(0, 1.7, 0), 10, C(255, 169, 61), 1.7, function()
                if not tile.Parent then return end
                tile.CanCollide = false
                tile.CanQuery = false
                TweenService:Create(tile, TweenInfo.new(1.7), {Position = tile.Position - V(0, 32, 0), Color = C(42, 35, 31)}):Play()
                breakNear(tile.Position + V(0, 5, 0), 17, 3)
            end)
        end)
    end,
}
handlers.heat = {
    start = function(ctx)
        weather(C(245, 205, 142), 600, 3)
        Lighting.ClockTime = 13
        ctx.data.heat = {}
        local sun = effect("HeatSun", V(17, 17, 17), ORIGIN + V(-45, 95, -55), C(255, 224, 152))
        sun.Shape = Enum.PartType.Ball
    end,
    update = function(ctx, dt)
        eachAlive(function(player, humanoid, root)
            local temperature = math.clamp((ctx.data.heat[player] or 0) + (sheltered(root) and -14 or 8) * dt, 0, 100)
            ctx.data.heat[player] = temperature
            player:SetAttribute("BlueHeat", temperature)
            if temperature > 65 then hurt(humanoid, 12 * dt) end
        end)
    end,
}
handlers.freeze = {
    start = function(ctx)
        weather(C(128, 188, 225), 190, 1.3)
        ctx.data.front = effect("IceFront", V(5, 41, 144), ORIGIN, C(120, 208, 255), Enum.Material.Ice)
        ctx.data.front.Transparency = 0.6
        ctx.data.frozen = {}
        ctx.data.lastFront = -1
        for _, tile in ipairs(arena:GetChildren()) do
            if tile:IsA("BasePart") and tile:GetAttribute("Ground") then
                tile.Material = Enum.Material.Ice
                tile.Color = C(167, 207, 224)
                tile.CustomPhysicalProperties = PhysicalProperties.new(0.9, 0.03, 0.1)
            end
        end
    end,
    update = function(ctx, dt)
        local front = math.floor(ctx.time / 10)
        if front ~= ctx.data.lastFront then ctx.data.frozen = {}; ctx.data.lastFront = front end
        local x = -88 + (ctx.time % 10) * 18
        ctx.data.front.Position = ORIGIN + V(x, 20, 0)
        eachAlive(function(player, humanoid, root)
            if math.abs(root.Position.X - ORIGIN.X - x) < 5 and not sheltered(root) and not ctx.data.frozen[player] then
                ctx.data.frozen[player] = true
                hurt(humanoid, 30)
                humanoid.WalkSpeed = 7
                player:SetAttribute("BlueFrozenUntil", ctx.time + 3)
            elseif ctx.time > (player:GetAttribute("BlueFrozenUntil") or 0) then humanoid.WalkSpeed = Progress.speed(player) end
        end)
    end,
}
handlers.gas = {
    start = function() weather(C(142, 159, 105), 140, 0.9) end,
    update = function(ctx, dt)
        local top = math.min(11, 1 + ctx.time * 0.45)
        risingLayer(ctx, "Gas", top, C(158, 183, 91), 0.65)
        ctx.data.layer.Transparency = 0.63 + math.sin(ctx.time) * 0.07
        eachAlive(function(_, humanoid, root) if root.Position.Y < ORIGIN.Y + top + 2 then hurt(humanoid, 8 * dt) end end)
    end,
}
handlers.hurricane = {
    start = function() weather(C(95, 119, 142), 180, 0.8); workspace.GlobalWind = V(115, 0, 25) end,
    update = function(ctx, dt)
        windDamage(dt, 95, 2)
        precipitation(ctx, C(153, 190, 222), false, dt)
        every(ctx, "debris", 0.7, dt, function() flyingObject("plank") end)
        every(ctx, "rip", 3.5, dt, function() randomBreak(2, V(57, 16, 7)) end)
    end,
}
handlers.superstorm = {
    start = function() weather(C(73, 91, 123), 170, 0.6); Lighting.ClockTime = 19; workspace.GlobalWind = V(80, 0, 14) end,
    update = function(ctx, dt)
        local top = -2 + (ctx.time / ctx.duration) * 20
        risingLayer(ctx, "StormWater", top, C(57, 122, 178), 0.45)
        precipitation(ctx, C(145, 185, 219), false, dt)
        windDamage(dt, 62, 1.5)
        eachAlive(function(_, humanoid, root) if root.Position.Y < ORIGIN.Y + top then hurt(humanoid, 8 * dt) end end)
        every(ctx, "strike", 2.6, dt, function() lightningStrike(ctx) end)
        every(ctx, "debris", 2.7, dt, function() flyingObject("plank") end)
    end,
}
handlers.ash = {
    start = function() weather(C(132, 126, 126), 95, 0.7) end,
    update = function(ctx, dt)
        precipitation(ctx, C(124, 124, 128), true, dt)
        eachAlive(function(_, humanoid, root) if not sheltered(root) then hurt(humanoid, 7 * dt) end end)
        every(ctx, "ashWeight", 7, dt, function()
            for _, p in ipairs(arena:GetDescendants()) do
                if p.Name == "Roof" and p:IsA("BasePart") and p.Anchored then
                    p.Color = C(84, 84, 87)
                    loosen(p, V(0, -8, 0))
                    break
                end
            end
        end)
    end,
}
handlers.rockfall = {
    start = function() weather(C(142, 135, 120), 270, 1.3) end,
    update = function(ctx, dt)
        every(ctx, "rockfall", 1.4, dt, function()
            local target = targetPoint()
            warning(ctx, target, 10, C(196, 185, 161), 1.4, function()
                projectile(ctx, target + V(-8, 78, 2), target, 74, 8, C(121, 115, 103), 57, 12, "rock")
            end)
        end)
    end,
}
handlers.mudflow = {
    start = function(ctx)
        weather(C(145, 116, 84), 220, 1.1)
        ctx.data.flow = effect("Mudflow", V(12, 10, 144), ORIGIN, C(129, 91, 56), Enum.Material.Ground)
        ctx.data.flow.Transparency = 0.15
        ctx.data.number, ctx.data.hits = -1, {}
    end,
    update = function(ctx, dt)
        local number = math.floor(ctx.time / 13)
        if number ~= ctx.data.number then ctx.data.number, ctx.data.hits = number, {} end
        local x = -90 + (ctx.time % 13) * 14
        ctx.data.flow.Position = ORIGIN + V(x, 4.5, 0)
        eachAlive(function(player, humanoid, root)
            if math.abs(root.Position.X - ORIGIN.X - x) < 9 and root.Position.Y < ORIGIN.Y + 12 and not ctx.data.hits[player] then
                ctx.data.hits[player] = true
                hurt(humanoid, 32)
                humanoid.WalkSpeed = 7
                root:ApplyImpulse(V(35, 9, 0) * root.AssemblyMass)
                player:SetAttribute("BlueMudUntil", ctx.time + 3)
            elseif player:GetAttribute("BlueMudUntil") and ctx.time > player:GetAttribute("BlueMudUntil") then
                player:SetAttribute("BlueMudUntil", nil)
                humanoid.WalkSpeed = Progress.speed(player)
            end
        end)
    end,
}
handlers.whirlpool = {
    start = function(ctx)
        weather(C(88, 136, 161), 250, 1)
        ctx.data.swirls = {}
        for i = 1, 18 do
            local p = effect("WhirlpoolFoam", V(8, 0.5, 2), ORIGIN, i % 2 == 0 and C(175, 223, 235) or C(54, 142, 188), Enum.Material.SmoothPlastic)
            p.Transparency = 0.35
            table.insert(ctx.data.swirls, p)
        end
    end,
    update = function(ctx, dt)
        local center = ORIGIN + V(math.sin(ctx.time * 0.12) * 24, 1, math.cos(ctx.time * 0.14) * 24)
        for i, p in ipairs(ctx.data.swirls) do
            local angle, radius = ctx.time * 2 + i, 5 + i * 1.3
            p.CFrame = CFrame.new(center + V(math.cos(angle) * radius, 0.1 * i, math.sin(angle) * radius)) * CFrame.Angles(0, -angle, 0)
        end
        eachAlive(function(_, humanoid, root)
            local delta = V(center.X - root.Position.X, 0, center.Z - root.Position.Z)
            if delta.Magnitude < 34 and delta.Magnitude > 0.1 and root.Position.Y < ORIGIN.Y + 11 then
                local tangent = V(-delta.Z, 0, delta.X).Unit
                root:ApplyImpulse((delta.Unit * 64 + tangent * 31) * root.AssemblyMass * dt)
                hurt(humanoid, 8 * dt)
            end
        end)
    end,
}
handlers.geyser = {
    start = function() weather(C(166, 185, 180), 240, 1.5) end,
    update = function(ctx, dt)
        every(ctx, "geyser", 1.3, dt, function()
            local p = targetPoint()
            for _ = 1, 5 do
                if p.Y < ORIGIN.Y + 3 then break end
                p = surfaceAt(rng:NextNumber(-60, 60), rng:NextNumber(-60, 60))
            end
            if p.Y > ORIGIN.Y + 3 then return end
            warning(ctx, p, 7, C(120, 230, 233), 1.5, function()
                local jet = effect("BoilingGeyser", V(42, 5, 5), p + V(0, 21, 0), C(185, 241, 240), Enum.Material.SmoothPlastic)
                jet.Shape = Enum.PartType.Cylinder
                jet.CFrame = CFrame.new(jet.Position) * CFrame.Angles(0, 0, math.pi / 2)
                jet.Transparency = 0.25
                TweenService:Create(jet, TweenInfo.new(0.9), {Transparency = 1}):Play()
                Debris:AddItem(jet, 1)
                eachAlive(function(_, humanoid, root)
                    if horizontal(root.Position, p) < 7 and root.Position.Y < p.Y + 43 then
                        hurt(humanoid, 40)
                        root:ApplyImpulse(V(0, 74, 0) * root.AssemblyMass)
                    end
                end)
            end)
        end)
    end,
}
handlers.fissure = {
    start = function(ctx) weather(C(143, 118, 99), 260, 1.2); ctx.data.opened = 0 end,
    update = function(ctx, dt)
        every(ctx, "fissure", 8, dt, function()
            if ctx.data.opened >= 3 then return end
            ctx.data.opened = ctx.data.opened + 1
            local x = rng:NextInteger(-2, 2) * 20
            local strip = effect("FaultWarning", V(14, 0.2, 138), ORIGIN + V(x, 0.2, 0), C(255, 169, 62))
            strip.Transparency = 0.45
            table.insert(ctx.pending, {at = ctx.time + 2, marker = strip, callback = function()
                for _, p in ipairs(arena:GetChildren()) do
                    if p:IsA("BasePart") and p:GetAttribute("Ground") and math.abs(p.Position.X - ORIGIN.X - x) < 9 then
                        p.CanCollide = false
                        p.CanQuery = false
                        TweenService:Create(p, TweenInfo.new(1.2), {Position = p.Position - V(0, 32, 0)}):Play()
                    end
                end
                eachAlive(function(_, humanoid, root)
                    if math.abs(root.Position.X - ORIGIN.X - x) < 8 and root.Position.Y < ORIGIN.Y + 7 then hurt(humanoid, 40) end
                end)
                breakNear(ORIGIN + V(x, 8, 0), 26, 5)
            end})
        end)
    end,
}
handlers.firewhirl = {
    start = function(ctx)
        handlers.tornado.start(ctx)
        weather(C(178, 117, 78), 210, 1)
        for i, p in ipairs(ctx.data.rings) do
            p.Color = i % 2 == 0 and C(235, 123, 43) or C(145, 79, 47)
            if i == 2 or i == 5 then
                local fire = Instance.new("Fire")
                fire.Size = 13
                fire.Heat = 12
                fire.Parent = p
            end
        end
    end,
    update = function(ctx, dt)
        handlers.tornado.update(ctx, dt)
        every(ctx, "burnTrail", 2.4, dt, function()
            zone(ctx, ORIGIN + V(math.sin(ctx.time * 0.19) * 38, 0.3, math.cos(ctx.time * 0.23) * 34), 6, C(255, 121, 36), "Fire", 10)
        end)
    end,
}
handlers.airburst = {
    start = function(ctx) weather(C(164, 156, 148), 400, 1.4); ctx.data.waves = {} end,
    update = function(ctx, dt)
        every(ctx, "airburst", 8, dt, function()
            local center = ORIGIN + V(rng:NextNumber(-35, 35), 0.4, rng:NextNumber(-35, 35))
            warning(ctx, center, 6, C(255, 210, 152), 1.5, function()
                local p = effect("PressureWave", V(0.4, 1, 1), center, C(230, 216, 188))
                p.Shape = Enum.PartType.Cylinder
                p.CFrame = CFrame.new(center) * CFrame.Angles(0, 0, math.pi / 2)
                p.Transparency = 0.72
                table.insert(ctx.data.waves, {part = p, center = center, radius = 0, hits = {}})
            end)
        end)
        for i = #ctx.data.waves, 1, -1 do
            local wave = ctx.data.waves[i]
            local before = wave.radius
            wave.radius = wave.radius + dt * 34
            wave.part.Size = V(0.4, wave.radius * 2, wave.radius * 2)
            eachAlive(function(player, humanoid, root)
                local distance = horizontal(root.Position, wave.center)
                if not wave.hits[player] and distance >= before - 4 and distance < wave.radius + 4 and root.Position.Y < ORIGIN.Y + 28 then
                    wave.hits[player] = true
                    local from = wave.center + V(0, 8, 0)
                    if not workspace:Raycast(from, root.Position - from, queryParams()) then
                        hurt(humanoid, 29)
                        local direction = root.Position - from
                        if direction.Magnitude > 0.1 then root:ApplyImpulse((direction.Unit * 32 + V(0, 12, 0)) * root.AssemblyMass) end
                    end
                end
            end)
            if wave.radius > 150 then wave.part:Destroy(); table.remove(ctx.data.waves, i) end
        end
    end,
}
handlers.flashflood = {
    start = function(ctx)
        weather(C(95, 147, 179), 260, 1.1)
        ctx.data.channels = {}
        for i = 1, 3 do
            local p = effect("FloodChannel", V(12, 5.5, 140), ORIGIN + V((i - 2) * 40, 2.5, 0), C(65, 160, 218), Enum.Material.SmoothPlastic)
            table.insert(ctx.data.channels, p)
        end
    end,
    update = function(ctx, dt)
        local active = ctx.time % 9 > 2
        for i, p in ipairs(ctx.data.channels) do
            p.Position = ORIGIN + V((i - 2) * 40 + math.sin(ctx.time * 0.25 + i) * 7, 2.5, 0)
            p.Transparency = active and 0.4 or 0.85
            if active then eachAlive(function(player, humanoid, root)
                if Threat.inside(root, p) then hurt(humanoid, 10 * dt); Threat.slow(player, 0.75, 0.4); root:ApplyImpulse(V(0, 0, 48 * dt) * root.AssemblyMass) end
            end) end
        end
        precipitation(ctx, C(156, 210, 238), false, dt)
    end,
}
handlers.waterspout = {
    start = function(ctx)
        weather(C(78, 132, 165), 240, 1)
        ctx.data.spouts = {}
        for i = 1, 2 do
            local rings = {}
            for j = 1, 8 do rings[j] = Threat.column("Waterspout", ORIGIN, 2.4, 3 + j * 1.25, C(104, 183, 214), 0.5) end
            ctx.data.spouts[i] = rings
        end
    end,
    update = function(ctx, dt)
        for i, rings in ipairs(ctx.data.spouts) do
            local center = ORIGIN + V(math.sin(ctx.time * 0.2 + i * math.pi) * 36, 0, math.cos(ctx.time * 0.17 + i * math.pi) * 33)
            for j, p in ipairs(rings) do p.CFrame = CFrame.new(center + V(math.sin(ctx.time * 4 + j) * 1.1, j * 3, 0)) * CFrame.Angles(0, ctx.time, math.pi / 2) end
            eachAlive(function(_, humanoid, root)
                local delta = center - root.Position
                local pull = V(delta.X, 0, delta.Z)
                if pull.Magnitude < 13 and pull.Magnitude > 0.1 and root.Position.Y < ORIGIN.Y + 32 then
                    hurt(humanoid, 9 * dt)
                    root:ApplyImpulse((pull.Unit * 35 + V(0, 53, 0)) * root.AssemblyMass * dt)
                end
            end)
        end
    end,
}
handlers.roguewave = {
    start = function(ctx)
        weather(C(78, 139, 176), 300, 1.3)
        ctx.data.wave = effect("RogueWave", V(8, 29, 146), ORIGIN, C(41, 147, 193), Enum.Material.SmoothPlastic)
        ctx.data.wave.Transparency = 0.32
        ctx.data.crest = effect("WaveCrest", V(10, 1.3, 147), ORIGIN, C(207, 245, 247))
        ctx.data.index = -1
    end,
    update = function(ctx, dt)
        local index = math.floor(ctx.time / 14)
        if index ~= ctx.data.index then ctx.data.index = index; ctx.data.angle = rng:NextNumber(0, math.pi * 2); ctx.data.hits = {} end
        local direction = V(math.cos(ctx.data.angle), 0, math.sin(ctx.data.angle))
        local height = 18 + (index % 3) * 5
        local center = ORIGIN + direction * (-92 + (ctx.time % 14) * 14)
        ctx.data.wave.Size = V(8, height, 146)
        ctx.data.wave.CFrame = CFrame.new(center + V(0, height / 2, 0)) * CFrame.Angles(0, -ctx.data.angle, 0)
        ctx.data.crest.CFrame = CFrame.new(center + V(0, height, 0)) * CFrame.Angles(0, -ctx.data.angle, 0)
        eachAlive(function(player, humanoid, root)
            if not ctx.data.hits[player] and Threat.inside(root, ctx.data.wave) then
                ctx.data.hits[player] = true
                hurt(humanoid, 37)
                root:ApplyImpulse((direction * 34 + V(0, 15, 0)) * root.AssemblyMass)
            end
        end)
    end,
}
handlers.boilingrain = {
    start = function() weather(C(173, 160, 140), 220, 1.2) end,
    update = function(ctx, dt)
        precipitation(ctx, C(245, 194, 126), false, dt)
        every(ctx, "hotSplash", 1.8, dt, function()
            local p = targetPoint()
            warning(ctx, p, 7, C(255, 166, 86), 1.5, function()
                Threat.field(ctx, p, 4, C(231, 153, 78), 9, {grow = 3, damage = 18})
                local steam = Threat.column("HotSteam", p, 12, 5, C(229, 222, 207), 0.7)
                TweenService:Create(steam, TweenInfo.new(1.4), {Transparency = 1}):Play()
                Debris:AddItem(steam, 1.5)
            end)
        end)
    end,
}
handlers.icebergs = {
    start = function(ctx) weather(C(133, 183, 210), 280, 1.3); ctx.data.floes = {} end,
    update = function(ctx, dt)
        every(ctx, "iceFloes", 2, dt, function()
            local p = effect("IceFloe", V(rng:NextNumber(7, 12), 7, rng:NextNumber(7, 12)), ORIGIN + V(-82, 3.5, rng:NextNumber(-52, 52)), C(175, 225, 237), Enum.Material.Ice)
            p.CFrame = p.CFrame * CFrame.Angles(0, rng:NextNumber(-0.3, 0.3), 0)
            table.insert(ctx.data.floes, {part = p, hits = {}, crush = 0})
        end)
        for i = #ctx.data.floes, 1, -1 do
            local ice = ctx.data.floes[i]
            ice.part.Position = ice.part.Position + V(23 * dt, 0, 0)
            eachAlive(function(player, humanoid, root)
                if Threat.inside(root, ice.part) and ctx.time - (ice.hits[player] or -10) > 1.3 then
                    ice.hits[player] = ctx.time; hurt(humanoid, 25)
                    root:ApplyImpulse(V(27, 9, 0) * root.AssemblyMass)
                end
            end)
            if ctx.time > ice.crush then ice.crush = ctx.time + 1.4; breakNear(ice.part.Position, 8, 1) end
            if ice.part.Position.X > ORIGIN.X + 88 then ice.part:Destroy(); table.remove(ctx.data.floes, i) end
        end
    end,
}
handlers.avalanche = {
    start = function(ctx) weather(C(199, 217, 226), 135, 1.2); ctx.data.snow = {} end,
    update = function(ctx, dt)
        every(ctx, "avalanche", 3.8, dt, function()
            local z = rng:NextNumber(-44, 44)
            warning(ctx, ORIGIN + V(-55, 0, z), 13, C(177, 224, 250), 1.5, function()
                for j = -1, 1 do
                    local p = effect("AvalancheMass", V(17, 13, 17), ORIGIN + V(-84 - math.abs(j) * 6, 5, z + j * 12), C(228, 239, 241), Enum.Material.Snow)
                    p.Shape = Enum.PartType.Ball
                    table.insert(ctx.data.snow, {part = p, hits = {}})
                end
            end)
        end)
        for i = #ctx.data.snow, 1, -1 do
            local mass = ctx.data.snow[i]
            mass.part.Position = mass.part.Position + V(22 * dt, 0, 0)
            eachAlive(function(player, humanoid, root)
                if Threat.inside(root, mass.part) and ctx.time - (mass.hits[player] or -10) > 1.5 then
                    if not workspace:Raycast(root.Position - V(12, 0, 0), V(12, 0, 0), queryParams()) then
                        mass.hits[player] = ctx.time; hurt(humanoid, 28); Threat.slow(player, 0.5, 2)
                        root:ApplyImpulse(V(22, 7, 0) * root.AssemblyMass)
                    end
                end
            end)
            if mass.part.Position.X > ORIGIN.X + 90 then mass.part:Destroy(); table.remove(ctx.data.snow, i) end
        end
    end,
}
handlers.quicksand = {
    start = function() weather(C(193, 164, 112), 350, 1.7) end,
    update = function(ctx, dt)
        every(ctx, "quicksand", 3, dt, function()
            local p = Threat.groundPoint()
            warning(ctx, p, 10, C(229, 185, 105), 1.5, function() Threat.field(ctx, p, 3, C(151, 118, 70), 19, {grow = 8, damage = 9, slow = 0.45, jumpSafe = true}) end)
        end)
    end,
}
handlers.rockspires = {
    start = function() weather(C(133, 136, 135), 330, 1.3) end,
    update = function(ctx, dt)
        every(ctx, "spires", 2.6, dt, function()
            local p = Threat.groundPoint()
            warning(ctx, p, 6, C(201, 178, 139), 1.8, function()
                local spire = effect("RisingSpire", V(7, 1, 7), p + V(0, 0.5, 0), C(112, 116, 111), Enum.Material.Rock)
                spire.Parent = Threat.solids
                spire.CanCollide, spire.CanQuery = true, true
                spire.CastShadow = true
                TweenService:Create(spire, TweenInfo.new(1.2), {Size = V(7, 29, 7), Position = p + V(0, 14.5, 0)}):Play()
                eachAlive(function(_, humanoid, root)
                    if horizontal(root.Position, p) < 5.5 and root.Position.Y < p.Y + 30 then hurt(humanoid, 28); root:ApplyImpulse(V(0, 30, 0) * root.AssemblyMass) end
                end)
                Debris:AddItem(spire, 16)
            end)
        end)
    end,
}
handlers.subsidence = {
    start = function() weather(C(161, 142, 112), 300, 1.4) end,
    update = function(ctx, dt)
        every(ctx, "settlement", 3.6, dt, function()
            local tiles = {}
            for _, p in ipairs(Threat.cache.grounds) do if p.Parent and not p:GetAttribute("Settled") then table.insert(tiles, p) end end
            if #tiles == 0 then return end
            local tile = tiles[rng:NextInteger(1, #tiles)]
            tile:SetAttribute("Settled", true); tile.Color = C(205, 165, 89)
            warning(ctx, tile.Position + V(0, 1.6, 0), 11, C(224, 179, 92), 2, function()
                if not tile.Parent then return end
                eachAlive(function(_, humanoid, root)
                    local hit = workspace:Raycast(root.Position, V(0, -7, 0), queryParams())
                    if hit and hit.Instance == tile then hurt(humanoid, 15) end
                end)
                TweenService:Create(tile, TweenInfo.new(3), {CFrame = tile.CFrame * CFrame.new(0, -6, 0) * CFrame.Angles(0.12, 0, rng:NextNumber(-0.17, 0.17)), Color = C(119, 107, 87)}):Play()
            end)
        end)
    end,
}
handlers.aftershock = {
    start = function() weather(C(141, 139, 129), 350, 1.3) end,
    update = function(ctx, dt)
        every(ctx, "aftershock", 8, dt, function()
            local p = Threat.groundPoint()
            warning(ctx, p, 6, C(235, 185, 104), 1.7, function()
                for j = 0, 2 do
                    local marker = effect("PulseDelay", V(0.1, 0.1, 0.1), p, C(227, 181, 106)); marker.Transparency = 1
                    table.insert(ctx.pending, {at = ctx.time + j * 0.8, marker = marker, callback = function()
                        Threat.pulse(ctx, p, C(237, 185, 100), 24, {jumpSafe = true, speed = 29, limit = 140})
                    end})
                end
                randomBreak(3)
            end)
        end)
    end,
}
handlers.firefront = {
    start = function(ctx)
        weather(C(172, 119, 83), 230, 1.1)
        ctx.data.blocks = {}
        for i = 1, 12 do
            local p = effect("FireFront", V(7, 2, 10), ORIGIN, C(238, 119, 44))
            local fire = Instance.new("Fire"); fire.Size = 14; fire.Heat = 9; fire.Parent = p
            ctx.data.blocks[i] = {part = p, fire = fire}
        end
    end,
    update = function(ctx, dt)
        local cycle = math.floor(ctx.time / 11)
        local gap = (cycle * 3) % 10 + 1
        local x = -90 + ctx.time % 11 * 17
        for i, block in ipairs(ctx.data.blocks) do
            local active = i ~= gap and i ~= gap + 1
            block.part.Position = ORIGIN + V(x, 1.2, -66 + i * 11)
            block.part.Transparency, block.fire.Enabled = active and 0.4 or 1, active
            if active then eachAlive(function(_, humanoid, root)
                if math.abs(root.Position.X - ORIGIN.X - x) < 5 and math.abs(root.Position.Z - block.part.Position.Z) < 6 and root.Position.Y < ORIGIN.Y + 12 then hurt(humanoid, 17 * dt) end
            end) end
        end
    end,
}
handlers.fumaroles = {
    start = function(ctx)
        weather(C(158, 157, 117), 250, 1.1)
        ctx.data.vents = {}
        for i = 1, 5 do
            local p = Threat.groundPoint()
            local base = Threat.column("VolcanicVent", p, 2.5, 5, C(109, 106, 82), 0)
            base.Material = Enum.Material.Rock
            local gas = Threat.column("FumaroleGas", p, 17, 12, C(197, 192, 125), 0.7)
            table.insert(ctx.data.vents, {base = base, gas = gas, position = p})
        end
    end,
    update = function(ctx, dt)
        for i, vent in ipairs(ctx.data.vents) do
            local stage = (ctx.time + i * 1.8) % 9
            local active = stage > 3 and stage < 7
            vent.gas.Transparency = active and 0.57 or 1
            vent.base.Color = stage > 1 and stage < 7 and C(221, 167, 73) or C(109, 106, 82)
            if active then eachAlive(function(_, humanoid, root)
                if horizontal(root.Position, vent.position) < 8 and math.abs(root.Position.Y - vent.position.Y) < 19 then hurt(humanoid, 12 * dt) end
            end) end
        end
    end,
}
handlers.pyroclastic = {
    start = function(ctx)
        weather(C(128, 111, 105), 120, 0.8)
        ctx.data.cloud = effect("PyroclasticFront", V(15, 23, 144), ORIGIN, C(137, 114, 101), Enum.Material.SmoothPlastic)
        ctx.data.cloud.Transparency = 0.65
        ctx.data.lobes = {}
        for i = -3, 3 do
            local p = effect("AshCloudLobe", V(22, 22, 26), ORIGIN, C(150, 128, 113), Enum.Material.SmoothPlastic)
            p.Shape = Enum.PartType.Ball; p.Transparency = 0.45; table.insert(ctx.data.lobes, p)
        end
    end,
    update = function(ctx, dt)
        local direction = V(math.cos(0.58), 0, math.sin(0.58))
        local distance = -99 + math.max(0, ctx.time % 15 - 3) * 17
        ctx.data.cloud.CFrame = CFrame.new(ORIGIN + direction * distance + V(0, 10, 0)) * CFrame.Angles(0, -0.58, 0)
        for i, p in ipairs(ctx.data.lobes) do p.Position = ctx.data.cloud.CFrame:PointToWorldSpace(V(0, 2 + math.sin(ctx.time + i), (i - 4) * 21)) end
        eachAlive(function(player, humanoid, root)
            if Threat.inside(root, ctx.data.cloud) and not workspace:Raycast(root.Position - direction * 16, direction * 16, queryParams()) then
                hurt(humanoid, 19 * dt); Threat.slow(player, 0.6, 0.4)
                root:ApplyImpulse(direction * root.AssemblyMass * 40 * dt)
            end
        end)
    end,
}
handlers.embers = {
    start = function() weather(C(168, 116, 87), 240, 1) end,
    update = function(ctx, dt)
        every(ctx, "embers", 0.7, dt, function()
            local sign = math.floor(ctx.time / 12) % 2 == 0 and -1 or 1
            local z, y = rng:NextNumber(-56, 56), rng:NextNumber(5, 23)
            local shot = projectile(ctx, ORIGIN + V(sign * 80, y, z), ORIGIN + V(-sign * 70, y - 3, z + rng:NextNumber(-12, 12)), 30, 1.5, C(255, 159, 65), 18, 4, "meteor")
            if shot then shot.ember = true end
        end)
    end,
}
handlers.thermalpulse = {
    start = function(ctx)
        weather(C(224, 190, 137), 600, 2)
        ctx.data.sun = effect("ThermalSun", V(13, 13, 13), ORIGIN + V(-35, 90, -45), C(255, 208, 127))
        ctx.data.sun.Shape = Enum.PartType.Ball
    end,
    update = function(ctx, dt)
        ctx.data.sun.Transparency = 0.15 + 0.35 * (0.5 + math.sin(ctx.time * 0.9) * 0.5)
        every(ctx, "thermal", 8, dt, function()
            warning(ctx, ORIGIN, 100, C(255, 181, 83), 2.5, function()
                eachAlive(function(_, humanoid, root) if not sheltered(root) then hurt(humanoid, 29) end end)
            end)
        end)
    end,
}

handlers.balllightning = {
    start = function(ctx) weather(C(99, 115, 161), 230, 0.8); ctx.data.orbs = {} end,
    update = function(ctx, dt)
        every(ctx, "orb", 6, dt, function()
            local target = Threat.pickPlayer()
            if not target or #ctx.data.orbs >= 3 then return end
            local position = target.root.Position - V(0, 2.5, 0)
            warning(ctx, position, 6, C(129, 178, 255), 1.7, function()
                local p = effect("BallLightning", V(3.8, 3.8, 3.8), ORIGIN + V(rng:NextNumber() < 0.5 and -64 or 64, position.Y - ORIGIN.Y + 7, rng:NextNumber(-40, 40)), C(160, 203, 255))
                p.Shape = Enum.PartType.Ball
                local light = Instance.new("PointLight"); light.Color = p.Color; light.Brightness = 1.5; light.Range = 15; light.Parent = p
                table.insert(ctx.data.orbs, {part = p, target = target, born = ctx.time, spark = 0})
            end)
        end)
        for i = #ctx.data.orbs, 1, -1 do
            local orb = ctx.data.orbs[i]
            if not orb.target.root.Parent or orb.target.humanoid.Health <= 0 then orb.target = Threat.pickPlayer() end
            local remove = not orb.target or ctx.time - orb.born > 10
            if not remove then
                local delta = orb.target.root.Position + V(0, 1, 0) - orb.part.Position
                local step = delta.Magnitude > 0.1 and delta.Unit * math.min(delta.Magnitude, 13 * dt) or V(0, 0, 0)
                local wall = workspace:Raycast(orb.part.Position, step, queryParams())
                if wall or delta.Magnitude < 4.5 then
                    blast(wall and wall.Position or orb.part.Position, 8, 36, C(151, 199, 255), 1)
                    remove = true
                else orb.part.Position = orb.part.Position + step end
                if ctx.time > orb.spark then
                    orb.spark = ctx.time + 0.5
                    for j = 1, 3 do Threat.line(orb.part.Position, orb.part.Position + V(rng:NextNumber(-4, 4), rng:NextNumber(-3, 3), rng:NextNumber(-4, 4)), C(189, 225, 255), 0.1, 0.3) end
                end
            end
            if remove then orb.part:Destroy(); table.remove(ctx.data.orbs, i) end
        end
    end,
}
handlers.chainlightning = {
    start = function() weather(C(91, 110, 149), 230, 0.7) end,
    update = function(ctx, dt)
        every(ctx, "chain", 4.8, dt, function()
            local first = Threat.pickPlayer()
            if not first then return end
            local p = first.root.Position - V(0, 2.5, 0)
            warning(ctx, p, 7, C(149, 193, 255), 1.7, function()
                if not first.root.Parent or first.humanoid.Health <= 0 or horizontal(first.root.Position, p) > 8 or sheltered(first.root) then return end
                local current, seen = first, {}
                local from = first.root.Position + V(0, 55, 0)
                for hop = 1, 4 do
                    if not current then break end
                    seen[current.player] = true
                    Threat.line(from, current.root.Position, C(180, 221, 255), 0.3, 0.45)
                    hurt(current.humanoid, 36 - hop * 3)
                    from = current.root.Position
                    local nextTarget, nearest = nil, 15
                    eachAlive(function(player, humanoid, root)
                        local delta = root.Position - from
                        if not seen[player] and delta.Magnitude < nearest and not workspace:Raycast(from, delta, queryParams()) then
                            nextTarget, nearest = {player = player, humanoid = humanoid, root = root}, delta.Magnitude
                        end
                    end)
                    current = nextTarget
                end
            end)
        end)
    end,
}
handlers.staticsquall = {
    start = function(ctx) weather(C(132, 141, 173), 260, 1.1); ctx.data.charge = {} end,
    update = function(ctx, dt)
        eachAlive(function(player, humanoid, root)
            local hit = workspace:Raycast(root.Position, V(0, -6, 0), queryParams())
            local material = hit and hit.Material
            local metal = material == Enum.Material.Metal or material == Enum.Material.DiamondPlate or material == Enum.Material.CorrodedMetal
            local value = math.clamp((ctx.data.charge[player] or 0) + (metal and humanoid.FloorMaterial ~= Enum.Material.Air and 21 or -28) * dt, 0, 100)
            if value >= 90 then
                hurt(humanoid, 27); value = 15
                Threat.line(root.Position + V(-3, 3, 0), root.Position + V(3, -1, 0), C(184, 203, 255), 0.2, 0.4)
            end
            ctx.data.charge[player] = value
            player:SetAttribute("BlueCharge", value)
        end)
        every(ctx, "metalSparks", 0.8, dt, function()
            if #Threat.cache.metals == 0 then return end
            local p = Threat.cache.metals[rng:NextInteger(1, #Threat.cache.metals)]
            if p.Parent and p.Anchored then Threat.line(p.Position + V(0, p.Size.Y / 2 + 0.5, 0), p.Position + V(3, p.Size.Y / 2 + 2, 0), C(167, 204, 255), 0.16, 0.5) end
        end)
    end,
}
handlers.drymicroburst = {
    start = function() weather(C(145, 154, 166), 280, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "microburst", 3.8, dt, function()
            local p = targetPoint()
            warning(ctx, p, 16, C(178, 214, 233), 2, function()
                local column = Threat.column("Downdraft", p, 44, 30, C(191, 216, 225), 0.82)
                TweenService:Create(column, TweenInfo.new(0.8), {Transparency = 1}):Play(); Debris:AddItem(column, 0.9)
                for j = 1, 8 do
                    local angle = j * math.pi / 4
                    Threat.line(p + V(math.cos(angle) * 6, 40, math.sin(angle) * 6), p + V(math.cos(angle) * 17, 1, math.sin(angle) * 17), C(183, 218, 233), 0.13, 0.7)
                end
                eachAlive(function(_, humanoid, root)
                    if horizontal(root.Position, p) < 16 and root.Position.Y < p.Y + 45 and not sheltered(root) then
                        hurt(humanoid, 31)
                        local direction = V(root.Position.X - p.X, 0, root.Position.Z - p.Z)
                        root:ApplyImpulse(((direction.Magnitude > 0.1 and direction.Unit or V(1, 0, 0)) * 35 + V(0, -17, 0)) * root.AssemblyMass)
                    end
                end)
            end)
        end)
    end,
}
handlers.wallcloud = {
    start = function(ctx)
        weather(C(114, 127, 139), 185, 0.8)
        ctx.data.left = effect("LeftCloudWall", V(8, 27, 60), ORIGIN, C(119, 137, 153), Enum.Material.SmoothPlastic)
        ctx.data.right = effect("RightCloudWall", V(8, 27, 60), ORIGIN, C(119, 137, 153), Enum.Material.SmoothPlastic)
        ctx.data.left.Transparency, ctx.data.right.Transparency = 0.55, 0.55
        ctx.data.guides = {effect("EyeEdge", V(0.3, 26, 0.3), ORIGIN, C(135, 216, 238)), effect("EyeEdge", V(0.3, 26, 0.3), ORIGIN, C(135, 216, 238))}
    end,
    update = function(ctx, dt)
        local x, gap = -92 + (ctx.time % 14) * 14, math.sin(ctx.time * 0.27) * 34
        ctx.data.left.Size = V(8, 27, 62 + gap)
        ctx.data.left.Position = ORIGIN + V(x, 13, (-82 + gap) / 2)
        ctx.data.right.Size = V(8, 27, 62 - gap)
        ctx.data.right.Position = ORIGIN + V(x, 13, (82 + gap) / 2)
        for i, p in ipairs(ctx.data.guides) do p.Position = ORIGIN + V(x, 13, gap + (i == 1 and -10 or 10)) end
        eachAlive(function(_, humanoid, root)
            if (Threat.inside(root, ctx.data.left, 0.4) or Threat.inside(root, ctx.data.right, 0.4)) and not workspace:Raycast(root.Position - V(13, 0, 0), V(13, 0, 0), queryParams()) then
                hurt(humanoid, 19 * dt); root:ApplyImpulse(V(34 * dt, 0, 0) * root.AssemblyMass)
            end
        end)
    end,
}
handlers.freezingfog = {
    start = function(ctx)
        weather(C(173, 202, 222), 170, 1.2)
        ctx.data.banks, ctx.data.cold = {}, {}
        for i = 1, 4 do
            local p = effect("ColdFogBank", V(25, 9, 24), ORIGIN, C(192, 221, 237), Enum.Material.SmoothPlastic)
            p.Shape = Enum.PartType.Ball; p.Transparency = 0.65; ctx.data.banks[i] = p
        end
    end,
    update = function(ctx, dt)
        for i, p in ipairs(ctx.data.banks) do p.Position = ORIGIN + V(math.sin(ctx.time * 0.12 + i * 2) * 40, 3, math.cos(ctx.time * 0.16 + i) * 41) end
        eachAlive(function(player, humanoid, root)
            local inside = false
            for _, p in ipairs(ctx.data.banks) do if Threat.inside(root, p) then inside = true; break end end
            local protected = sheltered(root) or (player:GetAttribute("BlueWarmUntil") or 0) > os.clock()
            local cold = math.clamp((ctx.data.cold[player] or 0) + (inside and not protected and 11 or -16) * dt, 0, 100)
            ctx.data.cold[player] = cold; player:SetAttribute("BlueCold", cold)
            if cold > 60 then hurt(humanoid, 7 * dt); Threat.slow(player, 0.68, 0.4) end
        end)
    end,
}
handlers.icicles = {
    start = function() weather(C(157, 192, 215), 260, 1.3) end,
    update = function(ctx, dt)
        every(ctx, "icicles", 1.8, dt, function()
            local roofs = {}
            for _, roof in ipairs(Threat.cache.roofs) do if roof.Parent and roof.Anchored then table.insert(roofs, roof) end end
            if #roofs == 0 then return end
            for _ = 1, 3 do
                local roof = roofs[rng:NextInteger(1, #roofs)]
                local start = roof.CFrame:PointToWorldSpace(V(rng:NextNumber(-roof.Size.X * 0.4, roof.Size.X * 0.4), -roof.Size.Y / 2 - 1.8, rng:NextNumber(-roof.Size.Z * 0.4, roof.Size.Z * 0.4)))
                local hit = workspace:Raycast(start, V(0, -100, 0), queryParams())
                if hit then
                    local target = hit.Position
                    warning(ctx, target, 3.8, C(158, 220, 247), 1.6, function()
                        local shot = projectile(ctx, start, target, 42, 1.2, C(177, 226, 249), 27, 3.8, "ice")
                        if shot then shot.part.Size = V(1.2, 5.5, 1.2) end
                    end)
                end
            end
        end)
    end,
}
handlers.whiteout = {
    start = function(ctx)
        weather(C(221, 231, 236), 55, 1.5)
        ctx.data.heaters = {}
        for i = 1, 3 do
            local position = Threat.groundPoint()
            local p = Threat.column("WarmBeacon", position, 4, 1.8, C(255, 193, 110), 0)
            p.Material = Enum.Material.Neon
            local glow = Instance.new("Highlight")
            glow.Adornee, glow.FillColor, glow.OutlineColor = p, C(255, 204, 134), C(255, 228, 183)
            glow.FillTransparency, glow.OutlineTransparency = 0.3, 0
            glow.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            glow.Parent = p
            local light = Instance.new("PointLight"); light.Color = p.Color; light.Brightness = 1; light.Range = 20; light.Parent = p
            Threat.disc("WarmArea", position + V(0, 0.2, 0), 12, C(255, 204, 138), 0.87)
            table.insert(ctx.data.heaters, position)
        end
    end,
    update = function(ctx, dt)
        precipitation(ctx, C(241, 248, 252), true, dt)
        eachAlive(function(player, humanoid, root)
            local warm = sheltered(root)
            for _, position in ipairs(ctx.data.heaters) do if (root.Position - position).Magnitude < 13 then warm = true; player:SetAttribute("BlueWarmUntil", os.clock() + 0.4); break end end
            if not warm then hurt(humanoid, 7 * dt); Threat.slow(player, 0.8, 0.4) end
        end)
    end,
}
handlers.snowdrifts = {
    start = function(ctx) weather(C(190, 214, 225), 220, 1.3); ctx.data.created = 0 end,
    update = function(ctx, dt)
        precipitation(ctx, C(238, 246, 250), true, dt)
        every(ctx, "snowdrift", 3.3, dt, function()
            if ctx.data.created >= 11 then return end
            ctx.data.created = ctx.data.created + 1
            local p = Threat.groundPoint()
            warning(ctx, p, 7, C(181, 222, 244), 2, function()
                local mound = effect("GrowingSnowdrift", V(1, 1, 1), p + V(0, 0.5, 0), C(222, 239, 244), Enum.Material.Snow)
                mound.Shape = Enum.PartType.Ball
                mound.Parent = Threat.solids
                mound.CanCollide, mound.CanQuery = true, true
                mound.CastShadow = true
                TweenService:Create(mound, TweenInfo.new(2.8), {Size = V(14, 9, 14), Position = p + V(0, 4.5, 0)}):Play()
                eachAlive(function(_, humanoid, root)
                    if horizontal(root.Position, p) < 7 and math.abs(root.Position.Y - p.Y) < 9 then hurt(humanoid, 19); root:ApplyImpulse(V(0, 23, 0) * root.AssemblyMass) end
                end)
            end)
        end)
    end,
}
handlers.sleet = {
    start = function() weather(C(144, 181, 208), 220, 1) end,
    update = function(ctx, dt)
        every(ctx, "sleet", 0.6, dt, function()
            local sign = math.floor(ctx.time / 9) % 2 == 0 and -1 or 1
            workspace.GlobalWind = V(-sign * 60, 0, 10)
            for _ = 1, 3 do
                local z, y = rng:NextNumber(-55, 55), rng:NextNumber(5, 24)
                local shot = projectile(ctx, ORIGIN + V(sign * 80, y, z), ORIGIN + V(-sign * 72, y - 3, z + 12), 58, 1, C(164, 219, 246), 11, 2.8, "ice")
                if shot then shot.slow = 0.65 end
            end
        end)
    end,
}
handlers.dustdevils = {
    start = function(ctx)
        weather(C(181, 153, 111), 260, 1.4)
        ctx.data.devils = {}
        for i = 1, 6 do
            local rings = {}
            for j = 1, 3 do rings[j] = Threat.column("DustDevil", ORIGIN, 3, 2 + j * 2.3, C(172, 142, 103), 0.55) end
            ctx.data.devils[i] = rings
        end
    end,
    update = function(ctx, dt)
        for i, rings in ipairs(ctx.data.devils) do
            local center = ORIGIN + V(math.sin(ctx.time * 0.13 + i * 2) * 49, 0, math.cos(ctx.time * 0.17 + i) * 44)
            for j, p in ipairs(rings) do p.CFrame = CFrame.new(center + V(math.sin(ctx.time * 3 + j), j * 3, 0)) * CFrame.Angles(0, ctx.time * 2, math.pi / 2) end
            eachAlive(function(_, humanoid, root)
                local delta = V(center.X - root.Position.X, 0, center.Z - root.Position.Z)
                if delta.Magnitude < 8 and delta.Magnitude > 0.1 and root.Position.Y < ORIGIN.Y + 15 then
                    hurt(humanoid, 7 * dt); root:ApplyImpulse((delta.Unit * 42 + V(0, 24, 0)) * root.AssemblyMass * dt)
                end
            end)
        end
    end,
}
handlers.lahar = {
    start = function(ctx)
        weather(C(126, 112, 97), 220, 1.1)
        ctx.data.branches = {}
        for _, angle in ipairs({-0.55, 0, 0.55}) do
            local p = effect("LaharChannel", V(10, 4.5, 132), ORIGIN + V(math.sin(angle) * 11, 2, -4), C(110, 90, 70), Enum.Material.Ground)
            p.CFrame = p.CFrame * CFrame.Angles(0, angle, 0)
            table.insert(ctx.data.branches, {part = p, direction = V(math.sin(angle), 0, math.cos(angle))})
        end
    end,
    update = function(ctx, dt)
        local active = ctx.time % 12 > 2 and ctx.time % 12 < 10
        for _, branch in ipairs(ctx.data.branches) do
            branch.part.Transparency = active and 0.2 or 0.82
            if active then eachAlive(function(player, humanoid, root)
                if Threat.inside(root, branch.part) then hurt(humanoid, 14 * dt); Threat.slow(player, 0.6, 0.4); root:ApplyImpulse(branch.direction * 35 * dt * root.AssemblyMass) end
            end) end
        end
        every(ctx, "laharStones", 2.2, dt, function()
            if not active then return end
            local branch = ctx.data.branches[rng:NextInteger(1, #ctx.data.branches)]
            projectile(ctx, ORIGIN + V(0, 5, -67), ORIGIN + branch.direction * 65 + V(0, 3, 0), 27, 3.2, C(104, 94, 80), 17, 4, "rock")
        end)
    end,
}
handlers.sulfur = {
    start = function() weather(C(169, 177, 108), 220, 1.1) end,
    update = function(ctx, dt)
        every(ctx, "sulfurLake", 3, dt, function()
            local p = Threat.groundPoint()
            warning(ctx, p, 12, C(225, 219, 106), 1.8, function() Threat.field(ctx, p, 2.5, C(193, 187, 68), 24, {grow = 10, damage = 23, transparency = 0.4}) end)
        end)
        every(ctx, "sulfurBubble", 1.2, dt, function()
            if #ctx.fields == 0 then return end
            local f = ctx.fields[rng:NextInteger(1, #ctx.fields)]
            local p = effect("SulfurBubble", V(1.4, 1.4, 1.4), f.position + V(rng:NextNumber(-2, 2), 0.8, rng:NextNumber(-2, 2)), C(232, 224, 121), Enum.Material.SmoothPlastic)
            p.Shape = Enum.PartType.Ball
            TweenService:Create(p, TweenInfo.new(1), {Position = p.Position + V(0, 3, 0), Transparency = 1}):Play(); Debris:AddItem(p, 1.1)
        end)
    end,
}
handlers.meteorswarm = {
    start = function() weather(C(110, 102, 125), 370, 0.8); Lighting.ClockTime = 19 end,
    update = function(ctx, dt)
        every(ctx, "swarm", 6, dt, function()
            local target = targetPoint()
            warning(ctx, target, 19, C(255, 169, 102), 2.2, function()
                local burst = target + V(0, 48, 0)
                local mother = effect("FragmentingMeteor", V(7, 7, 7), target + V(-8, 81, 0), C(255, 147, 68))
                mother.Shape = Enum.PartType.Ball
                TweenService:Create(mother, TweenInfo.new(0.9, Enum.EasingStyle.Linear), {Position = burst}):Play()
                table.insert(ctx.pending, {at = ctx.time + 0.9, marker = mother, callback = function()
                    blast(burst, 8, 0, C(255, 189, 112))
                    for j = 1, 5 do
                        local offset = V(math.cos(j * 2.4) * 12, 0, math.sin(j * 2.4) * 12)
                        local aim = surfaceAt(math.clamp(target.X - ORIGIN.X + offset.X, -65, 65), math.clamp(target.Z - ORIGIN.Z + offset.Z, -65, 65))
                        projectile(ctx, burst, aim, 64, 3, C(246, 153, 78), 25, 6, "meteor")
                    end
                end})
            end)
        end)
    end,
}
handlers.meteorimpact = {
    start = function(ctx) weather(C(111, 99, 112), 410, 0.8); Lighting.ClockTime = 18.5; ctx.data.launched = false end,
    update = function(ctx, dt)
        if ctx.time >= 3 and not ctx.data.launched then
            ctx.data.launched = true
            local target = surfaceAt(rng:NextNumber(-22, 22), rng:NextNumber(-22, 22))
            ctx.data.impactPosition = target
            warning(ctx, target, 32, C(255, 153, 79), 6, function()
                local shot = projectile(ctx, target + V(-12, 115, -8), target, 85, 12, C(255, 155, 62), 69, 30, "meteor")
                if shot then shot.asteroid = true end
            end)
        end
        if ctx.data.impactComplete then
            every(ctx, "afterImpact", 4, dt, function()
                local p = ctx.data.impactPosition
                for _ = 1, 2 do
                    local aim = surfaceAt(math.clamp(p.X - ORIGIN.X + rng:NextNumber(-28, 28), -60, 60), math.clamp(p.Z - ORIGIN.Z + rng:NextNumber(-28, 28), -60, 60))
                    warning(ctx, aim, 5, C(237, 165, 104), 1.2, function() projectile(ctx, aim + V(6, 34, -3), aim, 36, 2.5, C(162, 121, 91), 19, 5, "rock") end)
                end
            end)
        end
    end,
}

handlers.surgecross = {
    start = function(ctx)
        weather(C(96, 157, 187), 290, 1.1)
        ctx.data.waves = {}
        for i = 1, 2 do
            local p = effect("CrossSurge", i == 1 and V(7, 11, 145) or V(145, 11, 7), ORIGIN, C(69, 164, 202), Enum.Material.SmoothPlastic)
            p.Transparency = 0.42
            ctx.data.waves[i] = {part = p, index = -1, hits = {}}
        end
    end,
    update = function(ctx, dt)
        for i, wave in ipairs(ctx.data.waves) do
            local clock = ctx.time + (i - 1) * 4.5
            local index = math.floor(clock / 12)
            if index ~= wave.index then wave.index, wave.hits = index, {} end
            local offset = -92 + clock % 12 * 16
            wave.part.Position = ORIGIN + (i == 1 and V(offset, 5, 0) or V(0, 5, offset))
            eachAlive(function(player, humanoid, root)
                if not wave.hits[player] and Threat.inside(root, wave.part) then
                    wave.hits[player] = true; hurt(humanoid, 28)
                    root:ApplyImpulse((i == 1 and V(25, 9, 0) or V(0, 9, 25)) * root.AssemblyMass)
                end
            end)
        end
    end,
}
handlers.tidalbasins = {
    start = function(ctx)
        weather(C(105, 162, 190), 310, 1.2); ctx.data.basins = {}
        for i = 1, 3 do
            local point = Threat.groundPoint()
            local water = Threat.column("TidalBasin", point, 1, 32, C(73, 166, 207), 0.52)
            Threat.disc("BasinBoundary", point + V(0, 0.12, 0), 16, C(133, 211, 232), 0.87)
            table.insert(ctx.data.basins, {part = water, point = point})
        end
    end,
    update = function(ctx, dt)
        for i, basin in ipairs(ctx.data.basins) do
            local height = 1 + (0.5 + 0.5 * math.sin(ctx.time * 0.5 + i * 2)) * 14
            basin.part.Size = V(height, 32, 32)
            basin.part.CFrame = CFrame.new(basin.point + V(0, height / 2, 0)) * CFrame.Angles(0, 0, math.pi / 2)
            eachAlive(function(_, humanoid, root)
                if horizontal(root.Position, basin.point) < 16 and root.Position.Y < basin.point.Y + height + 1 then hurt(humanoid, 9 * dt) end
            end)
        end
    end,
}
handlers.rainbomb = {
    start = function() weather(C(115, 164, 190), 260, 1.1) end,
    update = function(ctx, dt)
        precipitation(ctx, C(161, 219, 237), false, dt)
        every(ctx, "rainbomb", 2.2, dt, function()
            local point = targetPoint()
            warning(ctx, point, 10, C(100, 196, 230), 1.8, function()
                local shot = projectile(ctx, point + V(-6, 73, 0), point, 57, 5.5, C(101, 191, 226), 26, 10, "water")
                if shot then shot.splash = true end
            end)
        end)
    end,
}
handlers.ripcurrent = {
    start = function(ctx)
        weather(C(92, 150, 178), 270, 1.2); ctx.data.currents = {}
        for _, angle in ipairs({-0.6, 0, 0.6}) do
            local p = effect("RipChannel", V(11, 1.4, 130), ORIGIN + V(0, 0.6, 0), C(70, 154, 195), Enum.Material.SmoothPlastic)
            p.CFrame = p.CFrame * CFrame.Angles(0, angle, 0); p.Transparency = 0.5
            table.insert(ctx.data.currents, {part = p, direction = V(math.sin(angle), 0, math.cos(angle))})
        end
    end,
    update = function(ctx, dt)
        for i, current in ipairs(ctx.data.currents) do
            current.part.Transparency = 0.45 + math.sin(ctx.time * 2 + i) * 0.08
            eachAlive(function(player, humanoid, root)
                local localPoint = current.part.CFrame:PointToObjectSpace(root.Position)
                if math.abs(localPoint.X) < 7 and math.abs(localPoint.Z) < 68 and root.Position.Y < ORIGIN.Y + 7 then
                    hurt(humanoid, 5 * dt); Threat.slow(player, 0.75, 0.4)
                    root:ApplyImpulse(current.direction * (localPoint.Z >= 0 and 75 or -75) * dt * root.AssemblyMass)
                end
            end)
        end
    end,
}
handlers.pressurejets = {
    start = function(ctx)
        weather(C(137, 177, 194), 290, 1.2); ctx.data.jets = {}
        for i = 1, 3 do
            local point = ORIGIN + V(-66, 5, (i - 2) * 45)
            local pipe = Threat.column("BrokenWaterPipe", point - V(0, 5, 0), 5, 3, C(92, 122, 136), 0); pipe.Material = Enum.Material.Metal
            local beam = effect("WaterJet", V(2.5, 2.5, 1), point, C(133, 216, 236), Enum.Material.Glass); beam.Transparency = 0.3
            table.insert(ctx.data.jets, {point = point, part = beam})
        end
    end,
    update = function(ctx, dt)
        for i, jet in ipairs(ctx.data.jets) do
            local active = (ctx.time + i) % 9 > 2
            local direction = V(math.cos(math.sin(ctx.time * 0.3 + i) * 0.6), 0, math.sin(math.sin(ctx.time * 0.3 + i) * 0.6))
            local hit = workspace:Raycast(jet.point, direction * 125, queryParams())
            local target = hit and hit.Position or jet.point + direction * 125
            local length = (target - jet.point).Magnitude
            jet.part.Size = V(2.5, 2.5, math.max(0.1, length))
            if length > 0.05 then jet.part.CFrame = CFrame.lookAt((jet.point + target) / 2, target)
            else jet.part.CFrame = CFrame.new(jet.point); active = false end
            jet.part.Transparency = active and 0.3 or 0.88
            if active then eachAlive(function(_, humanoid, root)
                if Threat.segmentDistance(root.Position, jet.point, target) < 3.2 then hurt(humanoid, 14 * dt); root:ApplyImpulse(direction * 38 * dt * root.AssemblyMass) end
            end) end
        end
    end,
}
handlers.groundheave = {
    start = function() weather(C(157, 150, 126), 320, 1.3) end,
    update = function(ctx, dt)
        every(ctx, "heave", 3.6, dt, function()
            local available = {}
            for _, p in ipairs(Threat.cache.grounds) do if p.Parent and not p:GetAttribute("Heaving") then table.insert(available, p) end end
            if #available == 0 then return end
            local tile = available[rng:NextInteger(1, #available)]
            local original = tile.CFrame
            tile:SetAttribute("Heaving", true)
            warning(ctx, tile.Position + V(0, 1.6, 0), 14, C(230, 193, 124), 2.2, function()
                if not tile.Parent then return end
                TweenService:Create(tile, TweenInfo.new(1.4), {CFrame = original * CFrame.new(0, 8, 0)}):Play()
                eachAlive(function(_, humanoid, root)
                    local hit = workspace:Raycast(root.Position, V(0, -7, 0), queryParams())
                    if hit and hit.Instance == tile then hurt(humanoid, 19); root:ApplyImpulse(V(0, 16, 0) * root.AssemblyMass) end
                end)
                Threat.delay(ctx, 5, function() if tile.Parent then TweenService:Create(tile, TweenInfo.new(2), {CFrame = original}):Play(); tile:SetAttribute("Heaving", nil) end end)
            end)
        end)
    end,
}
handlers.rockdomino = {
    start = function(ctx)
        weather(C(138, 143, 139), 300, 1.2); ctx.data.columns = {}
        local x = rng:NextNumber(-25, 25)
        for i = 1, 8 do
            local point = ORIGIN + V(x, 0, -49 + i * 12)
            local p = effect("FallingStoneColumn", V(5, 20, 5), point + V(0, 10, 0), C(125, 137, 136), Enum.Material.Rock)
            p.CastShadow = true
            table.insert(ctx.data.columns, {part = p, point = point, begin = 4 + i * 1.3, hits = {}})
        end
    end,
    update = function(ctx, dt)
        for i, column in ipairs(ctx.data.columns) do
            local tilt = math.clamp((ctx.time - column.begin) / 1.5, 0, 1) * math.pi / 2
            column.part.CFrame = CFrame.new(column.point) * CFrame.Angles(tilt, 0, 0) * CFrame.new(0, 10, 0)
            if ctx.time > column.begin - 2 and not column.marked then column.marked = true; Threat.markPart(column.part, C(223, 189, 128), 3.5) end
            if tilt > 0 and tilt < math.pi / 2 then
                eachAlive(function(player, humanoid, root)
                    if not column.hits[player] and Threat.inside(root, column.part) then column.hits[player] = true; hurt(humanoid, 43) end
                end)
            end
        end
        if ctx.time > 21 then
            every(ctx, "dominoFragments", 3.5, dt, function()
                local p = targetPoint(); warning(ctx, p, 5, C(190, 181, 158), 1.5, function() projectile(ctx, p + V(0, 45, 3), p, 42, 3, C(128, 137, 133), 20, 5, "rock") end)
            end)
        end
    end,
}
handlers.fracturegrid = {
    start = function(ctx)
        weather(C(142, 138, 123), 330, 1.3); ctx.data.tiles = {}; ctx.data.cycle = -1
        for _, p in ipairs(Threat.cache.grounds) do
            local point = p.Position - ORIGIN
            table.insert(ctx.data.tiles, {part = p, frame = p.CFrame, color = p.Color, parity = (math.floor(point.X / 20 + 0.5) + math.floor(point.Z / 20 + 0.5)) % 2})
        end
    end,
    update = function(ctx, dt)
        local cycle, stage = math.floor(ctx.time / 14), ctx.time % 14
        for _, tile in ipairs(ctx.data.tiles) do
            if tile.part.Parent then
                local selected = tile.parity == cycle % 2
                local open = selected and stage >= 4 and stage < 9
                tile.part.CanCollide, tile.part.CanQuery = not open, not open
                tile.part.CFrame = tile.frame * CFrame.new(0, open and -20 or 0, 0)
                tile.part.Color = selected and stage < 4 and C(219, 172, 91) or tile.color
            end
        end
    end,
}
handlers.cliffburst = {
    start = function() weather(C(143, 151, 145), 300, 1.3) end,
    update = function(ctx, dt)
        every(ctx, "slabs", 3.3, dt, function()
            local target = targetPoint()
            warning(ctx, target, 11, C(199, 190, 157), 2, function()
                local shot = projectile(ctx, target + V(-24, 64, 8), target, 60, 7, C(129, 139, 130), 37, 10, "rock")
                if shot then shot.part.Shape = Enum.PartType.Block; shot.part.Size = V(10, 2.5, 8); shot.spin = V(0.2, 0.7, 0.3); shot.hitRadius = 4; shot.slab = true end
            end)
        end)
    end,
}
handlers.rollingfault = {
    start = function(ctx)
        weather(C(160, 154, 132), 350, 1.4); ctx.data.tiles = {}; ctx.data.hits = {}; ctx.data.cycle = -1
        for _, p in ipairs(Threat.cache.grounds) do table.insert(ctx.data.tiles, {part = p, frame = p.CFrame}) end
        ctx.data.ridge = effect("FaultFront", V(3, 0.2, 140), ORIGIN, C(232, 186, 111)); ctx.data.ridge.Transparency = 0.5
    end,
    update = function(ctx, dt)
        local cycle = math.floor(ctx.time / 12)
        if cycle ~= ctx.data.cycle then ctx.data.cycle, ctx.data.hits = cycle, {} end
        local x = -95 + ctx.time % 12 * 16
        ctx.data.ridge.Position = ORIGIN + V(x, 5.3, 0)
        for _, tile in ipairs(ctx.data.tiles) do
            if tile.part.Parent then
                local distance = tile.frame.Position.X - ORIGIN.X - x
                tile.part.CFrame = tile.frame * CFrame.new(0, 5 * math.exp(-(distance * distance) / 160), 0)
            end
        end
        eachAlive(function(player, humanoid, root)
            if not ctx.data.hits[player] and math.abs(root.Position.X - ORIGIN.X - x) < 7 and root.Position.Y < ORIGIN.Y + 11 and humanoid.FloorMaterial ~= Enum.Material.Air then
                ctx.data.hits[player] = true; hurt(humanoid, 24); root:ApplyImpulse(V(9, 15, 0) * root.AssemblyMass)
            end
        end)
    end,
}

handlers.magmafountains = {
    start = function(ctx)
        weather(C(178, 129, 95), 280, 1.2); ctx.data.vents = {}
        for i = 1, 3 do
            local p = Threat.groundPoint()
            local base = Threat.column("MagmaVent", p, 3, 6, C(101, 92, 83), 0); base.Material = Enum.Material.Basalt
            Threat.disc("MagmaGlow", p + V(0, 3.1, 0), 2.4, C(244, 143, 65), 0.1)
            table.insert(ctx.data.vents, p + V(0, 4, 0))
        end
    end,
    update = function(ctx, dt)
        every(ctx, "magmaFountain", 3.6, dt, function()
            local start = ctx.data.vents[rng:NextInteger(1, #ctx.data.vents)]
            for j = 1, 3 do
                local angle = rng:NextNumber(0, math.pi * 2)
                local target = surfaceAt(math.clamp(start.X - ORIGIN.X + math.cos(angle) * 25, -61, 61), math.clamp(start.Z - ORIGIN.Z + math.sin(angle) * 25, -61, 61))
                warning(ctx, target, 7, C(248, 166, 88), 1.4, function()
                    local shot = projectile(ctx, start, target, 40, 2.8, C(251, 136, 54), 28, 7, "lava")
                    if shot then
                        local flight, gravity = 2.6, V(0, -30, 0)
                        shot.gravity = gravity
                        shot.velocity = (target - start) / flight - gravity * (flight / 2)
                    end
                end)
            end
        end)
    end,
}
handlers.firebrands = {
    start = function() weather(C(167, 126, 100), 250, 1.1) end,
    update = function(ctx, dt)
        every(ctx, "firebrand", 1.1, dt, function()
            local z, height = rng:NextNumber(-53, 53), rng:NextNumber(5, 24)
            local shot = projectile(ctx, ORIGIN + V(-82, height, z), ORIGIN + V(80, height - 4, z + 12), 33, 2.5, C(188, 134, 83), 27, 6, "meteor")
            if shot then
                shot.part.Shape = Enum.PartType.Block; shot.part.Size = V(1.5, 1.5, 9)
                shot.part.Material = Enum.Material.WoodPlanks; shot.spin = V(0.3, 1.2, 0.7); shot.hitRadius = 3.5; shot.firebrand = true
            end
        end)
    end,
}
handlers.steamcurtain = {
    start = function(ctx)
        weather(C(188, 195, 183), 180, 1.2); ctx.data.curtains = {}
        for i = 1, 3 do
            local p = effect("SteamCurtain", V(10, 23, 142), ORIGIN + V((i - 2) * 38, 11, 0), C(208, 216, 199), Enum.Material.SmoothPlastic)
            table.insert(ctx.data.curtains, p)
        end
    end,
    update = function(ctx, dt)
        for i, p in ipairs(ctx.data.curtains) do
            local phaseTime = (ctx.time + i * 2.7) % 10
            local active = phaseTime >= 3 and phaseTime < 7
            p.Transparency = active and 0.58 or (phaseTime < 3 and 0.86 or 0.97)
            p.Color = active and C(220, 204, 171) or C(186, 211, 213)
            if active then eachAlive(function(player, humanoid, root)
                if Threat.inside(root, p) then hurt(humanoid, 12 * dt); Threat.slow(player, 0.8, 0.4) end
            end) end
        end
    end,
}
handlers.firestormcells = {
    start = function(ctx)
        weather(C(177, 133, 105), 270, 1.1); ctx.data.cells = {}
        for i = 1, 3 do
            local pieces = {}
            for j = 1, 8 do
                local p = effect("FireRingSegment", V(7.5, 1, 2.3), ORIGIN, C(241, 145, 67))
                local fire = Instance.new("Fire"); fire.Size = 11; fire.Heat = 7; fire.Parent = p
                pieces[j] = {part = p, fire = fire}
            end
            ctx.data.cells[i] = pieces
        end
    end,
    update = function(ctx, dt)
        local step = math.pi / 4
        for i, pieces in ipairs(ctx.data.cells) do
            local center = ORIGIN + V(math.sin(ctx.time * 0.12 + i * 2) * 35, 0, math.cos(ctx.time * 0.14 + i) * 33)
            local rotation = ctx.time * 0.12
            local gap = (math.floor(ctx.time / 9) + i * 2) % 8 + 1
            for j, piece in ipairs(pieces) do
                local angle = (j - 0.5) * step + rotation
                local enabled = j ~= gap and j ~= gap % 8 + 1
                piece.part.CFrame = CFrame.new(center + V(math.cos(angle) * 11, 0.6, math.sin(angle) * 11)) * CFrame.Angles(0, -angle - math.pi / 2, 0)
                piece.part.Transparency, piece.fire.Enabled = enabled and 0.3 or 1, enabled
            end
            eachAlive(function(_, humanoid, root)
                local d = root.Position - center
                local radius = horizontal(root.Position, center)
                local sector = math.floor(((math.atan2(d.Z, d.X) - rotation) % (math.pi * 2)) / step) + 1
                if radius > 8.5 and radius < 13.5 and root.Position.Y < ORIGIN.Y + 10 and sector ~= gap and sector ~= gap % 8 + 1 then hurt(humanoid, 17 * dt) end
            end)
        end
    end,
}
handlers.cindercones = {
    start = function(ctx) weather(C(163, 128, 106), 260, 1.2); ctx.data.count = 0 end,
    update = function(ctx, dt)
        every(ctx, "cinderCone", 7, dt, function()
            if ctx.data.count >= 5 then return end
            ctx.data.count = ctx.data.count + 1
            local p = Threat.groundPoint()
            warning(ctx, p, 11, C(234, 169, 99), 2, function()
                local top = 0
                for i, height in ipairs({4, 3, 2}) do
                    local stone = Threat.column("CinderCone", p + V(0, top, 0), height, 17 - i * 4, C(106, 95, 83), 0)
                    stone.Material = Enum.Material.Basalt; stone.Parent = Threat.solids; stone.CanCollide = true; stone.CanQuery = true; stone.CastShadow = true
                    Debris:AddItem(stone, 15); top = top + height
                end
                local crater = Threat.disc("CinderCrater", p + V(0, top + 0.1, 0), 2.5, C(245, 146, 57), 0.1); Debris:AddItem(crater, 15)
                Threat.delay(ctx, 2, function()
                    for j = 1, 3 do
                        local a = j * math.pi * 2 / 3
                        local target = surfaceAt(math.clamp(p.X - ORIGIN.X + math.cos(a) * 16, -63, 63), math.clamp(p.Z - ORIGIN.Z + math.sin(a) * 16, -63, 63))
                        warning(ctx, target, 5.5, C(245, 166, 79), 0.9, function() projectile(ctx, p + V(0, 12, 0), target, 27, 2.4, C(245, 137, 56), 24, 5.5, "lava") end)
                    end
                end)
            end)
        end)
    end,
}
handlers.groundarcs = {
    start = function() weather(C(129, 159, 184), 280, 1.1) end,
    update = function(ctx, dt)
        every(ctx, "groundArc", 6, dt, function()
            local points = {}
            local shift = rng:NextNumber(-2, 2)
            for i = 1, 5 do points[i] = ORIGIN + V(-64 + (i - 1) * 32, 0.4, math.sin(i * 0.9 + shift) * 43) end
            for i = 1, 4 do
                local line = Threat.line(points[i], points[i + 1], C(122, 198, 238), 0.18, 1.9)
                if line then line.Transparency = 0.35 end
            end
            Threat.delay(ctx, 1.8, function()
                for i = 1, 4 do Threat.line(points[i], points[i + 1], C(191, 229, 250), 0.7, 0.55) end
                eachAlive(function(_, humanoid, root)
                    if root.Position.Y > ORIGIN.Y + 7 or humanoid.FloorMaterial == Enum.Material.Air then return end
                    for i = 1, 4 do if Threat.segmentDistance(root.Position, points[i], points[i + 1], true) < 3.2 then hurt(humanoid, 27); break end end
                end)
            end)
        end)
    end,
}
handlers.rooftopcharge = {
    start = function(ctx) weather(C(111, 145, 181), 280, 1); ctx.data.roofs = {} end,
    update = function(ctx, dt)
        every(ctx, "chargedRoof", 5.5, dt, function()
            local options = {}
            for _, p in ipairs(Threat.cache.roofs) do if p.Parent and p.Anchored and not p:GetAttribute("StormCharged") then table.insert(options, p) end end
            if #options == 0 then return end
            local p = options[rng:NextInteger(1, #options)]
            p:SetAttribute("StormCharged", true)
            Threat.markPart(p, C(110, 189, 244), 8.5)
            table.insert(ctx.data.roofs, {part = p, color = p.Color, start = ctx.time + 2.8, finish = ctx.time + 8.5})
        end)
        for i = #ctx.data.roofs, 1, -1 do
            local entry = ctx.data.roofs[i]
            if not entry.part.Parent or not entry.part.Anchored or ctx.time >= entry.finish then
                if entry.part.Parent then entry.part.Color = entry.color; entry.part:SetAttribute("StormCharged", nil) end
                table.remove(ctx.data.roofs, i)
            else
                local active = ctx.time >= entry.start
                entry.part.Color = active and C(98, 163, 211) or entry.color:Lerp(C(150, 210, 243), 0.25)
                if active then eachAlive(function(player, humanoid, root)
                    local hit = workspace:Raycast(root.Position, V(0, -6, 0), queryParams())
                    if hit and hit.Instance == entry.part and humanoid.FloorMaterial ~= Enum.Material.Air then hurt(humanoid, 14 * dt); Threat.slow(player, 0.8, 0.4) end
                end) end
            end
        end
    end,
}
handlers.ionrain = {
    start = function(ctx) weather(C(129, 162, 190), 250, 1); ctx.data.still = {} end,
    update = function(ctx, dt)
        precipitation(ctx, C(158, 210, 240), false, dt)
        eachAlive(function(player, humanoid, root)
            local velocity = root.AssemblyLinearVelocity
            local still = V(velocity.X, 0, velocity.Z).Magnitude < 2.8 and not sheltered(root)
            local charge = math.clamp((ctx.data.still[player] or 0) + (still and 26 or -45) * dt, 0, 100)
            if charge >= 90 then
                charge = 0
                local point = root.Position - V(0, 2.5, 0)
                warning(ctx, point, 5.5, C(132, 201, 246), 1.3, function()
                    Threat.line(point + V(4, 55, 0), point, C(195, 230, 251), 0.32, 0.4)
                    blast(point, 7, 29, C(144, 205, 247))
                end)
            end
            ctx.data.still[player] = charge; player:SetAttribute("BlueCharge", charge)
        end)
    end,
}
handlers.forkedbolts = {
    start = function() weather(C(112, 142, 179), 270, 0.9) end,
    update = function(ctx, dt)
        every(ctx, "forkedBolts", 5, dt, function()
            local center = targetPoint()
            local points = {}
            for i = 1, 3 do
                local angle = i * math.pi * 2 / 3
                local p = surfaceAt(math.clamp(center.X - ORIGIN.X + math.cos(angle) * 15, -62, 62), math.clamp(center.Z - ORIGIN.Z + math.sin(angle) * 15, -62, 62))
                points[i] = p
                warning(ctx, p, 6, C(145, 202, 247), 2, function()
                    Threat.line(p + V(0, 62, 0), p, C(194, 229, 251), 0.4, 0.45)
                    blast(p, 7, 26, C(146, 201, 247), 1)
                end)
            end
            Threat.delay(ctx, 2, function()
                for i = 1, 3 do Threat.line(points[i] + V(0, 1, 0), points[i % 3 + 1] + V(0, 1, 0), C(166, 216, 249), 0.3, 0.6) end
                eachAlive(function(_, humanoid, root)
                    for i = 1, 3 do if Threat.segmentDistance(root.Position, points[i] + V(0, 1, 0), points[i % 3 + 1] + V(0, 1, 0)) < 3.5 then hurt(humanoid, 22); break end end
                end)
            end)
        end)
    end,
}
handlers.stormdome = {
    start = function(ctx)
        weather(C(108, 143, 177), 250, 0.9)
        ctx.data.dome = effect("StormDome", V(96, 70, 96), ORIGIN, C(111, 181, 219), Enum.Material.Glass)
        ctx.data.dome.Shape = Enum.PartType.Ball; ctx.data.dome.Transparency = 0.92
        ctx.data.circle = Threat.disc("DomeBoundary", ORIGIN, 48, C(139, 208, 239), 0.9)
        Threat.markPart(ctx.data.circle, C(163, 220, 248), ctx.duration + 1)
    end,
    update = function(ctx, dt)
        local radius = math.max(13, 48 - ctx.time * 0.8)
        local center = ORIGIN + V(math.sin(ctx.time * 0.12) * 10, 0.3, math.cos(ctx.time * 0.1) * 10)
        ctx.data.dome.Position = center
        ctx.data.dome.Size = V(radius * 2, radius * 1.4, radius * 2)
        ctx.data.circle.CFrame = CFrame.new(center) * CFrame.Angles(0, 0, math.pi / 2)
        ctx.data.circle.Size = V(0.16, radius * 2, radius * 2)
        if ctx.time > 5 then eachAlive(function(player, humanoid, root)
            if horizontal(root.Position, center) > radius then hurt(humanoid, 6.5 * dt); Threat.slow(player, 0.85, 0.4) end
        end) end
    end,
}

handlers.icefissures = {
    start = function(ctx)
        weather(C(156, 195, 214), 270, 1.2); ctx.data.tiles = {}
        for _, p in ipairs(Threat.cache.grounds) do
            p.Material = Enum.Material.Ice; p.Color = C(167, 207, 221)
            ctx.data.tiles[p] = {frame = p.CFrame, time = 0, marked = false, broken = false}
        end
    end,
    update = function(ctx, dt)
        local occupied = {}
        eachAlive(function(_, humanoid, root)
            if humanoid.FloorMaterial ~= Enum.Material.Air then
                local hit = workspace:Raycast(root.Position, V(0, -7, 0), queryParams())
                if hit and ctx.data.tiles[hit.Instance] then occupied[hit.Instance] = true end
            end
        end)
        for p, tile in pairs(ctx.data.tiles) do
            if p.Parent then
                if tile.broken and ctx.time >= tile.restore then
                    p.CFrame = tile.frame; p.CanCollide, p.CanQuery = true, true; p.Color = C(167, 207, 221)
                    tile.time, tile.marked, tile.broken = 0, false, false
                elseif not tile.marked then
                    tile.time = math.max(0, tile.time + (occupied[p] and dt or -dt * 2))
                    if tile.time >= 2.5 then
                        tile.marked = true; p.Color = C(110, 185, 230)
                        local accepted = warning(ctx, p.Position + V(0, 1.6, 0), 13, C(149, 218, 247), 1.6, function()
                            if not p.Parent then return end
                            p.CanCollide, p.CanQuery = false, false; p.CFrame = tile.frame * CFrame.new(0, -20, 0)
                            tile.broken, tile.restore = true, ctx.time + 5
                        end)
                        if not accepted then tile.marked = false; tile.time = 2; p.Color = C(167, 207, 221) end
                    end
                end
            end
        end
    end,
}
handlers.frostflowers = {
    start = function() weather(C(169, 200, 221), 240, 1.25) end,
    update = function(ctx, dt)
        every(ctx, "frostGrowth", 4, dt, function()
            local p = Threat.groundPoint()
            warning(ctx, p, 10, C(145, 211, 242), 1.7, function()
                Threat.field(ctx, p, 2, C(156, 213, 235), 18, {grow = 8, damage = 8, slow = 0.55, height = 7, transparency = 0.5})
                for j = 1, 6 do
                    local angle = j * math.pi / 3
                    local point = p + V(math.cos(angle) * 4, 0.5, math.sin(angle) * 4)
                    local crystal = effect("FrostCrystal", V(0.5, 1, 0.5), point, C(176, 225, 246), Enum.Material.Ice)
                    crystal.CFrame = crystal.CFrame * CFrame.Angles(math.sin(angle) * 0.35, angle, math.cos(angle) * 0.35)
                    crystal.Transparency = 0.17
                    TweenService:Create(crystal, TweenInfo.new(4), {Size = V(0.8, 6.5, 0.8), Position = point + V(0, 2.7, 0)}):Play()
                    Debris:AddItem(crystal, 18)
                end
            end)
        end)
    end,
}
handlers.hailrings = {
    start = function() weather(C(151, 185, 210), 270, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "hailRing", 4.5, dt, function()
            local center = targetPoint()
            for j = 1, 8 do
                local angle = j * math.pi / 4
                local point = surfaceAt(math.clamp(center.X - ORIGIN.X + math.cos(angle) * 18, -64, 64), math.clamp(center.Z - ORIGIN.Z + math.sin(angle) * 18, -64, 64))
                warning(ctx, point, 3.8, C(158, 214, 246), 1.6, function() projectile(ctx, point + V(0, 62, 0), point, 57, 2.2, C(181, 226, 246), 23, 3.8, "ice") end)
            end
        end)
    end,
}
handlers.coldpockets = {
    start = function() weather(C(175, 202, 222), 230, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "coldSnap", 3, dt, function()
            local point = targetPoint()
            warning(ctx, point, 10, C(176, 225, 249), 1.8, function()
                local cloud = effect("FreezingBurst", V(1, 1, 1), point + V(0, 3, 0), C(208, 239, 250), Enum.Material.SmoothPlastic)
                cloud.Shape = Enum.PartType.Ball; cloud.Transparency = 0.6
                TweenService:Create(cloud, TweenInfo.new(1.4), {Size = V(23, 14, 23), Transparency = 1}):Play(); Debris:AddItem(cloud, 1.5)
                eachAlive(function(player, humanoid, root)
                    if horizontal(root.Position, point) < 10 and math.abs(root.Position.Y - point.Y) < 12 then
                        local warm = (player:GetAttribute("BlueWarmUntil") or 0) > os.clock()
                        hurt(humanoid, warm and 12 or 25)
                        if not warm then Threat.slow(player, 0.45, 3.5) end
                    end
                end)
            end)
        end)
    end,
}
handlers.snowrollers = {
    start = function(ctx) weather(C(190, 213, 226), 240, 1.3); ctx.data.balls = {} end,
    update = function(ctx, dt)
        every(ctx, "snowroller", 2.7, dt, function()
            local p = effect("GrowingSnowball", V(3, 3, 3), ORIGIN + V(-81, 1.5, rng:NextNumber(-52, 52)), C(224, 237, 239), Enum.Material.Snow)
            p.Shape = Enum.PartType.Ball; p.CastShadow = true
            table.insert(ctx.data.balls, {part = p, age = 0, hits = {}})
        end)
        for i = #ctx.data.balls, 1, -1 do
            local ball = ctx.data.balls[i]
            ball.age = ball.age + dt
            local radius = math.min(6.6, 1.5 + ball.age * 0.55)
            ball.part.Size = V(radius * 2, radius * 2, radius * 2)
            ball.part.Position = V(ball.part.Position.X, ORIGIN.Y + radius, ball.part.Position.Z)
            local moving = Threat.moveObject(ball.part, V(22, 0, math.sin(ball.age * 0.7) * 4), dt)
            if not moving or ball.part.Position.X > ORIGIN.X + 90 then ball.part:Destroy(); table.remove(ctx.data.balls, i)
            else
                eachAlive(function(player, humanoid, root)
                    if Threat.inside(root, ball.part, 0.8) and ctx.time - (ball.hits[player] or -10) > 1.4 then
                        ball.hits[player] = ctx.time; hurt(humanoid, 16 + radius * 2)
                        root:ApplyImpulse(V(27, 11, 0) * root.AssemblyMass)
                    end
                end)
            end
        end
    end,
}
handlers.windborneglass = {
    start = function() weather(C(127, 159, 176), 280, 1.1); workspace.GlobalWind = V(65, 0, 12) end,
    update = function(ctx, dt)
        every(ctx, "glassBurst", 2.8, dt, function()
            local windows = {}
            for _, p in ipairs(Threat.cache.windows) do if p.Parent and p.Anchored and not p:GetAttribute("GlassMarked") then table.insert(windows, p) end end
            if #windows == 0 then return end
            local pane = windows[rng:NextInteger(1, #windows)]
            pane:SetAttribute("GlassMarked", true)
            Threat.markPart(pane, C(166, 224, 240), 1.6)
            Threat.delay(ctx, 1.4, function()
                if not pane.Parent or not pane.Anchored then return end
                local point = pane.Position
                local axis = pane.Size.X < pane.Size.Z and pane.CFrame.RightVector or pane.CFrame.LookVector
                loosen(pane, axis * 14 + V(0, 4, 0))
                for j = 1, 4 do
                    local direction = axis * (j % 2 == 0 and 1 or -1) + V(rng:NextNumber(-0.3, 0.3), -0.15, rng:NextNumber(-0.3, 0.3))
                    local shot = projectile(ctx, point + direction * 1.5, point + direction * 60, 31, 1.4, C(166, 217, 226), 13, 2.5, "glass")
                    if shot then shot.part.Size = V(1.4, 0.16, 2.3); shot.spin = V(1.6, 2.4, 0.8); shot.gravity = V(0, -9, 0) end
                end
            end)
        end)
    end,
}
handlers.roofcollapse = {
    start = function() weather(C(147, 149, 140), 300, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "roofCollapse", 7, dt, function()
            local options = {}
            for _, p in ipairs(Threat.cache.roofs) do if p.Parent and p.Anchored and not p:GetAttribute("CollapseMarked") then table.insert(options, p) end end
            if #options == 0 then return end
            local roof = options[rng:NextInteger(1, #options)]
            roof:SetAttribute("CollapseMarked", true)
            Threat.markPart(roof, C(242, 184, 104), 4)
            local radius = math.sqrt(roof.Size.X * roof.Size.X + roof.Size.Z * roof.Size.Z) / 2 + 1
            warning(ctx, roof.Position + V(0, roof.Size.Y / 2 + 0.1, 0), radius, C(239, 178, 101), 3.2, function()
                if roof.Parent and roof.Anchored then roof:SetAttribute("DebrisDamage", 35); loosen(roof, V(0, -8, 0)) end
            end)
        end)
    end,
}
handlers.gridfailure = {
    start = function(ctx)
        weather(C(104, 130, 163), 240, 0.55); Lighting.ClockTime = 21; tint.Brightness = -0.025
        ctx.data.restored = false
        for _, entry in ipairs(Threat.cache.lights) do if entry.light.Parent and entry.light.Parent.Name ~= "BeaconLamp" then entry.light.Enabled = false end end
    end,
    update = function(ctx, dt)
        local generator = Lobby.generator
        if generator and generator.active and not ctx.data.restored then
            ctx.data.restored = true; Lighting.Brightness = 1.45; tint.Brightness = 0
            for _, entry in ipairs(Threat.cache.lights) do if entry.light.Parent then entry.light.Enabled = entry.enabled end end
        end
        ctx.data.liveHint = ctx.data.restored and "Энергосеть восстановлена. Новые разряды остановлены. Хорошая работа!" or ("Свет отключён. Зарядите маяк: " .. (generator and generator.charge or 0) .. "/3.")
        if ctx.data.restored then return end
        every(ctx, "powerSurge", 4.5, dt, function()
            local point = targetPoint()
            warning(ctx, point, 9, C(148, 200, 243), 1.8, function()
                if ctx.data.restored then return end
                Threat.line(point + V(12, 40, 0), point, C(184, 224, 249), 0.35, 0.5)
                blast(point, 10, 35, C(141, 196, 238), 1)
            end)
        end)
    end,
}
handlers.debrisorbit = {
    start = function(ctx)
        weather(C(138, 156, 165), 280, 1.1); ctx.data.pieces = {}
        for i = 1, 8 do
            local p = effect("OrbitingPlank", V(11, 0.8, 2.4), ORIGIN, i % 2 == 0 and C(159, 139, 107) or C(115, 145, 155), Enum.Material.WoodPlanks)
            p.CastShadow = true; table.insert(ctx.data.pieces, {part = p, hits = {}})
        end
    end,
    update = function(ctx, dt)
        for i, piece in ipairs(ctx.data.pieces) do
            local angle = ctx.time * 0.65 + i * math.pi / 4
            local radius = 18 + i % 3 * 8
            piece.part.CFrame = CFrame.new(ORIGIN + V(math.cos(angle) * radius, 5 + i % 3 * 7 + math.sin(ctx.time + i) * 2, math.sin(angle) * radius)) * CFrame.Angles(math.sin(angle) * 0.25, -angle, 0.2)
            eachAlive(function(player, humanoid, root)
                if Threat.inside(root, piece.part) and ctx.time - (piece.hits[player] or -10) > 2 then
                    piece.hits[player] = ctx.time; hurt(humanoid, 24)
                    root:ApplyImpulse(V(-math.sin(angle) * 18, 7, math.cos(angle) * 18) * root.AssemblyMass)
                end
            end)
        end
    end,
}
handlers.supercell = {
    start = function(ctx)
        weather(C(112, 140, 173), 240, 0.9); ctx.data.sectors = {}
        for i, point in ipairs({V(-35, 0.16, -35), V(35, 0.16, -35), V(-35, 0.16, 35), V(35, 0.16, 35)}) do
            local plane = effect("StormSector", V(69, 0.15, 69), ORIGIN + point, C(95, 159, 204)); plane.Transparency = 0.86
            local beacon = Threat.column("SectorBeacon", ORIGIN + point, 60, 0.8, C(131, 213, 245), 0.25)
            ctx.data.sectors[i] = {part = plane, beacon = beacon}
        end
    end,
    update = function(ctx, dt)
        local safe, grace = math.floor(ctx.time / 9) % 4 + 1, ctx.time % 9 < 2.5
        local names = {"СЕВЕРО-ЗАПАД", "СЕВЕРО-ВОСТОК", "ЮГО-ЗАПАД", "ЮГО-ВОСТОК"}
        ctx.data.liveHint = "Синий сектор: " .. names[safe] .. (grace and ". Переходи сейчас: идёт предупреждение." or ". Вне сектора бушует шторм.")
        for i, entry in ipairs(ctx.data.sectors) do
            entry.part.Color = i == safe and C(89, 178, 216) or C(193, 143, 102)
            entry.part.Transparency = i == safe and 0.76 or (grace and 0.91 or 0.87)
            entry.beacon.Transparency = i == safe and 0.3 or 1
        end
        if not grace then eachAlive(function(_, humanoid, root)
            local p = root.Position - ORIGIN
            local sector = (p.X >= 0 and 1 or 0) + (p.Z >= 0 and 2 or 0) + 1
            if sector ~= safe then hurt(humanoid, 8 * dt); root:ApplyImpulse(V(-p.X, 2, -p.Z) * root.AssemblyMass * dt * 0.4) end
        end) end
    end,
}

handlers.rainspiral = {
    start = function() weather(C(109, 160, 187), 270, 1.1) end,
    update = function(ctx, dt)
        every(ctx, "rainSpiral", 1.2, dt, function()
            local radius = 10 + (ctx.time * 1.15) % 38
            for arm = 0, 1 do
                local angle = ctx.time * 0.7 + arm * math.pi
                local point = surfaceAt(math.cos(angle) * radius, math.sin(angle) * radius)
                warning(ctx, point, 5.5, C(132, 208, 237), 1.4, function()
                    local shot = projectile(ctx, point + V(0, 60, 0), point, 51, 3, C(113, 191, 222), 21, 5.5, "water")
                    if shot then shot.splash = true end
                end)
            end
        end)
    end,
}
handlers.countertides = {
    start = function(ctx)
        weather(C(103, 156, 186), 270, 1.1)
        ctx.data.waves = {effect("CounterTide", V(16, 8, 25), ORIGIN, C(75, 164, 205), Enum.Material.SmoothPlastic), effect("CounterTide", V(16, 8, 25), ORIGIN, C(75, 164, 205), Enum.Material.SmoothPlastic)}
        ctx.data.warned = -1
    end,
    update = function(ctx, dt)
        local cycle, stage = math.floor(ctx.time / 12), ctx.time % 12
        for i, p in ipairs(ctx.data.waves) do
            local sign = i == 1 and -1 or 1
            p.Position = ORIGIN + V(sign * math.max(0, 82 * (1 - stage / 4)), 3.5, 0)
            p.Transparency = stage < 4 and 0.42 or 1
            if stage < 4 then eachAlive(function(_, humanoid, root)
                if Threat.inside(root, p) then hurt(humanoid, 9 * dt); root:ApplyImpulse(V(-sign * 32 * dt, 0, 0) * root.AssemblyMass) end
            end) end
        end
        if stage >= 2 and stage < 4 and ctx.data.warned ~= cycle then
            ctx.data.warned = cycle
            warning(ctx, ORIGIN, 14, C(143, 213, 241), 1.8, function()
                blast(ORIGIN + V(0, 2, 0), 15, 29, C(161, 221, 239))
                eachAlive(function(_, _, root) if horizontal(root.Position, ORIGIN) < 14 and root.Position.Y < ORIGIN.Y + 15 then root:ApplyImpulse(V(0, 34, 0) * root.AssemblyMass) end end)
            end)
        end
    end,
}
handlers.floodislands = {
    start = function()
        weather(C(107, 161, 191), 270, 1.1)
        for i = 1, 4 do
            local p = Threat.groundPoint()
            local platform = effect("RescuePlatform", V(14, 0.8, 14), p + V(0, 15, 0), C(109, 157, 172), Enum.Material.Metal)
            platform.Parent = Threat.solids; platform.CanCollide, platform.CanQuery, platform.CastShadow = true, true, true
            for _, side in ipairs({-1, 1}) do
                local support = effect("RescueSupport", V(1.2, 15, 1.2), p + V(side * 5.5, 7.5, -5), C(91, 119, 134), Enum.Material.Metal)
                support.Parent = Threat.solids; support.CanCollide, support.CanQuery = true, true
            end
            local ladder = Instance.new("TrussPart")
            ladder.Name = "RescueLadder"; ladder.Size = V(2, 18, 2); ladder.Position = p + V(6.4, 9, 4)
            ladder.Anchored = true; ladder.Color = C(130, 203, 227); ladder:SetAttribute("ClimbRoute", true); ladder.Parent = Threat.solids
        end
    end,
    update = function(ctx, dt)
        local height = -3 + ctx.time / ctx.duration * 17
        risingLayer(ctx, "IslandFlood", height, C(61, 145, 191), 0.5)
        eachAlive(function(_, humanoid, root) if root.Position.Y < ORIGIN.Y + height + 0.5 then hurt(humanoid, 8 * dt) end end)
    end,
}
handlers.stormdrains = {
    start = function(ctx)
        weather(C(113, 158, 180), 280, 1.1); ctx.data.drains = {}
        for i = 1, 4 do
            local point = Threat.groundPoint()
            local part = Threat.disc("StormDrain", point + V(0, 0.15, 0), 10, C(84, 161, 191), 0.7)
            ctx.data.drains[i] = {point = point, part = part}
        end
    end,
    update = function(ctx, dt)
        for i, drain in ipairs(ctx.data.drains) do
            local active = (ctx.time + i * 1.7) % 8 > 2 and (ctx.time + i * 1.7) % 8 < 6
            drain.part.Transparency = active and 0.35 or 0.82
            if active then eachAlive(function(player, humanoid, root)
                local delta = V(drain.point.X - root.Position.X, 0, drain.point.Z - root.Position.Z)
                if delta.Magnitude < 11 and math.abs(root.Position.Y - drain.point.Y) < 7 and humanoid.FloorMaterial ~= Enum.Material.Air then
                    hurt(humanoid, (delta.Magnitude < 3 and 12 or 3) * dt); Threat.slow(player, 0.65, 0.4)
                    if delta.Magnitude > 0.1 then root:ApplyImpulse(delta.Unit * 45 * dt * root.AssemblyMass) end
                end
            end) end
        end
    end,
}
handlers.floodgates = {
    start = function(ctx)
        weather(C(113, 164, 187), 290, 1.2); ctx.data.gates = {}
        for i = 1, 3 do
            local x = (i - 2) * 41
            local gate = effect("FloodGate", V(23, 14, 1), ORIGIN + V(x, 7, -72), C(97, 133, 151), Enum.Material.Metal)
            local wave = effect("GateWave", V(20, 12, 8), ORIGIN, C(78, 166, 202), Enum.Material.SmoothPlastic)
            ctx.data.gates[i] = {x = x, gate = gate, wave = wave, index = -1, hits = {}}
        end
    end,
    update = function(ctx, dt)
        for i, gate in ipairs(ctx.data.gates) do
            local clock = ctx.time + (i - 1) * 4
            local index, stage = math.floor(clock / 14), clock % 14
            if index ~= gate.index then gate.index, gate.hits = index, {} end
            local active = stage >= 2 and stage < 11
            gate.gate.Color = stage < 2 and C(215, 173, 105) or C(97, 133, 151)
            gate.wave.Position = ORIGIN + V(gate.x, 5.5, -88 + math.max(0, stage - 2) * 19)
            gate.wave.Transparency = active and 0.45 or 1
            if active then eachAlive(function(player, humanoid, root)
                if not gate.hits[player] and Threat.inside(root, gate.wave) then gate.hits[player] = true; hurt(humanoid, 27); root:ApplyImpulse(V(0, 8, 28) * root.AssemblyMass) end
            end) end
        end
    end,
}
handlers.seismicchecker = {
    start = function(ctx)
        weather(C(159, 150, 128), 310, 1.2); ctx.data.tiles = {}; ctx.data.pulsed = -1; ctx.data.stage = ""
        for i, p in ipairs(Threat.cache.grounds) do ctx.data.tiles[p] = {color = p.Color, index = i} end
    end,
    update = function(ctx, dt)
        local cycle, stage = math.floor(ctx.time / 6), ctx.time % 6
        local key = cycle .. ":" .. (stage < 2.5 and "warning" or "calm")
        if key ~= ctx.data.stage then
            ctx.data.stage = key
            for p, entry in pairs(ctx.data.tiles) do if p.Parent then p.Color = stage < 2.5 and entry.index % 3 == cycle % 3 and C(215, 166, 91) or entry.color end end
        end
        if stage >= 2 and stage < 2.8 and cycle ~= ctx.data.pulsed then
            ctx.data.pulsed = cycle
            eachAlive(function(_, humanoid, root)
                local hit = workspace:Raycast(root.Position, V(0, -7, 0), queryParams())
                local entry = hit and ctx.data.tiles[hit.Instance]
                if entry and entry.index % 3 == cycle % 3 and humanoid.FloorMaterial ~= Enum.Material.Air then hurt(humanoid, 23); root:ApplyImpulse(V(0, 12, 0) * root.AssemblyMass) end
            end)
        end
    end,
}
handlers.stonehail = {
    start = function() weather(C(146, 149, 142), 270, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "stoneHail", 0.75, dt, function()
            for i = 1, 2 do
                local p = targetPoint()
                local shot = projectile(ctx, p + V(-8, 55, 0), p, 58, 1.7, C(142, 146, 135), 12, 2.7, "rock")
                if shot then shot.breakCount = 0 end
            end
        end)
    end,
}
handlers.faultpockets = {
    start = function() weather(C(157, 145, 124), 300, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "faultPocket", 3.6, dt, function()
            local point = Threat.groundPoint()
            warning(ctx, point, 9, C(232, 180, 103), 1.5, function()
                blast(point, 10, 0, C(228, 181, 113))
                eachAlive(function(_, humanoid, root)
                    if horizontal(root.Position, point) < 9 and math.abs(root.Position.Y - point.Y) < 7 and humanoid.FloorMaterial ~= Enum.Material.Air then
                        hurt(humanoid, 25); root:ApplyImpulse(V(rng:NextNumber(-6, 6), 18, rng:NextNumber(-6, 6)) * root.AssemblyMass)
                    end
                end)
            end)
        end)
    end,
}
handlers.cragfall = {
    start = function(ctx) weather(C(145, 143, 133), 300, 1.2); ctx.data.arches = 0 end,
    update = function(ctx, dt)
        every(ctx, "cragArch", 8, dt, function()
            if ctx.data.arches >= 4 then return end
            ctx.data.arches = ctx.data.arches + 1
            local point = Threat.groundPoint()
            warning(ctx, point, 13, C(218, 184, 128), 2.5, function()
                for _, spec in ipairs({{size = V(3, 16, 3), offset = V(-8, 30, 0)}, {size = V(3, 16, 3), offset = V(8, 30, 0)}, {size = V(19, 3, 4), offset = V(0, 38, 0)}}) do
                    local p = effect("FallingStoneArch", spec.size, point + spec.offset, C(127, 135, 126), Enum.Material.Rock)
                    p.Anchored = false; p.CanCollide = true; p.CastShadow = true
                    pcall(function() p:SetNetworkOwner(nil) end)
                    p.AssemblyAngularVelocity = V(0.1, 0.1, rng:NextNumber(-0.2, 0.2))
                    contactDamage(p, 27); Debris:AddItem(p, 7)
                end
            end)
        end)
    end,
}
handlers.ridgeweave = {
    start = function(ctx)
        weather(C(160, 150, 126), 310, 1.2); ctx.data.ridges = {}
        for i = 1, 2 do
            local p = effect("CrossFaultRidge", i == 1 and V(3.5, 4, 140) or V(140, 4, 3.5), ORIGIN, C(187, 154, 109), Enum.Material.Rock)
            ctx.data.ridges[i] = {part = p, index = -1, hits = {}}
        end
    end,
    update = function(ctx, dt)
        for i, ridge in ipairs(ctx.data.ridges) do
            local clock = ctx.time + (i - 1) * 4
            local index = math.floor(clock / 12)
            if index ~= ridge.index then ridge.index, ridge.hits = index, {} end
            local offset = -90 + clock % 12 * 15
            ridge.part.Position = ORIGIN + (i == 1 and V(offset, 2, 0) or V(0, 2, offset))
            eachAlive(function(player, humanoid, root)
                if not ridge.hits[player] and Threat.inside(root, ridge.part) and humanoid.FloorMaterial ~= Enum.Material.Air then
                    ridge.hits[player] = true; hurt(humanoid, 22); root:ApplyImpulse(V(0, 13, 0) * root.AssemblyMass)
                end
            end)
        end
    end,
}

handlers.ashcolumns = {
    start = function(ctx)
        weather(C(148, 137, 122), 220, 1.1); ctx.data.columns, ctx.data.exposure = {}, {}
        for i = 1, 4 do
            local point = Threat.groundPoint()
            local p = Threat.column("AshColumn", point, 24, 14, C(157, 145, 125), 0.65)
            ctx.data.columns[i] = {part = p, point = point}
        end
    end,
    update = function(ctx, dt)
        for i, column in ipairs(ctx.data.columns) do column.part.Position = column.point + V(math.sin(ctx.time * 0.2 + i) * 5, 12, math.cos(ctx.time * 0.17 + i) * 5) end
        eachAlive(function(player, humanoid, root)
            local inside = false
            for _, column in ipairs(ctx.data.columns) do if Threat.inside(root, column.part) then inside = true; break end end
            local exposure = math.clamp((ctx.data.exposure[player] or 0) + (inside and not sheltered(root) and 18 or -28) * dt, 0, 100)
            ctx.data.exposure[player] = exposure; player:SetAttribute("BlueAir", exposure)
            if exposure > 60 then hurt(humanoid, 8 * dt); Threat.slow(player, 0.75, 0.4) end
        end)
    end,
}
handlers.ignitiongrid = {
    start = function(ctx)
        weather(C(182, 139, 104), 270, 1.2); ctx.data.cells = {}
        for x = 0, 3 do for z = 0, 3 do
            local p = effect("IgnitionCell", V(31, 0.2, 31), ORIGIN + V(-54 + x * 36, 0.16, -54 + z * 36), C(231, 149, 68))
            table.insert(ctx.data.cells, {part = p, index = x + z * 2})
        end end
    end,
    update = function(ctx, dt)
        local cycle, stage = math.floor(ctx.time / 8), ctx.time % 8
        for _, cell in ipairs(ctx.data.cells) do
            local selected = cell.index % 3 == cycle % 3
            local active = selected and stage >= 2.5 and stage < 6
            cell.part.Transparency = active and 0.45 or (selected and stage < 2.5 and 0.84 or 1)
            if active then eachAlive(function(_, humanoid, root)
                local p = root.Position - cell.part.Position
                if math.abs(p.X) < 15.5 and math.abs(p.Z) < 15.5 and p.Y < 7 and p.Y > -2 then hurt(humanoid, 14 * dt) end
            end) end
        end
    end,
}
handlers.lavachannels = {
    start = function(ctx)
        weather(C(177, 127, 93), 270, 1.1)
        for i = 0, 7 do
            local p = ORIGIN + V(math.sin(i * 0.8) * 32, 0.2, -55 + i * 15)
            local field = Threat.field(ctx, p, 4, C(197, 145, 85), ctx.duration, {grow = 4, damage = 0, transparency = 0.65})
            if field then
                Threat.delay(ctx, 3 + i * 0.35, function() if field.part.Parent then field.options.damage = 22; field.part.Color = C(244, 126, 49); field.part.Transparency = 0.25 end end)
            end
        end
    end,
    update = function(ctx, dt)
        every(ctx, "lavaGlow", 3.5, dt, function()
            if #ctx.fields > 0 then
                local field = ctx.fields[rng:NextInteger(1, #ctx.fields)]
                local bubble = effect("SulfurBubble", V(1.2, 1.2, 1.2), field.position + V(0, 0.7, 0), C(249, 180, 88))
                bubble.Shape = Enum.PartType.Ball
                TweenService:Create(bubble, TweenInfo.new(1), {Position = bubble.Position + V(0, 2, 0), Transparency = 1}):Play(); Debris:AddItem(bubble, 1.1)
            end
        end)
    end,
}
handlers.hotshards = {
    start = function() weather(C(178, 133, 101), 290, 1.1) end,
    update = function(ctx, dt)
        every(ctx, "hotShards", 4.5, dt, function()
            local point = Threat.groundPoint()
            warning(ctx, point, 10, C(243, 171, 91), 1.8, function()
                for j = 1, 5 do
                    local angle = j * math.pi * 2 / 5
                    local shot = projectile(ctx, point + V(0, 1.5, 0), point + V(math.cos(angle) * 40, 0, math.sin(angle) * 40), 35, 1.6, C(245, 156, 72), 15, 3.2, "rock")
                    if shot then shot.part.Material = Enum.Material.Neon; shot.velocity = V(math.cos(angle) * 23, 25, math.sin(angle) * 23); shot.gravity = V(0, -22, 0); shot.breakCount = 0 end
                end
            end)
        end)
    end,
}
handlers.heatmirrors = {
    start = function(ctx) weather(C(218, 180, 126), 430, 2.2); ctx.data.surfaces = {}; Lighting.ClockTime = 13 end,
    update = function(ctx, dt)
        every(ctx, "heatedSurface", 5, dt, function()
            local choices = {}
            for _, p in ipairs(Threat.cache.roofs) do if p.Parent and p.Anchored and not p:GetAttribute("HotSurface") then table.insert(choices, p) end end
            if #choices == 0 then return end
            local p = choices[rng:NextInteger(1, #choices)]
            p:SetAttribute("HotSurface", true); Threat.markPart(p, C(245, 173, 92), 9)
            table.insert(ctx.data.surfaces, {part = p, original = p.Color, hotAt = ctx.time + 2, expires = ctx.time + 9})
        end)
        for i = #ctx.data.surfaces, 1, -1 do
            local item = ctx.data.surfaces[i]
            if not item.part.Parent or ctx.time >= item.expires then
                if item.part.Parent then item.part.Color = item.original; item.part:SetAttribute("HotSurface", nil) end
                table.remove(ctx.data.surfaces, i)
            elseif ctx.time >= item.hotAt then
                item.part.Color = item.original:Lerp(C(233, 142, 70), 0.7)
                eachAlive(function(_, humanoid, root)
                    local hit = workspace:Raycast(root.Position, V(0, -6, 0), queryParams())
                    if hit and hit.Instance == item.part and humanoid.FloorMaterial ~= Enum.Material.Air then hurt(humanoid, 12 * dt) end
                end)
            end
        end
    end,
}
handlers.stormbeads = {
    start = function(ctx)
        weather(C(123, 151, 184), 270, 1.1); ctx.data.beads = {}
        for i = 1, 5 do
            local p = effect("StormBead", V(2.8, 2.8, 2.8), ORIGIN, C(157, 210, 247)); p.Shape = Enum.PartType.Ball
            ctx.data.beads[i] = {part = p, hits = {}}
        end
    end,
    update = function(ctx, dt)
        for i, bead in ipairs(ctx.data.beads) do
            bead.part.Position = ORIGIN + V(math.sin(ctx.time * 0.22 + i * 1.7) * 42, 4 + i % 2 * 3, math.cos(ctx.time * 0.28 + i) * 36)
            eachAlive(function(player, humanoid, root)
                if (root.Position - bead.part.Position).Magnitude < 4 and ctx.time - (bead.hits[player] or -10) > 1.8 then bead.hits[player] = ctx.time; hurt(humanoid, 22) end
            end)
        end
    end,
}
handlers.lightningfences = {
    start = function(ctx)
        weather(C(125, 154, 186), 260, 1); ctx.data.fences = {}
        for i = 1, 4 do
            local p = effect("ElectricFence", V(1.1, 5, 127), ORIGIN + V(-45 + (i - 1) * 30, 2.5, 0), C(145, 209, 246))
            ctx.data.fences[i] = {part = p, cycle = -1, hits = {}}
        end
    end,
    update = function(ctx, dt)
        for i, fence in ipairs(ctx.data.fences) do
            local clock = ctx.time + i * 1.6
            local cycle, stage = math.floor(clock / 8), clock % 8
            if cycle ~= fence.cycle then fence.cycle, fence.hits = cycle, {} end
            local active = stage >= 2 and stage < 5.8
            fence.part.Transparency = active and 0.4 or (stage < 2 and 0.86 or 1)
            if active then eachAlive(function(player, humanoid, root)
                if not fence.hits[player] and Threat.inside(root, fence.part, 0.7) then fence.hits[player] = true; hurt(humanoid, 24); Threat.slow(player, 0.7, 1.3) end
            end) end
        end
    end,
}
handlers.chargedrainbands = {
    start = function(ctx)
        weather(C(112, 148, 180), 250, 0.95); ctx.data.bands = {}
        for i = 1, 3 do
            local p = effect("RainBandCloud", V(24, 8, 137), ORIGIN, C(136, 159, 184), Enum.Material.SmoothPlastic)
            p.Shape = Enum.PartType.Ball; p.Transparency = 0.62; ctx.data.bands[i] = p
        end
    end,
    update = function(ctx, dt)
        for i, p in ipairs(ctx.data.bands) do p.Position = ORIGIN + V(math.sin(ctx.time * 0.13 + i * 2) * 48, 43, 0) end
        every(ctx, "bandStrike", 2.8, dt, function()
            local targets = {}
            eachAlive(function(_, _, root)
                if not sheltered(root) then for _, p in ipairs(ctx.data.bands) do if math.abs(root.Position.X - p.Position.X) < 12 then table.insert(targets, root.Position - V(0, 2.5, 0)); break end end end
            end)
            if #targets == 0 then return end
            local point = targets[rng:NextInteger(1, #targets)]
            warning(ctx, point, 5.5, C(149, 210, 245), 1.4, function()
                Threat.line(point + V(2, 48, 0), point, C(193, 232, 250), 0.3, 0.45); blast(point, 7, 31, C(142, 202, 239))
            end)
        end)
    end,
}
handlers.staticbursts = {
    start = function(ctx)
        weather(C(128, 155, 185), 280, 1); ctx.data.nodes = {}; ctx.data.index = 0
        for i = 1, 5 do
            local point = Threat.groundPoint()
            local p = effect("StaticNode", V(2.4, 2.4, 2.4), point + V(0, 1.4, 0), C(126, 188, 231)); p.Shape = Enum.PartType.Ball
            ctx.data.nodes[i] = {part = p, point = point}
        end
    end,
    update = function(ctx, dt)
        every(ctx, "staticNode", 3.2, dt, function()
            ctx.data.index = ctx.data.index % #ctx.data.nodes + 1
            local node = ctx.data.nodes[ctx.data.index]
            local previous = ctx.data.nodes[(ctx.data.index - 2) % #ctx.data.nodes + 1]
            Threat.line(previous.part.Position, node.part.Position, C(127, 195, 239), 0.15, 1.5)
            warning(ctx, node.point, 8, C(146, 210, 244), 1.5, function() blast(node.point + V(0, 1.5, 0), 9, 30, C(169, 220, 247)) end)
        end)
    end,
}
handlers.chargedmist = {
    start = function(ctx)
        weather(C(128, 161, 191), 270, 1)
        ctx.data.mist = effect("ChargedMiddleLayer", V(142, 6, 142), ORIGIN + V(0, 17, 0), C(132, 190, 226), Enum.Material.SmoothPlastic)
        ctx.data.mist.Transparency = 0.78
    end,
    update = function(ctx, dt)
        local height = 17 + math.sin(ctx.time * 0.3) * 4
        ctx.data.mist.Position = ORIGIN + V(0, height, 0)
        eachAlive(function(_, humanoid, root) if math.abs(root.Position.Y - ORIGIN.Y - height) < 4.2 then hurt(humanoid, 8 * dt) end end)
    end,
}

handlers.icecombs = {
    start = function(ctx)
        weather(C(161, 198, 222), 260, 1.2); ctx.data.bars = {}; ctx.data.cycle = -1; ctx.data.hits = {}
        for i = 1, 8 do
            local p = effect("IceComb", V(5, 8, 13), ORIGIN, C(170, 220, 242), Enum.Material.Ice)
            p.Transparency = 0.25; ctx.data.bars[i] = p
        end
    end,
    update = function(ctx, dt)
        local cycle = math.floor(ctx.time / 12)
        if cycle ~= ctx.data.cycle then ctx.data.cycle, ctx.data.hits = cycle, {} end
        local gap = cycle % 7 + 1
        local x = -89 + ctx.time % 12 * 15
        for i, p in ipairs(ctx.data.bars) do
            local active = i ~= gap and i ~= gap + 1
            p.Position = ORIGIN + V(x, 4, -56 + (i - 1) * 16)
            p.Transparency = active and 0.25 or 1
            if active then eachAlive(function(player, humanoid, root)
                if not ctx.data.hits[player] and Threat.inside(root, p, 0.5) then ctx.data.hits[player] = true; hurt(humanoid, 26); Threat.slow(player, 0.75, 1.5) end
            end) end
        end
    end,
}
handlers.snoweddies = {
    start = function(ctx)
        weather(C(183, 211, 226), 240, 1.2); ctx.data.eddies = {}
        for i = 1, 2 do
            local rings = {}
            for j = 1, 3 do rings[j] = Threat.column("SnowEddy", ORIGIN, 2.5, 3 + j * 2, C(212, 234, 244), 0.55) end
            ctx.data.eddies[i] = {rings = rings, center = ORIGIN}
        end
    end,
    update = function(ctx, dt)
        for i, eddy in ipairs(ctx.data.eddies) do
            eddy.center = ORIGIN + V(math.sin(ctx.time * 0.18 + i * 2.2) * 35, 0, math.cos(ctx.time * 0.2 + i) * 35)
            for j, p in ipairs(eddy.rings) do p.CFrame = CFrame.new(eddy.center + V(math.sin(ctx.time * 3 + j), j * 3, 0)) * CFrame.Angles(0, ctx.time * 2, math.pi / 2) end
        end
        every(ctx, "eddyPellets", 2.5, dt, function()
            local center = ctx.data.eddies[rng:NextInteger(1, #ctx.data.eddies)].center
            for j = 1, 3 do
                local angle = ctx.time + j * math.pi * 2 / 3
                local shot = projectile(ctx, center + V(0, 8, 0), center + V(math.cos(angle) * 55, 3, math.sin(angle) * 55), 28, 1.6, C(178, 226, 245), 17, 3, "ice")
                if shot then shot.slow = 0.75 end
            end
        end)
    end,
}
handlers.iceplates = {
    start = function(ctx)
        weather(C(169, 203, 221), 270, 1.2); ctx.data.plates = {}
        for i = 1, 4 do
            local p = effect("SlidingIcePlate", V(16, 0.6, 12), ORIGIN, C(155, 205, 227), Enum.Material.Ice)
            p.Transparency = 0.25; ctx.data.plates[i] = {part = p, previous = nil}
        end
    end,
    update = function(ctx, dt)
        for i, plate in ipairs(ctx.data.plates) do
            local position = ORIGIN + V(math.sin(ctx.time * 0.15 + i * 1.8) * 59, 0.5, math.cos(ctx.time * 0.11 + i) * 48)
            local velocity = plate.previous and (position - plate.previous) / math.max(0.01, dt) or V(0, 0, 0)
            plate.part.Position, plate.previous = position, position
            eachAlive(function(player, humanoid, root)
                if Threat.inside(root, plate.part, 0.7) then
                    hurt(humanoid, 3 * dt); Threat.slow(player, 0.85, 0.4)
                    root:ApplyImpulse(velocity * root.AssemblyMass * dt * 2)
                end
            end)
        end
    end,
}
handlers.frostbreath = {
    start = function(ctx)
        weather(C(165, 204, 226), 210, 1.2); ctx.data.jets = {}
        for i = 1, 3 do
            local p = effect("FrostBreath", V(4, 6, 1), ORIGIN, C(188, 229, 245), Enum.Material.SmoothPlastic)
            p.Transparency = 0.72; ctx.data.jets[i] = p
        end
    end,
    update = function(ctx, dt)
        local source = ORIGIN + V(-68, 5, 0)
        for i, p in ipairs(ctx.data.jets) do
            local angle = math.sin(ctx.time * 0.23) * 0.7 + (i - 2) * 0.17
            local direction = V(math.cos(angle), 0, math.sin(angle))
            local hit = workspace:Raycast(source, direction * 130, queryParams())
            local target = hit and hit.Position or source + direction * 130
            local length = (target - source).Magnitude
            if length > 0.1 then
                p.Size = V(4, 6, length); p.CFrame = CFrame.lookAt((source + target) / 2, target); p.Transparency = 0.72
                eachAlive(function(player, humanoid, root)
                    if Threat.segmentDistance(root.Position, source, target) < 4 then hurt(humanoid, 6 * dt); Threat.slow(player, 0.7, 0.4) end
                end)
            else p.Transparency = 1 end
        end
    end,
}
handlers.thermalshock = {
    start = function(ctx) ctx.data.stage = -1 end,
    update = function(ctx, dt)
        local stage = math.floor(ctx.time / 7) % 2
        if stage ~= ctx.data.stage then
            ctx.data.stage = stage
            if stage == 0 then weather(C(224, 183, 126), 350, 2.1); Lighting.ClockTime = 13
            else weather(C(151, 191, 218), 220, 1.15); Lighting.ClockTime = 18 end
        end
        ctx.data.liveHint = stage == 0 and "ЖАРА: ищи тень. Через несколько секунд температура резко упадёт." or "ХОЛОД: двигайся или оставайся в укрытии. Скоро снова потеплеет."
        eachAlive(function(_, humanoid, root)
            if sheltered(root) then return end
            local velocity = root.AssemblyLinearVelocity
            if stage == 0 then hurt(humanoid, 6 * dt)
            elseif V(velocity.X, 0, velocity.Z).Magnitude < 3 then hurt(humanoid, 8 * dt) end
        end)
    end,
}
handlers.debrislanes = {
    start = function() weather(C(146, 153, 153), 280, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "debrisLane", 3.5, dt, function()
            local index = math.floor(ctx.time / 3.5) % 4
            local z = -45 + index * 30
            Threat.line(ORIGIN + V(-75, 1, z), ORIGIN + V(75, 1, z), C(217, 178, 115), 0.25, 1.5)
            Threat.delay(ctx, 1.5, function()
                for j = 1, 2 do
                    local shot = projectile(ctx, ORIGIN + V(-79, 3 + j * 3, z), ORIGIN + V(79, 3 + j * 3, z + 3), 36, 3, C(158, 139, 108), 23, 4, "rock")
                    if shot then shot.part.Shape = Enum.PartType.Block; shot.part.Size = V(4, 0.7, 2); shot.part.Material = Enum.Material.WoodPlanks; shot.spin = V(0.3, 1, 1.5); shot.hitRadius = 2.5; shot.breakCount = 1 end
                end
            end)
        end)
    end,
}
handlers.magneticsquall = {
    start = function(ctx)
        weather(C(134, 151, 180), 270, 1)
        ctx.data.core = effect("MagneticFocus", V(4, 4, 4), ORIGIN, C(140, 191, 241)); ctx.data.core.Shape = Enum.PartType.Ball; ctx.data.core.Transparency = 0.35
    end,
    update = function(ctx, dt)
        ctx.data.core.Position = ORIGIN + V(math.sin(ctx.time * 0.18) * 52, 22, math.cos(ctx.time * 0.12) * 44)
        every(ctx, "magneticPull", 2.7, dt, function()
            local parts = {}
            for _, p in ipairs(Threat.cache.metals) do if p.Parent and p.Anchored and p:GetAttribute("Destructible") and not p:GetAttribute("MagneticMarked") then table.insert(parts, p) end end
            if #parts == 0 then return end
            local p = parts[rng:NextInteger(1, #parts)]
            p:SetAttribute("MagneticMarked", true); Threat.markPart(p, C(139, 187, 235), 2)
            Threat.delay(ctx, 1.6, function()
                if not p.Parent or not p.Anchored then return end
                local delta = ctx.data.core.Position - p.Position
                if delta.Magnitude > 0.1 then loosen(p, delta.Unit * 34 + V(0, 9, 0)) end
            end)
        end)
    end,
}
handlers.structuralfatigue = {
    start = function() weather(C(149, 148, 135), 300, 1.2) end,
    update = function(ctx, dt)
        every(ctx, "supportFailure", 5.5, dt, function()
            local choices = {}
            for _, p in ipairs(Threat.cache.destructibles) do
                if p.Parent and p.Anchored and not p:GetAttribute("FatigueMarked") and (p.Name == "Support" or p.Name == "PorchPost" or p.Name == "WindowPier") then table.insert(choices, p) end
            end
            if #choices == 0 then return end
            local support = choices[rng:NextInteger(1, #choices)]
            support:SetAttribute("FatigueMarked", true)
            local roof, nearest = nil, 32
            for _, p in ipairs(Threat.cache.roofs) do
                if p.Parent and p.Anchored and p.Position.Y > support.Position.Y then
                    local distance = horizontal(p.Position, support.Position)
                    if distance < nearest then roof, nearest = p, distance end
                end
            end
            Threat.markPart(support, C(232, 178, 108), 3)
            if roof then Threat.markPart(roof, C(232, 178, 108), 3) end
            warning(ctx, support.Position - V(0, support.Size.Y / 2, 0), 9, C(229, 177, 109), 2.5, function()
                if support.Parent then loosen(support, V(8, 2, 0)) end
                if roof and roof.Parent and roof.Anchored then roof:SetAttribute("DebrisDamage", 30); loosen(roof, V(0, -7, 0)) end
            end)
        end)
    end,
}
handlers.ashribbons = {
    start = function(ctx)
        weather(C(151, 145, 136), 220, 1.1); ctx.data.ribbons = {}
        for i = 1, 8 do
            local p = effect("AshRibbon", V(8, 8, 17), ORIGIN, C(173, 164, 149), Enum.Material.SmoothPlastic)
            p.Shape = Enum.PartType.Ball; p.Transparency = 0.7; ctx.data.ribbons[i] = p
        end
    end,
    update = function(ctx, dt)
        for i, p in ipairs(ctx.data.ribbons) do
            p.Position = ORIGIN + V(math.sin(ctx.time * 0.23 + i * 0.7) * 43, 7 + math.sin(ctx.time * 0.3 + i) * 1.8, -63 + (i - 1) * 18)
            eachAlive(function(_, humanoid, root) if Threat.inside(root, p) and not sheltered(root) then hurt(humanoid, 7 * dt) end end)
        end
    end,
}
handlers.calmeye = {
    start = function(ctx)
        weather(C(115, 149, 181), 240, 1)
        ctx.data.center, ctx.data.radius = ORIGIN, 18
        ctx.data.circle = Threat.disc("CalmEyeBoundary", ORIGIN + V(0, 0.2, 0), 18, C(123, 204, 230), 0.87)
        Threat.markPart(ctx.data.circle, C(151, 219, 243), ctx.duration + 1)
        ctx.data.dome = effect("CalmEyeDome", V(36, 25, 36), ORIGIN, C(142, 204, 229), Enum.Material.Glass)
        ctx.data.dome.Shape = Enum.PartType.Ball; ctx.data.dome.Transparency = 0.92
    end,
    update = function(ctx, dt)
        local powered = Lobby.generator and Lobby.generator.active
        local target = powered and V(Lobby.generator.part.Position.X, ORIGIN.Y, Lobby.generator.part.Position.Z) or ORIGIN + V(math.sin(ctx.time * 0.14) * 32, 0, math.cos(ctx.time * 0.17) * 30)
        ctx.data.center = ctx.data.center:Lerp(target, math.min(1, dt * 0.8))
        ctx.data.radius = ctx.data.radius + ((powered and 27 or 18) - ctx.data.radius) * math.min(1, dt * 0.7)
        local center, radius = ctx.data.center, ctx.data.radius
        ctx.data.circle.CFrame = CFrame.new(center + V(0, 0.2, 0)) * CFrame.Angles(0, 0, math.pi / 2)
        ctx.data.circle.Size = V(0.16, radius * 2, radius * 2)
        ctx.data.dome.Position, ctx.data.dome.Size = center, V(radius * 2, radius * 1.3, radius * 2)
        ctx.data.liveHint = powered and "Маяк стабилизировал и расширил глаз бури. Держитесь рядом." or "Спокойный круг движется. Заряди маяк, чтобы остановить его у безопасной точки."
        if ctx.time > 4 then eachAlive(function(_, humanoid, root)
            local delta = V(center.X - root.Position.X, 0, center.Z - root.Position.Z)
            if delta.Magnitude > radius then
                hurt(humanoid, (sheltered(root) and 3 or 8) * dt)
                if delta.Magnitude > 0.1 then root:ApplyImpulse(delta.Unit * 12 * dt * root.AssemblyMass) end
            end
        end) end
    end,
}

assert(#disasters == CONFIG.hazardCount, "Disaster catalog count mismatch")
assert(CYCLE >= 1 and CYCLE <= #disasters and CYCLE % 1 == 0, "Invalid cycleRounds")
for _, disaster in ipairs(disasters) do
    assert(handlers[disaster.id] and type(handlers[disaster.id].update) == "function", "Missing disaster: " .. disaster.id)
end

-- One scheduler owns all delayed strikes and projectiles, so nothing leaks into the next round.
local function updateEffects(ctx, dt)
    for i = #ctx.pending, 1, -1 do
        local item = ctx.pending[i]
        if ctx.time >= item.at then
            item.marker:Destroy()
            table.remove(ctx.pending, i)
            item.callback()
        elseif item.label then
            item.label.Text = string.format("! %.1f с", item.at - ctx.time)
            item.marker.Transparency = 0.7 - 0.3 * math.clamp((ctx.time - item.born) / math.max(0.1, item.at - item.born), 0, 1)
            eachAlive(function(player, _, root)
                if horizontal(root.Position, item.position) < item.radius + 1.5 and math.abs(root.Position.Y - item.position.Y) < 17 then
                    local previous = Threat.alerts[player]
                    local remaining = item.at - ctx.time
                    if not previous or remaining < previous.remaining then Threat.alerts[player] = {remaining = remaining} end
                end
            end)
        end
    end
    local params = queryParams()
    for i = #ctx.projectiles, 1, -1 do
        local shot = ctx.projectiles[i]
        shot.age = shot.age + dt
        local gravity = shot.gravity or V(0, 0, 0)
        local delta = shot.velocity * dt + gravity * (dt * dt / 2)
        shot.velocity = shot.velocity + gravity * dt
        local result = workspace:Raycast(shot.part.Position, delta, params)
        local hitPlayer = nil
        local nearest = result and result.Distance or delta.Magnitude + 1
        eachAlive(function(_, _, root)
            local segment = delta:Dot(delta)
            local alpha = segment > 0 and math.clamp((root.Position - shot.part.Position):Dot(delta) / segment, 0, 1) or 0
            local closest = shot.part.Position + delta * alpha
            local along = delta.Magnitude * alpha
            if along < nearest and (root.Position - closest).Magnitude < (shot.hitRadius or shot.part.Size.X / 2) + 1.4 then hitPlayer, nearest = closest, along end
        end)
        if result or hitPlayer then
            local position = hitPlayer or result.Position
            local destruction = shot.breakCount
            if destruction == nil then destruction = (shot.kind == "meteor" or shot.kind == "lava" or shot.kind == "rock") and 4 or nil end
            if destruction == 0 then destruction = nil end
            blast(position, shot.radius, shot.damage, shot.color, destruction)
            if shot.kind == "lava" then zone(ctx, position, 5.5, C(255, 101, 28), "LavaPool", 12) end
            if shot.ember then zone(ctx, position, 3.5, C(255, 153, 65), "Fire", 6) end
            if shot.firebrand then
                for j = -1, 1 do zone(ctx, position + V(j * 3.5, 0, 0), 3.3, C(239, 151, 73), "Fire", 7) end
            end
            if shot.splash then
                Threat.field(ctx, position, 8, C(106, 185, 214), 7, {slow = 0.65, damage = 2, transparency = 0.62})
                eachAlive(function(_, _, root)
                    local d = root.Position - position
                    if d.Magnitude < 11 and d.Magnitude > 0.1 then root:ApplyImpulse((d.Unit * 23 + V(0, 9, 0)) * root.AssemblyMass) end
                end)
            end
            if shot.slab then
                local floor = surfaceAt(math.clamp(position.X - ORIGIN.X, -66, 66), math.clamp(position.Z - ORIGIN.Z, -66, 66))
                local slab = effect("FallenSlab", V(8, 2.8, 10), floor + V(0, 1.4, 0), C(134, 144, 136), Enum.Material.Rock)
                slab.Parent = Threat.solids; slab.CanCollide, slab.CanQuery, slab.CastShadow = true, true, true
                Debris:AddItem(slab, 14)
            end
            if shot.slow then eachAlive(function(player, _, root) if (root.Position - position).Magnitude < shot.radius + 1 then Threat.slow(player, shot.slow, 2.4) end end) end
            if shot.asteroid then
                ctx.data.impactComplete, ctx.data.impactPosition = true, position
                Threat.pulse(ctx, V(position.X, ORIGIN.Y + 0.2, position.Z), C(252, 191, 113), 29, {jumpSafe = true, speed = 31, limit = 150})
                breakNear(position, 32, 12)
                for j = 1, 6 do
                    local angle = j * math.pi / 3
                    local p = surfaceAt(math.clamp(position.X - ORIGIN.X + math.cos(angle) * 17, -64, 64), math.clamp(position.Z - ORIGIN.Z + math.sin(angle) * 17, -64, 64))
                    zone(ctx, p, 5, C(242, 137, 58), "Fire", 18)
                end
            end
            shot.part:Destroy()
            table.remove(ctx.projectiles, i)
        elseif shot.age > 6 or shot.part.Position.Y < ORIGIN.Y - 12 then
            shot.part:Destroy()
            table.remove(ctx.projectiles, i)
        else
            shot.part.Position = shot.part.Position + delta
            if shot.spin then shot.part.CFrame = shot.part.CFrame * CFrame.Angles(shot.spin.X * dt, shot.spin.Y * dt, shot.spin.Z * dt) end
        end
    end
    for i = #ctx.zones, 1, -1 do
        local item = ctx.zones[i]
        if ctx.time > item.untilTime or not item.part.Parent then
            item.part:Destroy()
            table.remove(ctx.zones, i)
        else
            eachAlive(function(_, humanoid, root)
                if horizontal(root.Position, item.position) < item.radius and math.abs(root.Position.Y - item.position.Y) < 6 then hurt(humanoid, item.damage * dt) end
            end)
        end
    end
    Threat.updateExtra(ctx, dt)
end
function Lobby.eligible()
    local result = {}
    for _, player in ipairs(Players:GetPlayers()) do
        local profile = Progress.profiles[player]
        if profile and profile.ready and not profile.closing and player:GetAttribute("BlueMode") == "classic" and not player:GetAttribute("BlueAFK") and characterParts(player) then table.insert(result, player) end
    end
    return result
end
function Lobby.board(part, title, description, distance)
    local gui = Instance.new("BillboardGui")
    gui.Name = "TerminalBoard"
    gui.Adornee = part
    gui.Size = UDim2.fromOffset(230, 82)
    gui.StudsOffset = V(0, 6, 0)
    gui.MaxDistance = distance or 42
    gui.AlwaysOnTop = false
    gui.Parent = part
    local heading = uiText(gui, "Heading", title, UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.4), 16, C(221, 235, 255))
    heading.Font = Enum.Font.GothamBold
    heading.TextStrokeTransparency = 0.2
    local body = uiText(gui, "Description", description, UDim2.fromScale(0, 0.4), UDim2.fromScale(1, 0.6), 12, C(166, 193, 228))
    body.TextStrokeTransparency = 0.25
    return heading, body
end
function Lobby.bind(part, action, title, callback, inRound)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText = action
    prompt.ObjectText = title
    prompt.HoldDuration = 0.35
    prompt.MaxActivationDistance = inRound and 9 or 11
    prompt.RequiresLineOfSight = false
    prompt.KeyboardKeyCode = Enum.KeyCode.E
    prompt.GamepadKeyCode = Enum.KeyCode.ButtonX
    prompt.Exclusivity = Enum.ProximityPromptExclusivity.OneGlobally
    prompt.Parent = part
    prompt.Triggered:Connect(function(player)
        local profile = Progress.profiles[player]
        local character, humanoid, root = characterParts(player)
        if not profile or not profile.ready or profile.closing or not character or not prompt.Enabled or not part:IsDescendantOf(world) or not part.Anchored then return end
        if (root.Position - part.Position).Magnitude > prompt.MaxActivationDistance + 2 then return end
        if os.clock() - profile.interactionAt < 0.4 then return end
        if inRound then
            if phase ~= "active" or participants[player] ~= character then return end
        elseif player:GetAttribute("BluePlaying") or player:GetAttribute("BlueMode") ~= "classic" then return end
        profile.interactionAt = os.clock()
        callback(player, profile, humanoid, root)
    end)
    return prompt
end
function Lobby.updateVotes()
    local counts = {}
    for player, id in pairs(Lobby.votes) do
        if player.Parent == Players and not player:GetAttribute("BlueAFK") then counts[id] = (counts[id] or 0) + 1 end
    end
    for slot, terminal in pairs(Lobby.terminals) do
        local option = Lobby.options[slot]
        terminal.prompt.Enabled = phase == "vote" and option ~= nil
        terminal.prompt.ObjectText = option and option.name or "Голосование закрыто"
        terminal.heading.Text = option and option.name or ("Карта " .. slot)
        terminal.body.Text = option and ((phase == "vote" and "ГОЛОСОВ: " .. (counts[option.id] or 0) or "СЛЕДУЮЩЕЕ ГОЛОСОВАНИЕ ПОСЛЕ РАУНДА") .. "\n" .. option.hint) or "Выбор откроется перед следующим раундом."
    end
    return counts
end
function Lobby.purchase(profile, item)
    local data = profile.data
    if item.kind == "permanent" and data.Owned[item.id] then Progress.notice(profile, "Уже куплено. Снаряжение включается автоматически в каждом раунде."); return end
    if item.id == "shield" and data.Shields >= 3 then Progress.notice(profile, "Можно хранить не больше 3 щитов."); return end
    if item.id == "boost" and data.Boost > 6 then Progress.notice(profile, "Бонус уже запасён. Максимум: 9 раундов."); return end
    if data.Coins < item.cost then Progress.notice(profile, "Нужно ещё " .. (item.cost - data.Coins) .. " монет. Их дают за раунды, ящики и паркур."); return end
    data.Coins = data.Coins - item.cost
    if item.kind == "permanent" then data.Owned[item.id] = true
    elseif item.id == "shield" then data.Shields = data.Shields + 1
    elseif item.id == "boost" then data.Boost = data.Boost + 3 end
    Progress.notice(profile, "Куплено: " .. item.name .. ". Применится в следующем раунде.")
    Progress.sync(profile)
end
function Lobby.initialize()
    local shop = {}
    for _, item in ipairs(CONFIG.shop) do shop[item.id] = item end
    for _, p in ipairs(world.Lobby:GetChildren()) do
        if p:IsA("BasePart") then
            local slot, shopId, obbyIndex = p:GetAttribute("VoteSlot"), p:GetAttribute("ShopId"), p:GetAttribute("ObbyIndex")
            if slot then
                local heading, body = Lobby.board(p, "Карта " .. slot, "Голосование начнётся скоро", 100)
                local prompt = Lobby.bind(p, "Голосовать", "Выбор карты", function(player, profile)
                    if phase ~= "vote" or not Lobby.options[slot] or player:GetAttribute("BlueAFK") then return end
                    Lobby.votes[player] = Lobby.options[slot].id
                    Lobby.updateVotes()
                    Progress.notice(profile, "Твой голос: " .. Lobby.options[slot].name)
                    refreshHUD(player)
                end)
                prompt.Enabled = false
                Lobby.terminals[slot] = {prompt = prompt, heading = heading, body = body}
            elseif shopId and shop[shopId] then
                local item = shop[shopId]
                Lobby.board(p, item.name .. " / " .. item.cost, item.description, 32)
                Lobby.bind(p, "Купить за " .. item.cost .. " монет", item.name, function(_, profile) Lobby.purchase(profile, item) end)
            elseif p:GetAttribute("AFKTerminal") then
                Lobby.board(p, "Пауза / AFK", "Переключить участие в следующих раундах", 32)
                Lobby.bind(p, "Переключить паузу", "Пауза / AFK", function(player, profile)
                    local afk = not player:GetAttribute("BlueAFK")
                    player:SetAttribute("BlueAFK", afk)
                    Lobby.votes[player] = nil
                    Lobby.updateVotes()
                    Progress.notice(profile, afk and "Пауза включена. Ты останешься в лобби." or "Пауза выключена. Ты участвуешь в следующем раунде.")
                    refreshHUD(player)
                end)
            elseif obbyIndex then
                p.Touched:Connect(function(hit)
                    local character = hit:FindFirstAncestorOfClass("Model")
                    local player = character and Players:GetPlayerFromCharacter(character)
                    if not player then return end
                    local profile = Progress.profiles[player]
                    local _, _, root = characterParts(player)
                    if not profile or not profile.ready or profile.closing or not root or player:GetAttribute("BluePlaying") or os.clock() < profile.obbyCooldown then return end
                    if (root.Position - p.Position).Magnitude > 7 then return end
                    if obbyIndex == 1 then profile.obbyIndex = 1
                    elseif profile.obbyIndex == obbyIndex - 1 then profile.obbyIndex = obbyIndex end
                end)
                if obbyIndex == 1 then Lobby.board(p, "Мини-паркур", "Пройди 8 платформ по порядку. Финиш: +20 монет.", 32) end
                if obbyIndex == 8 then
                    Lobby.board(p, "Финиш", "+20 монет. Повторная награда через 2 минуты.", 26)
                    Lobby.bind(p, "Забрать награду", "Финиш паркура", function(_, profile)
                        if os.clock() < profile.obbyCooldown then Progress.notice(profile, "Паркур: подожди " .. math.ceil(profile.obbyCooldown - os.clock()) .. " сек."); return end
                        if profile.obbyIndex ~= 8 then Progress.notice(profile, "Сначала пройди все 8 платформ по порядку."); return end
                        profile.obbyIndex, profile.obbyCooldown = 0, os.clock() + 120
                        Progress.reward(profile, 20, 10)
                        Progress.notice(profile, "Паркур пройден: +20 монет, +10 XP!")
                    end)
                end
            end
        end
    end
end
function Lobby.vote(disaster)
    Lobby.voteEpoch = (Lobby.voteEpoch or 0) + 1
    local choices = {}
    for _, definition in ipairs(CONFIG.maps) do
        if definition.special ~= "laboratory" and not table.find(Lobby.recent, definition.id) then table.insert(choices, definition) end
    end
    for i = #choices, 2, -1 do local j = rng:NextInteger(1, i); choices[i], choices[j] = choices[j], choices[i] end
    Lobby.options, Lobby.votes = {choices[1], choices[2], choices[3]}, {}
    phase = "vote"
    Lobby.updateVotes()
    for remaining = INTERMISSION, 1, -1 do
        if closing or not world.Parent or #Lobby.eligible() == 0 then phase = "lobby"; Lobby.updateVotes(); return nil end
        setHUD("ВЫБЕРИ СЛЕДУЮЩУЮ КАРТУ", "Далее: " .. disaster.name .. ". Подойди к терминалу и нажми E.", remaining, remaining / INTERMISSION)
        task.wait(1)
    end
    local counts = Lobby.updateVotes()
    local best, tied = -1, {}
    for _, option in ipairs(Lobby.options) do
        local score = counts[option.id] or 0
        if score > best then best, tied = score, {option}
        elseif score == best then table.insert(tied, option) end
    end
    local winner = tied[rng:NextInteger(1, #tied)]
    table.insert(Lobby.recent, winner.id)
    if #Lobby.recent > 2 then table.remove(Lobby.recent, 1) end
    phase = "prepare"
    Lobby.updateVotes()
    return winner.id
end
function Lobby.supplies()
    local serial = roundSerial
    Lobby.supplyClaims = {}
    local allowed = {Roof = true, HighPlatform = true, ShelterFloor = true, Foundation = true, UpperFloor = true, PyramidStep = true, ShipDeck = true, Container = true, Path = true, Ground = true, CloudBridge = true, SkyBridge = true, StationWalkway = true}
    for i = 1, 5 do
        local position = mapSpawns[(i - 1) % #mapSpawns + 1]
        for _ = 1, 14 do
            local result = workspace:Raycast(ORIGIN + V(rng:NextNumber(-57, 57), 115, rng:NextNumber(-57, 57)), V(0, -140, 0), queryParams())
            if result and allowed[result.Instance.Name] and result.Normal.Y > 0.75 then position = result.Position; break end
        end
        local medical, rare = i == 3, i == 5
        local crate = effect("SupplyCrate", V(3.5, 2.5, 3.5), position + V(0, 1.4, 0), medical and C(78, 194, 139) or (rare and C(94, 159, 230) or C(227, 178, 63)), Enum.Material.Metal)
        crate.Parent = roundItems
        crate:SetAttribute("SupplyKind", medical and "medical" or (rare and "rare" or "normal"))
        for _, size in ipairs({V(3.6, 0.08, 0.35), V(0.35, 0.08, 3.6)}) do
            local band = effect("SupplyBand", size, crate.Position + V(0, 1.3, 0), rare and C(180, 221, 251) or C(218, 217, 180), Enum.Material.Metal)
            band.Anchored, band.Massless = false, true
            band.Parent = crate
            local weld = Instance.new("WeldConstraint"); weld.Part0, weld.Part1 = crate, band; weld.Parent = band
        end
        Lobby.board(crate, medical and "Медицинский ящик" or (rare and "Редкий ящик" or "Ящик припасов"), medical and "+25 HP, монеты и XP" or (rare and "+25-40 монет, +25 XP" or "Монеты и XP"), 30)
        local claimed = false
        local function claim(player, profile, humanoid)
            if claimed or serial ~= roundSerial or crate.Parent ~= roundItems then return end
            local character, _, root = characterParts(player)
            if phase ~= "active" or participants[player] ~= character or not root or (root.Position - crate.Position).Magnitude > 11 then return end
            claimed = true
            Lobby.supplyClaims[crate] = nil
            crate:Destroy()
            Progress.day(profile)
            profile.data.Crates = profile.data.Crates + 1
            profile.data.Daily.crates = profile.data.Daily.crates + 1
            if profile.round then profile.round.crates = (profile.round.crates or 0) + 1 end
            local coins, xp = rare and rng:NextInteger(25, 40) or rng:NextInteger(12, 22), rare and 25 or 12
            if medical then humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + 25) end
            Progress.reward(profile, coins, xp)
            Progress.notice(profile, "Припасы: +" .. coins .. " монет, +" .. xp .. " XP" .. (medical and ", +25 HP" or ""))
        end
        Lobby.supplyClaims[crate] = claim
        local prompt = Lobby.bind(crate, "Открыть", "Припасы", claim, true)
        prompt.Enabled = false
    end
end
function Lobby.settleSupplies(dt)
    local params = queryParams()
    for _, crate in ipairs(roundItems:GetChildren()) do
        if crate:IsA("BasePart") then
            local result = workspace:Raycast(crate.Position + V(0, 0.2, 0), V(0, -(2 + 28 * dt), 0), params)
            if result then crate.Position = result.Position + V(0, 1.4, 0)
            else crate.Position = crate.Position - V(0, 28 * dt, 0) end
            if crate.Position.Y < ORIGIN.Y - 10 then if Lobby.supplyClaims then Lobby.supplyClaims[crate] = nil end; crate:Destroy() end
        end
    end
end
function Lobby.autoCollect()
    if phase ~= "active" then return end
    eachAlive(function(player, humanoid, root)
        local profile = Progress.profiles[player]
        if not profile or not profile.ready or not profile.data.Owned.magnet then return end
        for crate, claim in pairs(Lobby.supplyClaims or {}) do
            if crate.Parent == roundItems and (crate.Position - root.Position).Magnitude <= 6 then claim(player, profile, humanoid) end
        end
    end)
end
function Lobby.installObjectives()
    local generator = arena:FindFirstChild("RescueGenerator", true)
    if not generator then Lobby.generator = nil; return end
    local state = {part = generator, charge = 0, active = false, serial = roundSerial, contributors = {}, lastWork = -10}
    Lobby.generator = state
    local heading, body = Lobby.board(generator, "Лечебный маяк / 0:3", "Три взаимодействия включат восстановление HP рядом с маяком.", 55)
    state.heading, state.body = heading, body
    local glow = Instance.new("Highlight")
    glow.Adornee, glow.FillTransparency, glow.OutlineTransparency = generator, 0.92, 0.2
    glow.OutlineColor = C(237, 186, 105)
    glow.DepthMode = Enum.HighlightDepthMode.Occluded
    glow.Parent = generator
    state.prompt = Lobby.bind(generator, "Зарядить маяк", "Командная цель", function(player, profile)
        if state ~= Lobby.generator or state.serial ~= roundSerial or state.active or state.charge >= 3 then return end
        local now = os.clock()
        if now - (profile.repairAt or -10) < 3 or now - state.lastWork < 0.6 then
            Progress.notice(profile, "Настройка перезаряжается. Другой игрок может помочь прямо сейчас.")
            return
        end
        profile.repairAt, state.lastWork = now, now
        state.charge = state.charge + 1
        state.contributors[player] = true
        if profile.round then profile.round.support = (profile.round.support or 0) + 1 end
        Progress.day(profile)
        profile.data.Daily.support = profile.data.Daily.support + 1
        heading.Text = "Лечебный маяк / " .. state.charge .. ":3"
        Progress.reward(profile, 5, 8)
        if state.charge == 3 then
            state.active = true
            state.prompt.Enabled = false
            heading.Text, body.Text = "МАЯК РАБОТАЕТ", "+2.5 HP/сек рядом. Тепло и короткий защитный щит при активации."
            glow.OutlineColor = C(105, 234, 176)
            local lamp = generator:FindFirstChild("BeaconLamp")
            if lamp then
                lamp.Color = C(106, 235, 177)
                local light = lamp:FindFirstChildOfClass("PointLight")
                if light then light.Color = lamp.Color; light.Range = 24; light.Brightness = 1.3 end
            end
            Threat.disc("HealingRadius", generator.Position - V(0, 1.7, 0), 12, C(100, 225, 169), 0.87)
            for helper in pairs(state.contributors) do
                local record = Progress.profiles[helper]
                if record and record.ready and not record.closing then Progress.reward(record, 10, 15); Progress.notice(record, "Маяк активирован! Командный бонус: +10 монет, +15 XP.") end
            end
            eachAlive(function(_, _, root, character)
                if (root.Position - generator.Position).Magnitude < 12 then
                    local shield = Instance.new("ForceField")
                    shield.Name = "BlueBeaconShield"; shield:SetAttribute("BlueEquipment", true); shield.Parent = character
                    Debris:AddItem(shield, 4)
                end
            end)
        else Progress.notice(profile, "Маяк: " .. state.charge .. "/3. За помощь: +5 монет, +8 XP.") end
    end, true)
    state.prompt.HoldDuration = 1.2
    state.prompt.Enabled = false
end
function Lobby.tickObjectives(dt)
    local state = Lobby.generator
    if not state or not state.active or not state.part.Parent then return end
    eachAlive(function(player, humanoid, root)
        if (root.Position - state.part.Position).Magnitude < 12 then
            humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + 2.5 * dt)
            player:SetAttribute("BlueWarmUntil", os.clock() + 0.4)
        end
    end)
end
function Lab.part(parent, name, size, frame, color, material)
    local p = Instance.new("Part")
    p.Name, p.Size, p.CFrame, p.Color = name, size, frame, color
    p.Anchored = true
    p.CanCollide, p.CanTouch, p.CanQuery = false, false, false
    p.Material = material or Enum.Material.SmoothPlastic
    p.TopSurface, p.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
    p.Parent = parent
    return p
end
function Lab.notice(text)
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") ~= "classic" then
            local profile = Progress.profiles[player]
            if profile then Progress.notice(profile, text) end
        end
    end
end
function Lab.canUse(player, part)
    local profile = Progress.profiles[player]
    local character, humanoid, root = characterParts(player)
    if closing or not Lab.map or not Lab.map.Parent or not profile or not profile.ready or profile.closing or not character then return nil end
    if player:GetAttribute("BlueMode") ~= "laboratory" or player:GetAttribute("BlueInCapsule") then return nil end
    if not part:IsDescendantOf(Lab.map) or not part.Anchored or (root.Position - part.Position).Magnitude > 12 then return nil end
    return character, humanoid, root, profile
end
function Lab.prompt(part, text, callback)
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText, prompt.ObjectText = text, "Лаборатория-АЭС"
    prompt.MaxActivationDistance, prompt.HoldDuration = 10, 0.6
    prompt.RequiresLineOfSight = false
    prompt.KeyboardKeyCode, prompt.GamepadKeyCode = Enum.KeyCode.E, Enum.KeyCode.ButtonX
    prompt.Exclusivity = Enum.ProximityPromptExclusivity.OneGlobally
    prompt.Parent = part
    prompt.Triggered:Connect(function(player)
        if not prompt.Enabled then return end
        local character, humanoid, root, profile = Lab.canUse(player, part)
        if not character or os.clock() - (profile.labInteractionAt or -10) < 0.6 then return end
        profile.labInteractionAt = os.clock()
        callback(player, humanoid, root, profile)
    end)
    return prompt
end
function Lab.breakPart(p, position)
    if not p.Parent or not p.Anchored or not p:GetAttribute("LabBreakable") then return false end
    local count = 0
    for debris in pairs(Lab.rubble) do if debris.Parent then count = count + 1 else Lab.rubble[debris] = nil end end
    p.CanCollide, p.CanTouch, p.CanQuery = false, false, false
    if count < 32 then
        p.Anchored = false
        pcall(function() p:SetNetworkOwner(nil) end)
        local direction = p.Position - position
        if direction.Magnitude < 0.1 then direction = V(1, 1, 0) end
        p.AssemblyLinearVelocity = direction.Unit * 25 + V(0, 14, 0)
        p.AssemblyAngularVelocity = V(rng:NextNumber(-3, 3), rng:NextNumber(-3, 3), rng:NextNumber(-3, 3))
        Lab.rubble[p] = true
        Debris:AddItem(p, 5)
    else
        p.Transparency = 1
        Debris:AddItem(p, 0.1)
    end
    return true
end
function Lab.smash(position, radius, limit)
    local broken = 0
    for _, p in ipairs(Lab.breakables or {}) do
        if p.Parent and p.Anchored then
            local localPoint, half = p.CFrame:PointToObjectSpace(position), p.Size / 2
            local closest = V(math.clamp(localPoint.X, -half.X, half.X), math.clamp(localPoint.Y, -half.Y, half.Y), math.clamp(localPoint.Z, -half.Z, half.Z))
            if (localPoint - closest).Magnitude < radius and Lab.breakPart(p, position) then
                broken = broken + 1
                if broken >= (limit or 5) then break end
            end
        end
    end
end
function Lab.actor(name, position, monster)
    local model = Instance.new("Model")
    model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
    model.Name = name; model:SetAttribute("LabActor", true); model.Parent = Lab.actorsFolder
    local pivot = Lab.part(model, "ActorRoot", V(1, 1, 1), CFrame.new(position), C(90, 115, 130))
    pivot.Transparency = 1; model.PrimaryPart = pivot
    local actor = {model = model, root = pivot, position = position, facing = V(0, 0, 1), monster = monster, limbs = {}, hp = monster and CONFIG.lab.monsterHealth or 180, nextAttack = 0, nextShot = 0}
    local scale = monster and 2.45 or 1
    local bodyColor = monster and C(72, 105, 81) or C(35, 67, 112)
    Lab.part(model, "Torso", V(2.3, 2.7, 1.5) * scale, CFrame.new(position + V(0, 3.8, 0) * scale), bodyColor)
    local head = Lab.part(model, "Head", V(1.8, 1.7, 1.7) * scale, CFrame.new(position + V(0, 6, 0) * scale), monster and C(102, 142, 100) or C(224, 193, 146))
    if monster then
        Lab.part(model, "Jaw", V(1.8, 0.5, 1.9) * scale, CFrame.new(position + V(0, 5.45, 0.2) * scale), C(42, 63, 53))
        for _, x in ipairs({-0.48, 0.48}) do Lab.part(model, "GlowingEye", V(0.3, 0.27, 0.15) * scale, CFrame.new(position + V(x, 6.1, 0.88) * scale), C(188, 244, 119), Enum.Material.Neon) end
        Lab.part(model, "ReactorScar", V(0.3, 1.5, 0.1) * scale, CFrame.new(position + V(0, 3.9, 0.8) * scale), C(137, 230, 111), Enum.Material.Neon)
    else
        Lab.part(model, "PoliceCap", V(2, 0.5, 2) * scale, CFrame.new(position + V(0, 6.9, 0)), C(32, 57, 94))
        Lab.part(model, "Badge", V(0.35, 0.45, 0.08), CFrame.new(position + V(-0.55, 4.1, 0.8)), C(231, 202, 117), Enum.Material.Metal)
        actor.tool = Lab.part(model, "StunEmitter", V(0.45, 0.55, 2), CFrame.new(position + V(1.65, 3.6, 1)), C(48, 64, 77), Enum.Material.Metal)
    end
    for _, spec in ipairs({{name = "LeftLeg", at = V(-0.65, 1.5, 0), size = V(1, 2.5, 1.2), sign = 1}, {name = "RightLeg", at = V(0.65, 1.5, 0), size = V(1, 2.5, 1.2), sign = -1}, {name = "LeftArm", at = V(-1.65, 3.8, 0), size = V(0.9, 2.8, 1.2), sign = -1}, {name = "RightArm", at = V(1.65, 3.8, 0), size = V(0.9, 2.8, 1.2), sign = 1}}) do
        local limb = Lab.part(model, spec.name, spec.size * scale, CFrame.new(position + spec.at * scale), bodyColor)
        table.insert(actor.limbs, {part = limb, at = spec.at * scale, sign = spec.sign})
    end
    actor.scale, actor.head = scale, head
    if monster then
        local heading, body = Lobby.board(head, "ОБЪЕКТ-13", "Монстр вырвался. Капсулы находятся впереди комплекса.", 90)
        actor.heading, actor.body = heading, body
    end
    return actor
end
function Lab.pose(actor, moving)
    if not actor.model.Parent then return end
    local direction = actor.facing.Magnitude > 0.1 and actor.facing.Unit or V(0, 0, 1)
    local frame = CFrame.lookAt(actor.position, actor.position - direction)
    actor.model:PivotTo(frame)
    local stride = moving and math.sin(Lab.clock * (actor.monster and 5 or 7)) * 0.4 or 0
    for _, limb in ipairs(actor.limbs) do limb.part.CFrame = frame * CFrame.new(limb.at) * CFrame.Angles(stride * limb.sign, 0, 0) end
end
-- ==========================================================================
-- МЕГА-ЛАБОРАТОРИЯ: живое ограждение, тревога, монстр-гость, полиция и ядерная эвакуация.
-- Комплекс неуязвим: монстр бьёт снаружи, стёкла трескаются, тревога горит красным.
-- ==========================================================================
Lab.module = {
    safeRadius = 190, monsterRadius = 88, smashMin = 2.2, smashMax = 3.4,
    rocketDelay = 3, rocketSpeed = 95, blastRadius = 170
}
function Lab.alert(kind, text)
    local previous = Lab.alarm and Lab.alarm.kind
    Lab.alarmLevel = (Lab.alarmLevel or 0) + 1
    Lab.alarmKind = kind
    Lab.alarm = {kind = kind, text = text, at = Lab.clock}
    if kind ~= "monster" then Lab.monsterSeen = false end
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") ~= "classic" then refreshHUD(player, true) end
    end
    if previous ~= kind then
        local prefixes = {monster = "[ТРЕВОГА 1] ", breach = "[ТРЕВОГА 2] ", police = "[ТРЕВОГА 3] ", nuke = "[ТРЕВОГА 4] "}
        Lab.notice((prefixes[kind] or "[ТРЕВОГА] ") .. text)
    end
    if Lab.alarmLabel and Lab.alarmLabel.Parent then
        local titles = {monster = "ТРЕВОГА 1 / ШОРОХ ЗА ПЕРИМЕТРОМ", breach = "ТРЕВОГА 2 / ОКНО ПРОБИТО", police = "ТРЕВОГА 3 / ПОЛИЦИЯ ВЫЗВАНА", nuke = "ТРЕВОГА 4 / ПРОТОКОЛ «ПЕПЕЛ»", clear = "ТРЕВОГА СНЯТА"}
        Lab.alarmLabel.Text = titles[kind] or "ТРЕВОГА"
    end
    return text
end
function Lab.sensor(kind, text, cooldown, force)
    Lab.sensors = Lab.sensors or {}
    local at = Lab.sensors[kind]
    if not force and at and Lab.clock - at < (cooldown or 0) then return false end
    Lab.sensors[kind] = Lab.clock
    Lab.alert(kind, text)
    return true
end
function Lab.tickAlarm(dt)
    if not Lab.alarm then return end
    local step = Lab.alarmKind == "police" and 0.42 or (Lab.alarmKind == "nuke" and 0.18 or 1.08)
    Lab.lampStep = (Lab.lampStep or 0) + dt
    if Lab.lampStep < step then return end
    Lab.lampStep = 0
    Lab.lampOn = not Lab.lampOn
    local lit = Lab.lampOn
    local hot = Lab.alarmKind ~= "monster"
    local onColor, offColor = hot and C(255, 74, 52) or C(255, 34, 26), C(70, 18, 16)
    for _, lamp in ipairs(Lab.alarmLamps or {}) do
        if lamp.Parent then
            lamp.Color = lit and onColor or offColor
            lamp.Material = lit and Enum.Material.Neon or Enum.Material.Glass
            local light = lamp:FindFirstChildOfClass("PointLight")
            if light then light.Enabled = lit end
        end
    end
    for _, strip in ipairs(Lab.alarmStrips or {}) do
        if strip.Parent then strip.Color = lit and onColor or offColor end
    end
    for _, glow in ipairs(Lab.lampGlow or {}) do if glow.Parent then glow.Enabled = lit end end
    if Lab.coreLight and Lab.coreLight.Parent then Lab.coreLight.Color = lit and C(255, 92, 62) or C(109, 236, 190) end
    if Lab.siren and Lab.siren.Parent then Lab.siren.Transparency = lit and 0.05 or 0.45 end
    if Lab.monsterSeen and Lab.shieldBall and Lab.shieldBall.Parent then
        Lab.shieldBall.Transparency = lit and 0.42 or 0.58
        Lab.shieldBall.Color = lit and C(255, 96, 78) or C(138, 214, 255)
    end
    local monster = Lab.monster
    if monster and monster.model.Parent and monster.body then
        if Lab.alarmKind == "monster" then monster.body.Text = "Что-то живое за стеклом. Спрячься в бункере!"
        elseif Lab.alarmKind == "police" then monster.body.Text = "Полиция стреляет. Оно съест их — беги в ракету."
        else monster.body.Text = "Протокол «Пепел». Беги в ракету, база обречена." end
    end
end
function Lab.playSound(position, soundId, volume, speed, range, decay)
    local holder = Instance.new("Part")
    holder.Name = "LabSoundEmitter"
    holder.Anchored = true
    holder.CanCollide, holder.CanTouch, holder.CanQuery = false, false, false
    holder.Transparency = 1
    holder.Size = V(1, 1, 1)
    holder.Position = position
    holder.Parent = Lab.effectsFolder
    local sound = Instance.new("Sound")
    sound.SoundId, sound.Volume, sound.PlaybackSpeed, sound.RollOffMaxDistance = soundId, volume or 0.6, speed or 1, range or 420
    sound.RollOffMinDistance, sound.RollOffMode = 18, Enum.RollOffMode.Inverse
    sound.Parent = holder
    sound:Play()
    Debris:AddItem(holder, decay or 6)
    return sound
end
local function labRayFilter()
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Include
    params.FilterDescendantsInstances = {Lab.map}
    return params
end
function Lab.onGround(position)
    local hit = workspace:Raycast(position + V(0, 8, 0), V(0, -44, 0), labRayFilter())
    return hit and hit.Position or position + V(0, 0.5, 0)
end
function Lab.onRoof(root)
    if not root then return false end
    local hit = workspace:Raycast(root.Position + V(0, 2, 0), V(0, -180, 0), labRayFilter())
    return hit and (root.Position.Y - hit.Position.Y) > 1.6 or false
end
function Lab.classify(p)
    if not p or not p.Parent or not p.Anchored then return "core" end
    if p:GetAttribute("LabCore") or p:GetAttribute("LabAnchor") or p:GetAttribute("LabDoor") or p:GetAttribute("LabAlarmLamp") or p:GetAttribute("LabSiren") or p:GetAttribute("LabHazard") or p:GetAttribute("LabRocket") or p:GetAttribute("LabOuterShield") then return "core" end
    if horizontal(p.Position, Lab.origin) > Lab.module.monsterRadius then return "outer" end
    if p:GetAttribute("LabBreakable") then return "breakable" end
    if p:GetAttribute("LabWindow") then return "window" end
    return "core"
end
function Lab.glitch(p, color)
    if not p.Parent then return end
    local anchored, collide, transparency, tint = p.Anchored, p.CanCollide, p.Transparency, p.Color
    p.Anchored = false
    pcall(function() p:SetNetworkOwner(nil) end)
    p.AssemblyLinearVelocity = V(rng:NextNumber(-6, 6), rng:NextNumber(1.5, 5), rng:NextNumber(-6, 6))
    p.AssemblyAngularVelocity = V(rng:NextNumber(-1.2, 1.2), rng:NextNumber(-1.2, 1.2), rng:NextNumber(-1.2, 1.2))
    p.CanCollide = false
    TweenService:Create(p, TweenInfo.new(0.35), {Transparency = 1}):Play()
    if color then p.Color = color end
    task.delay(0.7, function()
        if not p.Parent then return end
        p:ClearAllChildren()
        p.AssemblyLinearVelocity, p.AssemblyAngularVelocity = V(0, 0, 0), V(0, 0, 0)
        p.Anchored, p.CanCollide, p.Transparency, p.Color = anchored, collide, transparency, tint
    end)
end
function Lab.impact(position, color)
    local size = rng:NextNumber(0.16, 0.6)
    local mark = Lab.part(Lab.effectsFolder, "WindowCrack", V(size, size, size), CFrame.new(position + V(0, rng:NextNumber(-1, 1), 0)), color or C(224, 238, 255), Enum.Material.Neon)
    mark.Shape = Enum.PartType.Ball
    mark.Transparency = 0.45
    TweenService:Create(mark, TweenInfo.new(0.9), {Transparency = 1}):Play()
    Debris:AddItem(mark, 1)
end
function Lab.sparks(position, count, color)
    for _ = 1, count or 10 do
        local spark = Lab.part(Lab.effectsFolder, "Spark", V(0.16, 0.16, 0.16), CFrame.new(position), color or C(255, 158, 96), Enum.Material.Neon)
        spark.Anchored = false
        pcall(function() spark:SetNetworkOwner(nil) end)
        spark.AssemblyLinearVelocity = V(rng:NextNumber(-22, 22), rng:NextNumber(6, 25), rng:NextNumber(-22, 22))
        Debris:AddItem(spark, 1.3)
    end
end
function Lab.shake(position, magnitude, duration)
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "laboratory" then
            local _, _, root = characterParts(player)
            if root then
                local distance = math.min((root.Position - position).Magnitude, Lab.module.safeRadius)
                local strength = math.clamp(magnitude * (1 - distance / Lab.module.safeRadius), 0, 0.9)
                if strength > 0.04 then
                    player:SetAttribute("BlueShake", math.max(strength, player:GetAttribute("BlueShake") or 0))
                    player:SetAttribute("BlueShakeUntil", os.clock() + (duration or 0.4))
                end
            end
        end
    end
end
function Lab.setCombo(enabled)
    Lab.comboActive = enabled and true or false
    if not enabled then Lab.comboState = nil; return end
    Lab.comboState = {started = Lab.clock, bars = {}, hud = {at = -10, value = ""}}
    for _ = 1, 4 do
        local bar = Lab.part(Lab.effectsFolder, "ComboBar", V(0.14, 64, 14), CFrame.new(Lab.origin + V(0, 76, 0)), C(255, 38, 26), Enum.Material.Neon)
        bar.Transparency = 0.72
        table.insert(Lab.comboState.bars, bar)
    end
    Lab.playSound(Lab.origin + V(0, 24, 0), "rbxassetid://6446539151", 0.5, 1, 520, 9)
end
function Lab.band(nx, nz)
    local top, near = 98, math.huge
    for _, bar in ipairs(Lab.comboState and Lab.comboState.bars or {}) do
        if bar.Parent then
            local point = bar.CFrame:PointToObjectSpace(V(Lab.origin.X + nx, Lab.origin.Y + 4, Lab.origin.Z + nz))
            local distance = math.abs(point.Z)
            if distance < near then near, top = distance, point.Y end
        end
    end
    return top, near
end
function Lab.updateCombo()
    local combo = Lab.comboState
    if not combo then return end
    local heading = math.sin(combo.started * 0.42) * 0.7 + math.sin(combo.started * 0.17) * 0.5
    local nx, nz = math.sin(heading), math.cos(heading)
    local cx, cz = nx * 16, nz * 16
    for index, bar in ipairs(combo.bars) do
        if bar.Parent then
            local offset = V(cx, 0, cz) + V(-nz, 0, nx) * ((index - 2.5) * 21) + V(0, 78, 0)
            bar.CFrame = CFrame.lookAt(Lab.origin + offset, Lab.origin + V(cx, 0, cz) + V(0, 78, 0))
        end
    end
    local height, depth = Lab.band(0, 0)
    local zone = depth < 5.5 and "на линии огня!" or (depth < 30 and "зона обстрела кольца" or "вне обстрела")
    if Lab.clock - combo.hud.at > 0.4 then
        combo.hud = {at = Lab.clock, value = string.format("ПОЛИЦИЯ | %s | щит %d%%", zone, math.floor((Lab.shield or 0) * 100))}
        for _, player in ipairs(Players:GetPlayers()) do
            if player:GetAttribute("BlueMode") == "laboratory" then refreshHUD(player) end
        end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "laboratory" then
            local _, humanoid, root = characterParts(player)
            if root and humanoid and not Lab.isSafe(root.Position) and math.abs(root.Position.Y - Lab.origin.Y) < 12 then
                if depth < 4.5 then
                    humanoid.Health = math.max(0, humanoid.Health - 28)
                    Lab.shake(root.Position, 0.35, 0.3)
                elseif depth < 15 then
                    humanoid.Health = math.max(0, humanoid.Health - 6)
                end
            end
        end
    end
end
function Lab.isSafe(position)
    if Lab.rocket then return (position - Lab.rocket.origin).Magnitude < 26 end
    return Lab.spawn ~= nil and horizontal(position, Lab.spawn.Position) < 18
end
function Lab.buildMonster(position)
    local monster = Lab.actor("Object13", position, true)
    -- ── объект неуязвим для полиции, но HP конечное, чтобы HUD и пакет не показывали inf ──
    monster.invulnerable = true
    monster.hp = math.max(1, tonumber(Lab.health) or (CONFIG.lab.monsterHealth or 560))
    Lab.health = monster.hp
    monster.model:SetAttribute("Health", monster.hp)
    if monster.heading then monster.heading.Text = "ОБЪЕКТ-13 / НЕУЯЗВИМ" end
    if monster.body then monster.body.Text = "Что-то живое за стеклом. Спрячься в бункере!" end
    return monster
end
function Lab.activateShelter(player, humanoid, root, profile)
    player:SetAttribute("BlueSheltered", true)
    player:SetAttribute("BlueShelterUntil", Lab.clock + 8)
    local target = Lab.spawn.Position + V(rng:NextNumber(-3, 3), 3.2, rng:NextNumber(-2, 2))
    local character = player.Character
    if character then character:PivotTo(CFrame.lookAt(target, Lab.origin + V(-40, 3, 40))) end
    local mask = Instance.new("Folder")
    mask.Name = "LabProtectionMask"
    mask:SetAttribute("BlueEquipment", true)
    mask.Parent = character
    Lab.notice("[ПРОТОКОЛ 7] " .. player.DisplayName .. " надел маску. Монстр теряет цель и уходит к стеклу.")
    if profile then Progress.notice(profile, "Маска надета. 8 секунд монстр тебя не видит.") end
    refreshHUD(player, true)
end
function Lab.recoverShelter(player)
    player:SetAttribute("BlueSheltered", nil)
    player:SetAttribute("BlueShelterUntil", nil)
    local character = player.Character
    local mask = character and character:FindFirstChild("LabProtectionMask")
    if mask then mask:Destroy() end
end
function Lab.windowPoint(player)
    local candidates = {}
    for _, p in ipairs(Lab.windows or {}) do
        if p.Parent and p:GetAttribute("LabWindow") then table.insert(candidates, p) end
    end
    if #candidates == 0 then return Lab.origin + V(0, 4, 30) end
    local chosen = candidates[rng:NextInteger(1, #candidates)]
    if player then
        local _, _, root = characterParts(player)
        if root then
            local best, bestDistance = chosen, math.huge
            for _, p in ipairs(candidates) do
                local distance = (p.Position - root.Position).Magnitude
                if distance < bestDistance then best, bestDistance = p, distance end
            end
            chosen = best
        end
    end
    local normal = chosen.Position - Lab.origin
    normal = V(normal.X, 0, normal.Z)
    normal = normal.Magnitude > 0.1 and normal.Unit or V(0, 0, 1)
    return chosen.Position + normal * 5.5
end
function Lab.updateThreats()
    if Lab.state ~= "monster" or not Lab.laboratory then return end
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "laboratory" and player:GetAttribute("BlueSheltered") and Lab.clock > (player:GetAttribute("BlueShelterUntil") or 0) then Lab.recoverShelter(player) end
    end
    if Lab.rocket then Lab.updateRocket() end
    local monster = Lab.monster
    if not monster then
        local at = Lab.origin + V(math.sin(Lab.clock * 0.33) * (Lab.module.monsterRadius - 4), 4, 16 + math.cos(Lab.clock * 0.41) * (Lab.module.monsterRadius - 4))
        monster = Lab.buildMonster(at)
        Lab.monster = monster
        Lab.sensor("monster", "Сенсоры поймали шорох за периметром. Мониторы показывают силуэт у стекла.", 0, false)
    end
    if not monster.model.Parent then Lab.monster = nil; return end
    local watched = false
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "laboratory" then
            local _, humanoid, root = characterParts(player)
            if root and humanoid and math.abs(root.Position.Y - Lab.origin.Y) < 26 and horizontal(root.Position, Lab.origin) < 190 then watched = true end
        end
    end
    local origin = Lab.origin + V(0, 4, 6)
    local away = V(monster.position.X - origin.X, monster.position.Y - origin.Y, monster.position.Z - origin.Z)
    local dir = away.Magnitude > 0.1 and away.Unit or V(0, 0, 1)
    if Lab.clock >= (monster.nextSmash or 0) then
        monster.nextSmash = Lab.clock + (rng:NextNumber(Lab.module.smashMin, Lab.module.smashMax))
        monster.facing = dir
        Lab.shake(monster.position, 0.5, 0.45)
        Lab.playSound(monster.position, "rbxassetid://6446539151", 0.4, 0.92, 320, 2)
        if rng:NextNumber() < 0.5 then
            local texts = {
                "Внешнее ограждение не поддаётся. Монстр бьёт по бетону внешнего кольца.",
                "Ограждение держит. Комплекс не пробить, пока стоит внешний барьер.",
                "Удар отскочил от брони. Лаборатории ничего не будет."
            }
            Lab.sensor("barrier", texts[rng:NextInteger(1, #texts)], 3, false)
        else
            local nearest = nil
            for _, p in ipairs(Lab.windows or {}) do
                if p.Parent and (not nearest or (p.Position - monster.position).Magnitude < (nearest.Position - monster.position).Magnitude) then nearest = p end
            end
            if nearest then Lab.impact(nearest.Position + V(rng:NextNumber(-2, 2), rng:NextNumber(-2, 2), rng:NextNumber(-2, 2)), C(255, 116, 96)) end
            Lab.sparks(monster.position + V(0, 7, 0), 6, C(255, 190, 120))
            Lab.sensor("window", "Монстр стучит в окно. Стекло трещит, но не ломается.", 4, false)
        end
    end
    local target, best = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "laboratory" and not player:GetAttribute("BlueSheltered") and not player:GetAttribute("BlueInCapsule") then
            local _, humanoid, root = characterParts(player)
            if root and humanoid and not Lab.isSafe(root.Position) then
                local distance = (root.Position - monster.position).Magnitude
                if distance < best then
                    target, best = {player = player, humanoid = humanoid, root = root, position = root.Position, kind = "player"}, distance
                end
            end
        end
    end
    for _, officer in ipairs(Lab.officers or {}) do
        if officer.hp > 0 and officer.model.Parent then
            local distance = (officer.position - monster.position).Magnitude
            if distance < best then
                target, best = {position = officer.position, kind = "officer", officer = officer}, distance
            end
        end
    end
    if not Lab.monsterSeen and not Lab.rocket then
        for _, player in ipairs(Players:GetPlayers()) do
            if player:GetAttribute("BlueMode") == "laboratory" then
                local _, humanoid, root = characterParts(player)
                if root and humanoid and not Lab.isSafe(root.Position) and not player:GetAttribute("BlueInCapsule") and horizontal(root.Position, Lab.origin) > Lab.module.monsterRadius + 6 then
                    Lab.monsterSeen = true
                    Lab.alert("monster", "Игрок вышел за периметр. Объект-13 увидел силуэт у стекла.")
                    Lab.setCombo(true)
                end
            end
        end
    end
    if Lab.clock - (Lab.monsterVisitAt or -10) > 10 then
        Lab.monsterVisitAt = Lab.clock
        local nearest, nearestDistance = nil, math.huge
        for _, player in ipairs(Players:GetPlayers()) do
            if player:GetAttribute("BlueMode") == "laboratory" then
                local _, humanoid, root = characterParts(player)
                if root and humanoid then
                    local distance = (root.Position - monster.position).Magnitude
                    if distance < nearestDistance then nearest, nearestDistance = player, distance end
                end
            end
        end
        Lab.windowVisits = (Lab.windowVisits or 0) + 1
        monster.wander = nearest and Lab.windowPoint(nearest) or Lab.windowPoint(nil)
        monster.windowVisit = true
        task.delay(1.15, function()
            if Lab.state ~= "monster" or not monster.model.Parent then return end
            for _, p in ipairs(Lab.windows or {}) do
                if p.Parent and p:GetAttribute("LabWindow") and horizontal(p.Position, monster.position) < 11 then
                    Lab.impact(p.Position + V(rng:NextNumber(-1.6, 1.6), rng:NextNumber(-1.4, 1.4), rng:NextNumber(-1.6, 1.6)), C(255, 116, 96))
                end
            end
            Lab.playSound(monster.position, "rbxassetid://6446539151", 0.42, 0.96, 300, 2)
            Lab.shake(monster.position, 0.22, 0.3)
            local messages = {"Монстр стучит в окно. Стекло трещит, но не ломается.", "В окно стучат снаружи. Надень маску и беги в бункер!", "Стекло в оранжевых трещинах, но комплекс не сдаётся."}
            Lab.sensor("window", messages[rng:NextInteger(1, #messages)], 4, false)
        end)
    end
    if monster.windowVisit and target and target.kind == "player" then
        local inside = math.abs(target.position.X - Lab.origin.X) < 48 and math.abs(target.position.Z - Lab.origin.Z) < 62
        if not inside then
            if Lab.onRoof(target.root) then
                Progress.notice(Progress.profiles[target.player], "Монстр не достаёт до крыши. Спустись, надень маску и спрячься в бункере.")
            elseif Lab.clock >= (monster.nextAttack or 0) then
                monster.nextAttack = Lab.clock + 1.2
                target.player:SetAttribute("BlueShake", 0.4)
                target.player:SetAttribute("BlueShakeUntil", os.clock() + 0.4)
                Progress.notice(Progress.profiles[target.player], "Монстр дотянулся до окна и задел тебя. Маска в бункере — вход рядом с капсулами.")
            end
        end
    end
    local goal
    if Lab.rocket then goal = Lab.rocket.origin + V(-6, 0, 16)
    elseif target then goal = target.position
    elseif watched then goal = Lab.windowPoint(nil)
    else
        monster.orbitAngle = (monster.orbitAngle or 0) + 0.03
        goal = Lab.origin + V(math.cos(monster.orbitAngle) * (Lab.module.monsterRadius - 2), 4, 6 + math.sin(monster.orbitAngle) * (Lab.module.monsterRadius - 2))
    end
    local delta = V(goal.X - monster.position.X, 0, goal.Z - monster.position.Z)
    local speed = Lab.rocket and 24 or (target and 15 or 9.5)
    if delta.Magnitude > 0.5 then
        monster.facing = delta.Unit
        monster.position = monster.position + delta.Unit * math.min(speed * 0.1, delta.Magnitude)
    end
    -- Комплекс неуязвим: Объект-13 остаётся снаружи стеклянного купола, сколько бы ни злился.
    local fromCenter = monster.position - Lab.origin
    local flat = V(fromCenter.X, 0, fromCenter.Z)
    local limit = Lab.module.monsterRadius
    if flat.Magnitude < limit then
        local outward = flat.Magnitude > 0.1 and flat.Unit or V(0, 0, 1)
        monster.position = Lab.origin + V(outward.X * limit, 4, outward.Z * limit)
    end
    Lab.pose(monster, delta.Magnitude > 2)
end
function Lab.updateRocket()
    local rocket = Lab.rocket
    if not rocket or rocket.state ~= "launch" then return end
    local elapsed = Lab.clock - (rocket.launchAt or Lab.clock)
    local height
    if elapsed < 1.4 then height = elapsed * 7
    else
        local t = elapsed - 1.4
        height = 9.8 + t * 34 + t * t * Lab.module.rocketSpeed
    end
    if rocket.model.Parent then
        rocket.model:PivotTo(CFrame.lookAt(rocket.origin + V(math.sin(elapsed * 0.7) * 1.5, height, math.cos(elapsed * 0.5) * 1.5), rocket.origin + V(0, height + 85, -3)))
    end
    for player in pairs(Lab.escapePlayers or {}) do
        if player.Parent == Players and player.Character then
            player.Character:PivotTo(CFrame.new(rocket.origin + V(0, height + 4, 0)))
        end
    end
    if elapsed > 1.2 then
        for _ = 1, 3 do
            local flame = Lab.part(Lab.effectsFolder, "RocketFlame", V(5, 5, 5), CFrame.new(rocket.origin + V(rng:NextNumber(-2, 2), height + rng:NextNumber(-6, 6), rng:NextNumber(-2, 2))), C(255, 166, 76), Enum.Material.Neon)
            flame.Shape = Enum.PartType.Ball
            flame.Transparency = 0.35
            TweenService:Create(flame, TweenInfo.new(0.6), {Transparency = 1, Size = V(13, 13, 13)}):Play()
            Debris:AddItem(flame, 0.7)
        end
    end
    if elapsed > 2.6 and not rocket.dropped then
        rocket.dropped = true
        for player in pairs(Lab.escapePlayers or {}) do
            if player.Parent == Players then
                player:SetAttribute("BlueLaunchRocket", true)
                player:SetAttribute("BlueLaunch", elapsed)
                local profile = Progress.profiles[player]
                if profile then Progress.notice(profile, "Ракета отделилась от комплекса. База остаётся позади.") end
            end
        end
        Lab.dropNuke()
    end
    if rocket.dropped and Lab.nuke and Lab.nuke.state == "falling" then
        local progress = math.clamp((Lab.clock - (Lab.nuke.dropped or Lab.clock)) / 7, 0, 1)
        for player in pairs(Lab.escapePlayers or {}) do
            if player.Parent == Players then
                player:SetAttribute("BlueNukeProgress", progress)
                player:SetAttribute("BlueLaunch", elapsed)
                refreshHUD(player)
            end
        end
    end
    if elapsed > 3.1 and not rocket.spaceSent then
        rocket.spaceSent = true
        local saved = {}
        for player in pairs(Lab.escapePlayers or {}) do table.insert(saved, player) end
        for _, player in ipairs(saved) do
            if player.Parent == Players then
                local profile = Progress.profiles[player]
                if profile and profile.ready and not profile.closing then Progress.reward(profile, 80, 65); Progress.notice(profile, "Спасение ракетой: +80 монет, +65 XP.") end
            end
        end
        Lab.endAll()
        for _, player in ipairs(saved) do
            if player.Parent == Players then
                player:SetAttribute("BlueLaunchRocket", nil)
                player:SetAttribute("BlueNukeProgress", nil)
                player:SetAttribute("BlueMode", "classic")
                player:SetAttribute("BlueInCapsule", false)
                player:SetAttribute("BlueFlightName", nil)
                player.RespawnLocation = spawn
                player:LoadCharacter()
            end
        end
    end
end
function Lab.boardRocket(player)
    if not Lab.rocket or not Lab.escapePlayers then return end
    if Lab.escapePlayers[player] then return end
    Lab.escapePlayers[player] = true
    player:SetAttribute("BlueLaunchRocket", true)
    player:SetAttribute("BlueLaunch", math.max(0, Lab.clock - (Lab.rocket.launchAt or Lab.clock)))
    player:SetAttribute("BlueMode", "space")
    player:SetAttribute("BlueInCapsule", true)
    player:SetAttribute("BlueFlightName", "Ракета спасения")
    local character = player.Character
    if character then character:PivotTo(CFrame.new(Lab.rocket.origin + V(0, 4, 0))) end
    local profile = Progress.profiles[player]
    if profile then Progress.notice(profile, "Ты в ракете. Старт через " .. math.max(1, math.ceil(Lab.module.rocketDelay - (Lab.clock - (Lab.rocket.createdAt or Lab.clock)))) .. " сек.") end
    refreshHUD(player, true)
end
function Lab.launchRocket()
    local rocket = Lab.rocket
    if not rocket or rocket.state ~= "ready" then return end
    rocket.state, rocket.launchAt = "launch", Lab.clock
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "laboratory" then Lab.boardRocket(player) end
    end
    Lab.playSound(rocket.origin, "rbxassetid://138186576", 0.8, 0.7, 700, 9)
    Lab.shake(rocket.origin, 0.5, 6)
end
function Lab.dropNuke()
    local nuke = Lab.nuke
    if not nuke or nuke.state ~= "falling" then return end
    Lab.playSound(Lab.origin + V(0, 40, 0), "rbxassetid://9119781408", 1, 1, 1400, 12)
end
function Lab.nukeStep(dt)
    local nuke = Lab.nuke
    if not nuke or nuke.state ~= "falling" then return end
    local progress = math.clamp((Lab.clock - (nuke.dropped or Lab.clock)) / 7, 0, 1)
    if nuke.model.Parent then
        local fall = 2600 * (1 - progress) * (1 - progress)
        nuke.model:PivotTo(CFrame.new(Lab.origin + V(math.sin(progress * 9) * 12, 340 + fall, math.cos(progress * 7) * 12)) * CFrame.Angles(math.rad(14), 0, 0))
    end
    if nuke.beacon.Parent then nuke.beacon.Transparency = 0.45 + math.abs(math.sin(Lab.clock * 3)) * 0.4 end
    local body = nuke.model.PrimaryPart
    if body and body.Parent then
        local light = body:FindFirstChildOfClass("PointLight")
        if not light then light = Instance.new("PointLight"); light.Color, light.Brightness, light.Range = C(255, 88, 62), 4, 60; light.Parent = body end
    end
    if progress >= 1 then Lab.detonateNuke() end
end
function Lab.scorch(p)
    if not p.Parent then return end
    p.Anchored = false
    pcall(function() p:SetNetworkOwner(nil) end)
    p.AssemblyLinearVelocity = V(rng:NextNumber(-60, 60), rng:NextNumber(10, 70), rng:NextNumber(-60, 60))
    p.AssemblyAngularVelocity = V(rng:NextNumber(-8, 8), rng:NextNumber(-8, 8), rng:NextNumber(-8, 8))
    p.Color = C(26, 22, 20)
    p.Material = Enum.Material.CorrodedMetal
    p.CanCollide, p.CanTouch, p.CanQuery = false, false, false
    TweenService:Create(p, TweenInfo.new(2.6), {Transparency = 1}):Play()
    Debris:AddItem(p, 9)
end
function Lab.smoke(position, count)
    for _ = 1, count or 4 do
        local puff = Lab.part(Lab.effectsFolder, "Smoke", V(rng:NextNumber(3, 6), rng:NextNumber(3, 6), rng:NextNumber(3, 6)), CFrame.new(position + V(rng:NextNumber(-5, 5), rng:NextNumber(0, 4), rng:NextNumber(-5, 5))), C(64, 64, 66))
        puff.Shape = Enum.PartType.Ball
        puff.Transparency = 0.45
        TweenService:Create(puff, TweenInfo.new(1.6), {Size = puff.Size + V(9, 9, 9), Transparency = 1}):Play()
        Debris:AddItem(puff, 1.7)
    end
end
function Lab.telegraph(points)
    local overlay = Instance.new("Folder")
    overlay.Name = "NukeTelegraph"
    overlay.Parent = Lab.effectsFolder
    for _ = 1, 320 do
        local dot = Instance.new("Part")
        dot.Name, dot.Anchored, dot.CanCollide, dot.CanTouch, dot.CanQuery = "NukeDot", true, false, false, false
        dot.Size, dot.Material, dot.Color, dot.Transparency = V(7.4, 0.22, 7.4), Enum.Material.Neon, C(255, 62, 38), 0.25
        dot.Parent = overlay
        Debris:AddItem(dot, 10)
        table.insert(points, dot.CFrame)
    end
    task.spawn(function()
        for i = 0, 15 do
            local on = i % 2 == 0
            for _, dot in ipairs(overlay:GetChildren()) do
                if dot:IsA("BasePart") then
                    dot.Transparency = on and 0.12 or 0.72
                    dot.Color = on and C(255, 84, 52) or C(255, 216, 92)
                end
            end
            task.wait(0.2)
        end
    end)
end
function Lab.detonateNuke()
    if Lab.nukeDetonated then return end
    Lab.nukeDetonated = true
    if Lab.nuke then Lab.nuke.state = "done" end
    Lab.nukeAt = Lab.clock
    Lab.shake(Lab.origin, 1.2, 9)
    Lab.playSound(Lab.origin, "rbxassetid://138186576", 1, 0.5, 2200, 12)
    for _ = 1, 16 do
        local fire = Lab.part(Lab.effectsFolder, "NukeFire", V(34, 34, 34), CFrame.new(Lab.origin + V(rng:NextNumber(-60, 60), rng:NextNumber(6, 24), rng:NextNumber(-60, 60))), rng:NextNumber() < 0.5 and C(255, 156, 62) or C(255, 214, 124), Enum.Material.Neon)
        fire.Shape = Enum.PartType.Ball
        fire.Transparency = 0.12
        Debris:AddItem(fire, 6.5)
    end
    local ring = Lab.part(Lab.effectsFolder, "NukeRing", V(2, 2, 2), CFrame.new(Lab.origin + V(0, 3, 0)), C(255, 214, 150), Enum.Material.Neon)
    ring.Shape = Enum.PartType.Cylinder
    ring.CFrame = CFrame.new(Lab.origin + V(0, 3, 0)) * CFrame.Angles(0, 0, math.pi / 2)
    TweenService:Create(ring, TweenInfo.new(2.6), {Size = V(2, Lab.module.blastRadius * 2, Lab.module.blastRadius * 2), Transparency = 1}):Play()
    local light = Instance.new("PointLight")
    light.Color, light.Brightness, light.Range = C(255, 192, 116), 6, 240
    light.Parent = ring
    Debris:AddItem(ring, 3)
    for _, p in ipairs(Lab.outer or {}) do if p.Parent then Lab.scorch(p) end end
    for _, p in ipairs(Lab.breakables or {}) do if p.Parent then Lab.scorch(p) end end
    local monster = Lab.monster
    if monster then
        Lab.monster = nil
        if monster.model.Parent then
            for _, p in ipairs(monster.model:GetDescendants()) do
                if p:IsA("BasePart") then TweenService:Create(p, TweenInfo.new(1.2), {Transparency = 1}):Play() end
            end
            Debris:AddItem(monster.model, 1.4)
        end
    end
    Lab.shield, Lab.hull = 0, 0
    Lab.setCombo(false)
    Lab.alarmLevel, Lab.alarm = 0, nil
    Lab.laboratory = false
    Lab.notice("ЯДЕРНЫЙ УДАР. Комплекс уничтожен, монстр испарился. Синяя кнопка восстановит лабораторию.")
    task.delay(0.4, function()
        local pile = Lab.part(Lab.effectsFolder, "MushroomCloud", V(46, 46, 46), CFrame.new(Lab.origin + V(0, 24, 0)), C(255, 196, 138), Enum.Material.Neon)
        pile.Shape = Enum.PartType.Ball
        pile.Transparency = 0.3
        TweenService:Create(pile, TweenInfo.new(1.8), {Size = V(210, 210, 210), Transparency = 0.82}):Play()
        Debris:AddItem(pile, 2.2)
    end)
    task.delay(0.8, function()
        local smoke = Lab.part(Lab.effectsFolder, "NukeSmoke", V(160, 60, 160), CFrame.new(Lab.origin + V(0, 12, 0)), C(68, 66, 66), Enum.Material.Concrete)
        smoke.Shape = Enum.PartType.Ball
        smoke.Transparency = 0.55
        Debris:AddItem(smoke, 9)
    end)
    task.delay(1.2, function()
        for _, lamp in ipairs(Lab.alarmLamps or {}) do
            if lamp.Parent then
                lamp.Material = Enum.Material.Glass
                lamp.Color = C(40, 40, 40)
                local light = lamp:FindFirstChildOfClass("PointLight")
                if light then light.Enabled = false end
            end
        end
        if Lab.siren and Lab.siren.Parent then Lab.siren.Transparency = 1 end
    end)
end
function Lab.endAll()
    Lab.state, Lab.policeState = "secured", "secured"
    Lab.monster, Lab.cars, Lab.officers, Lab.shield = nil, {}, {}, 0
    Lab.setCombo(false)
    Lab.alarm, Lab.alarmLevel, Lab.rocket, Lab.escapePlayers = nil, 0, nil, {}
    if not Lab.nuke or Lab.nuke.state ~= "falling" then Lab.nuke = nil end
    Lab.needsReset = true
    for _, player in ipairs(Players:GetPlayers()) do
        player:SetAttribute("BlueSheltered", nil)
        player:SetAttribute("BlueShelterUntil", nil)
    end
    Lab.renderPanels()
end
function Lab.car(index, route)
    local model = Instance.new("Model")
    model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
    model.Name = "PoliceCar_" .. index
    model.Parent = Lab.actorsFolder
    local point = Lab.origin + V(route == "outer" and -18 or (index == 1 and -15 or 15), 0, 168)
    local root = Lab.part(model, "VehicleRoot", V(8, 2.7, 14), CFrame.new(point + V(0, 2, 0)), C(228, 233, 232), Enum.Material.Metal)
    model.PrimaryPart = root
    Lab.part(model, "PoliceStripe", V(8.1, 0.9, 14.1), CFrame.new(point + V(0, 2.1, 0)), C(49, 88, 151), Enum.Material.Metal)
    Lab.part(model, "Cabin", V(7, 2.9, 7), CFrame.new(point + V(0, 4.5, -0.6)), C(98, 154, 179), Enum.Material.Glass).Transparency = 0.3
    Lab.part(model, "Roof", V(7.3, 0.3, 7.4), CFrame.new(point + V(0, 6.1, -0.6)), C(218, 227, 230), Enum.Material.Metal)
    local blue = Lab.part(model, "BlueSiren", V(2, 0.6, 1), CFrame.new(point + V(-1.4, 6.6, -0.5)), C(82, 155, 255), Enum.Material.Neon)
    local red = Lab.part(model, "RedSiren", V(2, 0.6, 1), CFrame.new(point + V(1.4, 6.6, -0.5)), C(243, 93, 78), Enum.Material.Neon)
    local headlamp = Instance.new("SpotLight")
    headlamp.Name, headlamp.Face, headlamp.Brightness, headlamp.Range, headlamp.Angle, headlamp.Color = "Headlamp", Enum.NormalId.Front, 3, 90, 70, C(255, 246, 214)
    headlamp.Parent = root
    for _, x in ipairs({-4.1, 4.1}) do
        for _, z in ipairs({-4.5, 4.5}) do
            local wheel = Lab.part(model, "Wheel", V(1.1, 3.1, 3.1), CFrame.new(point + V(x, 1.4, z)), C(36, 45, 55))
            wheel.Shape = Enum.PartType.Cylinder
        end
    end
    local target = Lab.origin + V(route == "outer" and -28 or (index == 1 and -16 or 16), 2, 52)
    return {model = model, root = root, index = index, position = point + V(0, 2, 0), target = target, blue = blue, red = red, arrived = false, route = route or "inner"}
end
function Lab.dispatchPolice()
    if Lab.policeState ~= "none" or not Lab.monster or Lab.state ~= "monster" then return end
    Lab.policeState, Lab.policeDispatchAt = "dispatched", Lab.clock
    Lab.alarmLevel = math.max(Lab.alarmLevel or 0, 3)
    Lab.alarm = {kind = "police", text = "Полиция вызвана. Ехать 7 секунд.", at = Lab.clock}
    Lab.notice("[ТРЕВОГА 3] Полиция вызвана. Три машины выехали к лаборатории.")
    Lab.playSound(Lab.origin + V(0, 0, 168), "rbxassetid://131961136", 0.85, 1, 900, 12)
    Lab.renderPanels()
end
function Lab.updatePolice(dt)
    if Lab.policeState == "dispatched" and Lab.clock - (Lab.policeDispatchAt or 0) >= 7 then
        Lab.policeState = "driving"
        Lab.cars = {Lab.car(1, "inner"), Lab.car(2, "inner"), Lab.car(3, "outer")}
        Lab.playSound(Lab.origin + V(0, 0, 120), "rbxassetid://131961136", 0.8, 1, 800, 8)
    end
    local arrived = 0
    for _, car in ipairs(Lab.cars or {}) do
        if car.model.Parent then
            local delta = car.target - car.position
            if not car.arrived then
                if delta.Magnitude > 0.05 then car.position = car.position + delta.Unit * math.min(delta.Magnitude, 26 * dt) end
                if (car.target - car.position).Magnitude < 1.2 then car.arrived = true end
            end
            local facing = car.target - car.position
            car.model:PivotTo(CFrame.lookAt(car.position, car.position + (facing.Magnitude > 0.5 and facing.Unit or V(0, 0, -1))))
            car.blue.Transparency = math.floor(Lab.clock * 2) % 2 == 0 and 0 or 0.65
            car.red.Transparency = math.floor(Lab.clock * 2) % 2 == 0 and 0.65 or 0
            if car.arrived then arrived = arrived + 1 end
        end
    end
    if Lab.policeState == "driving" and Lab.cars and #Lab.cars > 0 and arrived >= #Lab.cars then
        Lab.policeState = "fighting"
        for i = 1, 6 do
            local side = i % 2 == 0 and 1 or -1
            Lab.officers[i] = Lab.actor("PoliceOfficer_" .. i, Lab.origin + V(side * (10 + (i % 3) * 11), 0.5, 42 - (i % 3) * 4), false)
        end
        Lab.notice("[ПОЛИЦИЯ] Патруль на месте. Офицеры открыли огонь по монстру.")
        Lab.sensor("police", "Полиция прибыла и стреляет. Монстр пока не обращает на них внимания.", 0, false)
    end
    local monster = Lab.monster
    if Lab.policeState ~= "fighting" or not monster or not monster.model.Parent then return end
    local alive = 0
    for i, officer in ipairs(Lab.officers) do
        if officer.hp > 0 and officer.model.Parent then
            alive = alive + 1
            local delta = V(monster.position.X - officer.position.X, 0, monster.position.Z - officer.position.Z)
            local distance = delta.Magnitude
            if distance > 16 then
                officer.facing = delta.Unit
                officer.position = officer.position + delta.Unit * math.min(9.4 * dt, distance - 16)
            elseif distance > 0.1 then officer.facing = delta.Unit end
            Lab.pose(officer, distance > 16)
            if Lab.clock >= (officer.nextShot or 0) then
                officer.nextShot = Lab.clock + 0.62 + (i % 2) * 0.09
                local from = officer.position + V(0, 4.5, 0)
                local target = monster.position + V(0, 8, 0)
                local params = RaycastParams.new()
                params.FilterType = Enum.RaycastFilterType.Include
                params.FilterDescendantsInstances = {Lab.map.Structures}
                local hit = workspace:Raycast(from, target - from, params)
                local endpoint = hit and hit.Position or target
                local length = (endpoint - from).Magnitude
                if length > 0.1 then
                    local beam = Lab.part(Lab.effectsFolder, "PolicePulse", V(0.16, 0.16, length), CFrame.lookAt((from + endpoint) / 2, endpoint), C(150, 214, 255), Enum.Material.Neon)
                    Debris:AddItem(beam, 0.16)
                end
                if not hit then Lab.hitMonster(17) end
            end
        end
    end
    for i, officer in ipairs(Lab.officers) do
        if officer.hp > 0 and officer.model.Parent and (monster.position - officer.position).Magnitude < 12 then
            officer.hp = 0
            for _, p in ipairs(officer.model:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.Anchored = false
                    p.CanCollide = false
                    local direction = p.Position - monster.position
                    p.AssemblyLinearVelocity = (direction.Magnitude > 0.1 and direction.Unit or V(0, 1, 0)) * 24 + V(0, 16, 0)
                end
            end
            Debris:AddItem(officer.model, 3)
            local chomp = Lab.part(Lab.effectsFolder, "MonsterChomp", V(6, 6, 6), CFrame.new(officer.position + V(0, 5, 0)), C(255, 82, 64), Enum.Material.Neon)
            chomp.Shape = Enum.PartType.Ball
            chomp.Transparency = 0.3
            TweenService:Create(chomp, TweenInfo.new(0.5), {Size = V(16, 16, 16), Transparency = 1}):Play()
            Debris:AddItem(chomp, 0.6)
            Lab.notice("[МОНСТР] Объект-13 съел полицейского. Офицеры в панике.")
            Lab.sensor("monster", "Монстр ест полицию. Ограждение комплекса держится, а вот нервы — нет.", 2, false)
        end
    end
    if #Lab.officers > 0 and alive == 0 then
        Lab.policeState = "defeated"
        Lab.officers = {}
        Lab.notice("[ПОЛИЦИЯ] Монстр съел весь патруль. Больше никто не приедет — жми ядерную кнопку и беги к ракете.")
        Lab.sensor("police", "Полиция уничтожена. Монстр сыт, но лаборатория всё ещё стоит. Время ядерной кнопки.", 0, true)
        Lab.renderPanels()
    end
end
function Lab.renderPanels()
    if Lab.policePrompt and Lab.policePrompt.Parent then
        local police = Lab.policeState == "none" and "Вызвать полицию" or (Lab.policeState == "fighting" and "Полиция ведёт бой" or (Lab.policeState == "defeated" and "Полиция уничтожена" or "Полиция вызвана"))
        if Lab.policePrompt.ActionText ~= police then Lab.policePrompt.ActionText = police end
        Lab.policePrompt.Enabled = Lab.state == "monster" and Lab.policeState ~= "defeated"
    end
    if Lab.nukePrompt and Lab.nukePrompt.Parent then
        local nuke = Lab.rocket and "Протокол «Пепел» запущен" or "ЯДЕРНАЯ БОМБА / РАКЕТА СПАСЕНИЯ"
        if Lab.nukePrompt.ActionText ~= nuke then Lab.nukePrompt.ActionText = nuke end
        Lab.nukePrompt.Enabled = Lab.state == "monster" and not Lab.rocket
    end
end
function Lab.callPolice(player, profile)
    if Lab.state ~= "monster" or not Lab.monster then Progress.notice(profile, "Полиция приедет только после появления монстра. Сначала нажми красную кнопку."); return end
    if Lab.policeState ~= "none" then Progress.notice(profile, Lab.policeState == "fighting" and "Полиция уже на месте и стреляет." or "Полиция уже вызвана. Жди сирену."); return end
    Lab.dispatchPolice()
    Progress.notice(profile, "Вызов принят: полиция приедет через 7 секунд.")
    refreshHUD(player, true)
end
function Lab.callNuke(player, profile)
    if Lab.rocket then Progress.notice(profile, "Протокол «Пепел» уже запущен. Спасайся ракетой!"); return end
    if Lab.state ~= "monster" or not Lab.monster then Progress.notice(profile, "Ядерная кнопка активна только во время вторжения."); return end
    Lab.goForNuke()
    Progress.notice(profile, "ЯДЕРНЫЙ ПРОТОКОЛ АКТИВИРОВАН. Ракета спасения на площадке справа: жми E!")
    refreshHUD(player, true)
end
function Lab.spawnLabel(gui, text, position, size, fontSize, color)
    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Font, label.TextSize, label.TextWrapped = Enum.Font.GothamBold, fontSize or 24, true
    label.TextColor3, label.TextStrokeTransparency = color or C(255, 94, 72), 0.35
    label.Text, label.Position, label.Size = text, position, size
    label.Parent = gui
    return label
end
function Lab.buildRocketModel()
    local model = Instance.new("Model")
    model.Name = "RescueRocket"
    model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
    model:SetAttribute("LabRocket", true)
    model.Parent = Lab.effectsFolder
    local origin = Lab.origin + V(56, 0, 92)
    local hull = Lab.part(model, "RocketHull", V(13, 56, 13), CFrame.new(origin + V(0, 31, 0)), C(226, 231, 236), Enum.Material.Metal)
    hull.Shape = Enum.PartType.Cylinder
    hull.CFrame = CFrame.new(origin + V(0, 31, 0)) * CFrame.Angles(0, 0, math.pi / 2)
    model.PrimaryPart = hull
    local nose = Lab.part(model, "RocketNose", V(9, 13, 9), CFrame.new(origin + V(0, 68, 0)), C(239, 246, 250), Enum.Material.Metal)
    nose.Shape = Enum.PartType.Ball
    local band = Lab.part(model, "RocketBand", V(13.6, 3.4, 13.6), CFrame.new(origin + V(0, 42, 0)), C(255, 122, 74), Enum.Material.Neon)
    band.Shape = Enum.PartType.Cylinder
    band.CFrame = CFrame.new(origin + V(0, 42, 0)) * CFrame.Angles(0, 0, math.pi / 2)
    for _, side in ipairs({-1, 1}) do
        local fin = Lab.part(model, "RocketFin", V(1.2, 16, 9), CFrame.new(origin + V(side * 8, 8, 0)), C(239, 122, 84), Enum.Material.Metal)
        fin.CFrame = fin.CFrame * CFrame.Angles(0, 0, side * 0.4)
    end
    local flame = Lab.part(model, "RocketFlame", V(6, 10, 6), CFrame.new(origin + V(0, -1, 0)), C(255, 165, 74), Enum.Material.Neon)
    flame.Transparency = 0.3
    local gui = Instance.new("BillboardGui")
    gui.Name, gui.Size, gui.StudsOffset, gui.MaxDistance, gui.AlwaysOnTop = "RocketBoard", UDim2.fromOffset(360, 92), V(0, 52, 0), 600, true
    gui.Adornee = hull
    gui.Parent = hull
    Lab.spawnLabel(gui, "РАКЕТА СПАСЕНИЯ / ПРОТОКОЛ ПЕПЕЛ", UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.45), 20, C(255, 120, 90))
    Lab.spawnLabel(gui, "Нажми E, чтобы сесть. База будет стёрта.", UDim2.fromScale(0, 0.46), UDim2.fromScale(1, 0.54), 13, C(255, 226, 196))
    local prompt = Instance.new("ProximityPrompt")
    prompt.ActionText, prompt.ObjectText, prompt.HoldDuration, prompt.MaxActivationDistance = "Сесть в ракету", "ПРОТОКОЛ ПЕПЕЛ", 0.4, 14
    prompt.KeyboardKeyCode, prompt.GamepadKeyCode = Enum.KeyCode.E, Enum.KeyCode.ButtonX
    prompt.RequiresLineOfSight = false
    prompt.Parent = hull
    prompt.Triggered:Connect(function(player) Lab.boardRocket(player) end)
    return model
end
function Lab.goForNuke()
    if Lab.rocket then return end
    if not Lab.monster or Lab.state ~= "monster" then Lab.notice("Ядерная эвакуация недоступна: монстр уже нейтрализован."); return end
    Lab.alarmLevel = math.max(Lab.alarmLevel or 0, 4)
    Lab.alarmKind = "nuke"
    Lab.alarm = {kind = "nuke", text = "Протокол «Пепел» активирован.", at = Lab.clock}
    Lab.notice("[ТРЕВОГА 4] Протокол «Пепел». Ракета спасения и ядерный заряд готовятся к старту.")
    if Lab.alarmLabel then Lab.alarmLabel.Text = "ТРЕВОГА 4 / ПРОТОКОЛ «ПЕПЕЛ»" end
    Lab.playSound(Lab.origin, "rbxassetid://138186576", 0.7, 1, 900, 9)
    Lab.rocket = {model = Lab.buildRocketModel(), origin = Lab.origin + V(56, 0, 92), state = "ready", createdAt = Lab.clock}
    Lab.rocket.model:PivotTo(CFrame.new(Lab.rocket.origin + V(0, 3, 0)))
    Lab.escapePlayers = {}
    Lab.nuke = Lab.buildNuke()
    Lab.nukeDetonated = false
    task.delay(Lab.module.rocketDelay, function()
        if Lab.rocket then Lab.launchRocket() end
    end)
    Lab.renderPanels()
end
function Lab.buildNuke()
    local model = Instance.new("Model")
    model.Name = "NukePayload"
    model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
    model.Parent = Lab.effectsFolder
    local body = Lab.part(model, "NukeBody", V(10, 26, 10), CFrame.new(Lab.origin + V(0, 3000, 0)), C(92, 154, 88), Enum.Material.Metal)
    body.Shape = Enum.PartType.Cylinder
    body.CFrame = CFrame.new(Lab.origin + V(0, 3000, 0)) * CFrame.Angles(0, 0, math.pi / 2)
    model.PrimaryPart = body
    for _, side in ipairs({-1, 1}) do
        local fin = Lab.part(model, "NukeFin", V(1.4, 8, 7), CFrame.new(Lab.origin + V(side * 5, 3000, 0)), C(64, 122, 66), Enum.Material.Metal)
        fin.CFrame = CFrame.new(Lab.origin + V(side * 5, 3000, 0)) * CFrame.Angles(0, 0, math.pi / 2)
    end
    local beacon = Lab.part(model, "NukeBeacon", V(10, 120, 10), CFrame.new(Lab.origin + V(0, 46, 0)), C(255, 58, 42), Enum.Material.Neon)
    beacon.Shape = Enum.PartType.Cylinder
    beacon.CFrame = CFrame.new(Lab.origin + V(0, 46, 0)) * CFrame.Angles(0, 0, math.pi / 2)
    beacon.Transparency = 0.7
    Lab.telegraph({})
    return {model = model, beacon = beacon, state = "falling", dropped = Lab.clock}
end
function Lab.upgrade()
    if not Lab.map or not Lab.map.Parent then return end
    Lab.sensors = {}
    Lab.laboratory = true
    local function find(name) return Lab.map:FindFirstChild(name, true) end
    Lab.core = find("ReactorCore")
    Lab.coreLight = nil
    if Lab.core then
        local light = Lab.core:FindFirstChildOfClass("PointLight")
        if not light then
            light = Instance.new("PointLight")
            light.Color, light.Brightness, light.Range = C(109, 236, 190), 1.6, 40
            light.Parent = Lab.core
        end
        Lab.coreLight = light
    end
    Lab.breakables, Lab.windows, Lab.alarmLamps, Lab.alarmStrips, Lab.lampGlow, Lab.outer = {}, {}, {}, {}, {}, {}
    for _, p in ipairs(Lab.map:GetDescendants()) do
        if p:IsA("BasePart") then
            if p:GetAttribute("LabBreakable") then table.insert(Lab.breakables, p) end
            if p.Material == Enum.Material.Glass and horizontal(p.Position, Lab.origin) > 20 then
                p:SetAttribute("LabWindow", true)
                table.insert(Lab.windows, p)
            end
            if horizontal(p.Position, Lab.origin) > Lab.module.monsterRadius then table.insert(Lab.outer, p) end
        end
    end
    -- Стеклянный купол по периметру: монстр стучит в него снаружи, стекло трескается, но не ломается.
    for i = 1, 24 do
        local angle = (i - 1) / 24 * math.pi * 2
        local point = Lab.origin + V(math.cos(angle) * 85, 10.5, math.sin(angle) * 85)
        local normal = V(math.cos(angle), 0, math.sin(angle))
        local panel = Lab.part(Lab.map.Protected, "DomeGlass", V(21, 21, 0.8), CFrame.lookAt(point, point + normal), C(122, 196, 219), Enum.Material.Glass)
        panel.Transparency = 0.58
        panel.CanCollide = false
        panel:SetAttribute("LabWindow", true)
        table.insert(Lab.windows, panel)
        local frame = Lab.part(Lab.map.Protected, "DomeFrame", V(1.4, 22, 1.4), CFrame.new(point), C(96, 132, 150), Enum.Material.Metal)
        frame:SetAttribute("LabAnchor", true)
    end
    Lab.shield, Lab.hull = 1, 1
    if Lab.core then
        local shieldBall = Lab.part(Lab.map.Protected, "LabOuterShield", V(196, 196, 196), CFrame.new(Lab.origin + V(0, 5, 4)), C(138, 214, 255), Enum.Material.ForceField)
        shieldBall.Shape = Enum.PartType.Ball
        shieldBall.Transparency = 0.58
        shieldBall:SetAttribute("LabOuterShield", true)
        Lab.shieldBall = shieldBall
        for i = 1, 8 do
            local angle = (i - 1) / 8 * math.pi * 2
            local pillar = Lab.part(Lab.map.Protected, "LabAnchor", V(8, 34, 8), CFrame.new(Lab.origin + V(math.cos(angle) * 92, 17, math.sin(angle) * 70 + 4)), C(104, 158, 188), Enum.Material.Metal)
            pillar:SetAttribute("LabAnchor", true)
            local lamp = Lab.part(Lab.map.Protected, "LabAlarmLamp", V(4, 2.4, 4), CFrame.new(Lab.origin + V(math.cos(angle) * 92, 35, math.sin(angle) * 70 + 4)), C(255, 34, 26), Enum.Material.Neon)
            lamp.Shape = Enum.PartType.Ball
            lamp:SetAttribute("LabAlarmLamp", true)
            local light = Instance.new("PointLight")
            light.Color, light.Brightness, light.Range = C(255, 62, 48), 3.4, 44
            light.Parent = lamp
            table.insert(Lab.alarmLamps, lamp)
            local glow = Instance.new("Highlight")
            glow.Adornee = lamp
            glow.FillTransparency, glow.OutlineTransparency = 0.62, 0.24
            glow.FillColor, glow.OutlineColor = C(255, 58, 44), C(255, 120, 96)
            glow.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            glow.Enabled = false
            glow.Parent = lamp
            table.insert(Lab.lampGlow, glow)
        end
        for _, p in ipairs(Lab.map.Protected:GetDescendants()) do
            if p:IsA("BasePart") and p.Name == "EscapeGuide" then
                p.Color = C(255, 60, 46)
                p:SetAttribute("LabHazard", true)
                table.insert(Lab.alarmStrips, p)
            end
        end
        local floorLine = Lab.part(Lab.map.Protected, "HazardLine", V(150, 0.14, 0.8), CFrame.new(Lab.origin + V(0, 0.2, 30)), C(255, 52, 40), Enum.Material.Neon)
        floorLine:SetAttribute("LabHazard", true)
        table.insert(Lab.alarmStrips, floorLine)
        local siren = Lab.part(Lab.map.Protected, "LabSiren", V(18, 8, 18), CFrame.new(Lab.origin + V(0, 44, 4)), C(255, 32, 28), Enum.Material.Neon)
        siren.Shape = Enum.PartType.Ball
        siren.Transparency = 0.12
        siren:SetAttribute("LabSiren", true)
        siren.CanCollide = false
        Lab.siren = siren
        local gui = Instance.new("BillboardGui")
        gui.Name, gui.Size, gui.StudsOffset, gui.MaxDistance, gui.AlwaysOnTop = "AlarmBoard", UDim2.fromOffset(440, 96), V(0, 14, 0), 900, true
        gui.Adornee = siren
        gui.Parent = siren
        Lab.alarmLabel = Lab.spawnLabel(gui, "ТРЕВОГА 0 / СИСТЕМА ГОТОВА", UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.45), 20, C(255, 116, 92))
        Lab.spawnLabel(gui, "МОНСТР СНАРУЖИ / БУНКЕР / ПОЛИЦИЯ / ЯДЕРНАЯ КНОПКА", UDim2.fromScale(0, 0.46), UDim2.fromScale(1, 0.54), 12, C(255, 206, 176))
        local horn = Instance.new("Sound")
        horn.Name, horn.Volume, horn.RollOffMaxDistance = "LabHorn", 0.8, 500
        horn.Parent = siren
        Lab.horn = horn
        local bunkerDoor = Lab.part(Lab.map.Protected, "BunkerDoor", V(6.6, 8, 6.6), CFrame.new(Lab.origin + V(-88, 4, 66)), C(56, 214, 148), Enum.Material.Neon)
        bunkerDoor:SetAttribute("LabDoor", true)
        local bunker = Lab.part(Lab.map.Protected, "Bunker", V(16, 8, 12), CFrame.new(Lab.origin + V(-97, 4, 78)), C(58, 89, 102), Enum.Material.Metal)
        local bunkerGui = Instance.new("BillboardGui")
        bunkerGui.Name, bunkerGui.Size, bunkerGui.StudsOffset, bunkerGui.MaxDistance = "BunkerBoard", UDim2.fromOffset(300, 70), V(0, 8, 0), 320
        bunkerGui.Adornee = bunker
        bunkerGui.Parent = bunker
        Lab.spawnLabel(bunkerGui, "БУНКЕР / МАСКА", UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.5), 20, C(126, 240, 186))
        Lab.spawnLabel(bunkerGui, "Надень маску: монстр не видит тебя 8 секунд.", UDim2.fromScale(0, 0.5), UDim2.fromScale(1, 0.5), 12, C(198, 236, 218))
        local bunkerPrompt = Instance.new("ProximityPrompt")
        bunkerPrompt.ActionText, bunkerPrompt.ObjectText, bunkerPrompt.HoldDuration, bunkerPrompt.MaxActivationDistance = "Надеть маску", "БУНКЕР / ПРОТОКОЛ 7", 0.3, 10
        bunkerPrompt.KeyboardKeyCode, bunkerPrompt.GamepadKeyCode = Enum.KeyCode.E, Enum.KeyCode.ButtonX
        bunkerPrompt.RequiresLineOfSight = false
        bunkerPrompt.Parent = bunkerDoor
        bunkerPrompt.Triggered:Connect(function(player)
            local character, humanoid, root, profile = Lab.canUse(player, bunkerDoor)
            if not character then return end
            if Lab.state ~= "monster" then Progress.notice(profile, "Тревоги нет: бункер откроется, когда монстр выйдет из лаборатории."); return end
            Lab.activateShelter(player, humanoid, root, profile)
        end)
        Lab.bunkerPrompt = bunkerPrompt
        local policePanel = Lab.part(Lab.map.Protected, "PoliceCallPanel", V(3.4, 4, 3.4), CFrame.new(Lab.origin + V(-17, 4.6, 23)), C(78, 156, 255), Enum.Material.Neon)
        policePanel:SetAttribute("LabHazard", true)
        Lab.policePrompt = Lab.prompt(policePanel, "Вызвать полицию", function(player, _, _, profile) Lab.callPolice(player, profile) end)
        Lab.policePrompt.HoldDuration = 0.8
        local nukePanel = Lab.part(Lab.map.Protected, "NukePanel", V(3.4, 4, 3.4), CFrame.new(Lab.origin + V(17, 4.6, 23)), C(255, 196, 64), Enum.Material.Neon)
        nukePanel:SetAttribute("LabHazard", true)
        Lab.nukePrompt = Lab.prompt(nukePanel, "ЯДЕРНАЯ БОМБА / РАКЕТА СПАСЕНИЯ", function(player, _, _, profile) Lab.callNuke(player, profile) end)
        Lab.nukePrompt.HoldDuration = 1
    end
    Lab.renderPanels()
end

function Lab.release(player)
    if Lab.state ~= "idle" then Progress.notice(Progress.profiles[player], "Эксперимент уже запускался. Сначала восстанови комплекс синей кнопкой."); return end
    if Lab.rocket or Lab.nukeDetonated then Progress.notice(Progress.profiles[player], "Комплекс уничтожен ядерным ударом. Восстанови лабораторию синей кнопкой."); return end
    Lab.state = "monster"
    Lab.releasePrompt.Enabled = false
    Lab.awarded = {}
    Lab.monsterSeen, Lab.sensors, Lab.windowVisits = false, {}, 0
    Lab.health = math.max(700, (CONFIG.lab.monsterHealth or 560))
    local door = Lab.map:FindFirstChild("TestCellDoor", true)
    if door then door.CanCollide = false; door.Transparency = 0.92 end
    for _, p in ipairs(Lab.breakables or {}) do if p.Parent and Lab.classify(p) ~= "outer" then Lab.glitch(p) end end
    local angle = -math.pi / 2 + rng:NextNumber(-0.6, 0.6)
    local spawnAt = Lab.origin + V(math.cos(angle) * (Lab.module.monsterRadius + 2), 4, 16 + math.sin(angle) * (Lab.module.monsterRadius + 2))
    Lab.monster = Lab.buildMonster(spawnAt)
    Lab.monster.nextSmash = Lab.clock + 2
    Lab.monster.guard = spawnAt
    Lab.alert("breach", "Капсула вскрыта. Объект-13 вышел из комплекса и стучит снаружи по стеклу.")
    Lab.notice("ОБЪЕКТ-13 ВЫРВАЛСЯ! Ограждение трещит, тревога горит красным. Надень маску в бункере.")
    Lab.playSound(spawnAt, "rbxassetid://1839502665", 1, 0.9, 700, 6)
    for _, p in ipairs(Players:GetPlayers()) do
        if p:GetAttribute("BlueMode") == "laboratory" then p:SetAttribute("BlueShake", 0.6); p:SetAttribute("BlueShakeUntil", os.clock() + 1.2) end
    end
    Lab.renderPanels()
    if Lab.releasePrompt then Lab.releasePrompt.Enabled = false end
    refreshHUD(player, true)
end
function Lab.hitMonster(amount)
    local monster = Lab.monster
    if not monster or not monster.model.Parent then return end
    -- Полиция бьёт по обшивке, но Объект-13 неуязвим: пули лишь злят его.
    if monster.invulnerable then
        if rng:NextNumber() < 0.35 then Lab.sparks(monster.position + V(0, 8, 0), 2, C(158, 220, 246)) end
        if monster.heading then monster.heading.Text = "ОБЪЕКТ-13 / ПУЛИ НЕ БЕРУТ" end
        return
    end
    if monster.hp <= 0 then return end
    monster.hp = math.max(0, monster.hp - amount)
    Lab.health = monster.hp
    monster.model:SetAttribute("Health", monster.hp)
    if monster.heading then monster.heading.Text = "ОБЪЕКТ-13 / " .. math.ceil(monster.hp) .. " HP" end
    if rng:NextNumber() < 0.2 then Lab.sparks(monster.position + V(0, 8, 0), 3, C(158, 220, 246)) end
    if monster.hp <= 0 then
        Lab.state, Lab.policeState = "secured", "secured"
        Lab.alarmLevel, Lab.alarmKind = 0, nil
        Lab.setCombo(false)
        if Lab.releasePrompt then Lab.releasePrompt.Enabled = false end
        Lab.alert("clear", "Объект-13 отступил от стекла. Тревога отменена, комплекс в порядке.")
        Lab.notice("Объект-13 скрылся за периметром. Синяя кнопка перезапустит эксперимент.")
        Lab.playSound(monster.position, "rbxassetid://5801257793", 0.65, 1, 600, 6)
        for _, p in ipairs(monster.model:GetDescendants()) do
            if p:IsA("BasePart") then
                p.Anchored = false
                p.CanCollide, p.CanTouch, p.CanQuery = false, false, false
                p.AssemblyLinearVelocity = V(rng:NextNumber(-5, 5), 4, rng:NextNumber(-5, 5))
                TweenService:Create(p, TweenInfo.new(3), {Transparency = 1}):Play()
            end
        end
        Debris:AddItem(monster.model, 3.2)
        Lab.monster = nil
        Lab.renderPanels()
    end
end
function Lab.updateMonster(dt)
    -- Совместимость: сценарий/старые вызовы. Реальный тик теперь один — Lab.tickLab.
    if Lab.__insideTick then return end
    Lab.updateThreats()
end
function Lab.tickLab()
    if Lab.state == "monster" then
        Lab.updateThreats()
        Lab.updatePolice(0.1)
        Lab.tickAlarm(0.1)
        if Lab.comboActive then Lab.updateCombo() end
        if Lab.releasePrompt and Lab.releasePrompt.Enabled then Lab.releasePrompt.Enabled = false end
    end
    -- Ракета и ядерный заряд доживают до конца даже если государство уже записало их в "безопасные".
    if Lab.nuke and Lab.nuke.state == "falling" then Lab.nukeStep(0.1) end
    if Lab.rocket and Lab.rocket.state == "launch" then Lab.updateRocket() end
    -- Автовосстановление: только после того, как ядерный заряд действительно упал,
    -- и с паузой, чтобы игрок успел увидеть гриб, кольцо и выжженный комплекс.
    if Lab.needsReset and not (Lab.nuke and Lab.nuke.state == "falling") then
        if not Lab.resetAt then Lab.resetAt = Lab.clock + 9 end
        if Lab.clock >= (Lab.resetAt or math.huge) and Lab.map and Lab.map.Parent then
            Lab.resetAt = nil
            Lab.needsReset = false
            Lab.reset()
        end
    end
end
function Lab.releaseFlight(player)
    local flight = Lab.flights[player]
    if not flight then player:SetAttribute("BlueInCapsule", false); player:SetAttribute("BlueFlightName", nil); return end
    Lab.flights[player] = nil
    flight.state = "released"
    if flight.prompt then flight.prompt.Enabled = false end
    if flight.character and flight.character.Parent then
        local seatWeld = flight.seat and flight.seat:FindFirstChild("SeatWeld")
        if seatWeld then seatWeld:Destroy() end
        flight.character.Parent = workspace
        if flight.humanoid and flight.humanoid.Parent then
            flight.humanoid.Sit = false
            flight.humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, flight.jumpEnabled ~= false)
            flight.humanoid.AutoJumpEnabled = flight.autoJump ~= false
            flight.humanoid.WalkSpeed, flight.humanoid.JumpPower, flight.humanoid.JumpHeight = 16, 50, 7.2
        end
        for p, collision in pairs(flight.collisions or {}) do if p.Parent then p.CanCollide = collision end end
    end
    player:SetAttribute("BlueInCapsule", false)
    player:SetAttribute("BlueFlightName", nil)
    Lab.pods[flight.model] = nil
    pcall(function() flight.model:RemovePersistentPlayer(player) end)
    if flight.model.Parent then flight.model:Destroy() end
    if not closing and Lab.map and Lab.map.Parent and Lab.restockPod then Lab.restockPod(flight.index) end
end
function Lab.readyPlayer(player)
    if player:GetAttribute("BlueMode") ~= "laboratory" then return end
    local profile = Progress.profiles[player]
    local _, humanoid = characterParts(player)
    if humanoid and profile and profile.ready then
        humanoid.WalkSpeed = Progress.speed(player)
        humanoid.JumpPower = profile.data.Owned.jump and 62 or 50
        humanoid.JumpHeight = profile.data.Owned.jump and 10.5 or 7.2
        humanoid.MaxHealth = profile.data.Owned.armor and 130 or 100
        humanoid.Health = humanoid.MaxHealth
        Progress.day(profile)
        profile.data.Maps.laboratory, profile.data.Daily.Maps.laboratory = true, true
        Progress.check(profile); Progress.sync(profile)
    end
end
function Lab.enter(player)
    Lab.releaseFlight(player)
    participants[player] = nil
    player:SetAttribute("BlueMode", "laboratory")
    player:SetAttribute("BluePlaying", false)
    player:SetAttribute("BlueAFK", false)
    player.RespawnLocation = Lab.spawn
    local character, humanoid, root = characterParts(player)
    if character then
        root.AssemblyLinearVelocity, root.AssemblyAngularVelocity = V(0, 0, 0), V(0, 0, 0)
        humanoid.Sit = false
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        humanoid.AutoJumpEnabled = true
        humanoid.WalkSpeed, humanoid.JumpPower, humanoid.JumpHeight = 16, 50, 7.2
        humanoid.MaxHealth, humanoid.Health = 100, 100
        character:PivotTo(CFrame.lookAt(Lab.spawn.Position + V(rng:NextNumber(-4, 4), 4, rng:NextNumber(-3, 3)), Lab.origin + V(0, 4, 20)))
        for _, child in ipairs(character:GetChildren()) do if child:GetAttribute("BlueEquipment") then child:Destroy() end end
        local shield = Instance.new("ForceField"); shield.Name = "LabArrivalShield"; shield.Visible = false; shield.Parent = character; Debris:AddItem(shield, 6)
        Lab.readyPlayer(player)
    end
    refreshHUD(player, true)
end
function Lab.onDeath(player)
    Lab.releaseFlight(player)
    player:SetAttribute("BlueMode", "laboratory")
    player:SetAttribute("BluePlaying", false)
    player.RespawnLocation = Lab.spawn
    local profile = Progress.profiles[player]
    if profile then Progress.notice(profile, "Ты вернёшься в защищённую зону лаборатории. Капсулы доступны впереди.") end
    refreshHUD(player, true)
end
function Lab.launch(pod, player, humanoid)
    if pod.state ~= "docked" or Lab.flights[player] then return end
    local character, _, root, profile = Lab.canUse(player, pod.seat)
    if not character or humanoid.Parent ~= character or pod.seat.Occupant ~= humanoid then
        humanoid.Sit = false
        local weld = pod.seat:FindFirstChild("SeatWeld"); if weld then weld:Destroy() end
        return
    end
    Lab.serial = Lab.serial + 1
    pod.state, pod.pilot, pod.humanoid, pod.character = "launch", player, humanoid, character
    pod.elapsed, pod.distance, pod.serial, pod.incident = 0, 0, Lab.serial, Lab.incident
    pod.escape = Lab.monster and Lab.monster.hp > 0 or false
    pod.start = pod.model:GetPivot()
    pod.collisions = {}
    pod.jumpEnabled = humanoid:GetStateEnabled(Enum.HumanoidStateType.Jumping)
    pod.autoJump = humanoid.AutoJumpEnabled
    for _, p in ipairs(character:GetDescendants()) do if p:IsA("BasePart") then pod.collisions[p] = p.CanCollide; p.CanCollide = false end end
    humanoid.WalkSpeed, humanoid.JumpPower, humanoid.JumpHeight = 0, 0, 0
    humanoid.AutoJumpEnabled = false
    humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
    pod.prompt.Enabled = false
    local boardingLabel = pod.seat:FindFirstChild("TerminalBoard")
    if boardingLabel then boardingLabel:Destroy() end
    Lab.docked[pod.index] = nil
    Lab.flights[player] = pod
    player:SetAttribute("BlueMode", "space")
    player:SetAttribute("BluePlaying", false)
    player:SetAttribute("BlueInCapsule", true)
    pod.model.Name = "Flight_" .. player.UserId .. "_" .. pod.serial
    pod.model:SetAttribute("FlightOwner", player.UserId)
    character.Parent = pod.model
    pod.model.Parent = Lab.fleet
    pod.model.ModelStreamingMode = Enum.ModelStreamingMode.PersistentPerPlayer
    local pinned = pcall(function() pod.model:AddPersistentPlayer(player) end)
    if not pinned then pod.model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent end
    for _, p in ipairs(pod.model:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
    local canopy = pod.model:FindFirstChild("Canopy")
    if canopy then canopy.Transparency = 0.28 end
    local engine = pod.model:FindFirstChild("EngineGlow")
    if engine then
        local trail = Lab.part(pod.model, "LaunchFlame", V(2.2, 5, 2.2), pod.start * CFrame.new(0, -2.8, 0), C(130, 214, 255), Enum.Material.Neon)
        trail.Transparency = 0.3
    end
    player:SetAttribute("BlueFlightName", pod.model.Name)
    Progress.notice(profile, "Капсула закрыта. Взлетаем! Полёт продолжится в космосе без таймера.")
    Lab.dispatchPolice()
    refreshHUD(player, true)
end
function Lab.bindPod(model, index)
    local seat = model:FindFirstChild("PilotSeat")
    if not seat or not seat:IsA("Seat") then return end
    local pod = {model = model, seat = seat, index = index, state = "docked"}
    Lab.pods[model], Lab.docked[index] = pod, pod
    local heading = Lobby.board(seat, "КАПСУЛА " .. index, "Сесть и улететь в космос. Автоматического возврата нет.", 28)
    local boardingLabel = seat:FindFirstChild("TerminalBoard")
    if boardingLabel then boardingLabel.StudsOffset = V(0, 9, 0) end
    pod.heading = heading
    pod.prompt = Lab.prompt(seat, "Сесть и взлететь", function(player, humanoid)
        if pod.state == "docked" and not seat.Occupant then seat:Sit(humanoid) end
    end)
    seat:GetPropertyChangedSignal("Occupant"):Connect(function()
        local occupant = seat.Occupant
        if pod.state == "docked" and occupant then
            local player = Players:GetPlayerFromCharacter(occupant.Parent)
            if player then Lab.launch(pod, player, occupant)
            else occupant.Sit = false; local weld = seat:FindFirstChild("SeatWeld"); if weld then weld:Destroy() end end
        end
    end)
end
function Lab.restockPod(index)
    local existing = Lab.docked[index]
    if existing and existing.model.Parent and existing.state == "docked" then return end
    local pad = Lab.pads[index]
    if not pad or not pad.Parent or not Lab.map.Parent then return end
    local model = Lab.podTemplate:Clone()
    model.Name = "Capsule_" .. index
    model:SetAttribute("PadIndex", index)
    model:PivotTo(CFrame.new(pad.Position + V(0, 0.9, 0)))
    model.Parent = Lab.map.Capsules
    Lab.bindPod(model, index)
end
function Lab.updateFlights(dt)
    for player, pod in pairs(Lab.flights) do
        if player.Parent ~= Players or player.Character ~= pod.character or not pod.character.Parent or pod.humanoid.Health <= 0 or not pod.model.Parent then
            Lab.releaseFlight(player)
            if player.Parent == Players then player:SetAttribute("BlueMode", "laboratory"); player.RespawnLocation = Lab.spawn end
        else
            pod.elapsed = pod.elapsed + dt
            local oldPosition = pod.model:GetPivot().Position
            if pod.elapsed < 12 then
                local progress = pod.elapsed / 12
                local lift = CONFIG.lab.flightHeight * progress * progress * (3 - 2 * progress)
                pod.model:PivotTo(CFrame.new(pod.start.Position + V(0, lift, -90 * progress * progress)) * CFrame.Angles(-0.08 * progress, 0, 0))
                pod.distance = pod.distance + (pod.model:GetPivot().Position - oldPosition).Magnitude
            else
                if pod.state ~= "cruise" then
                    pod.state = "cruise"
                    if pod.escape and Lab.awarded[player.UserId] ~= pod.incident then
                        Lab.awarded[player.UserId] = pod.incident
                        local profile = Progress.profiles[player]
                        if profile then Progress.reward(profile, 60, 50); Progress.notice(profile, "Эвакуация успешна: +60 монет, +50 XP. Космический полёт продолжается.") end
                    end
                end
                local travel = (pod.elapsed - 12) * CONFIG.lab.flightSpeed
                local lane = ((pod.serial - 1) % 64 - 31.5) * 16
                -- Rebase the flight corridor to preserve precision during unlimited travel.
                local position = Lab.origin + V(lane, CONFIG.lab.flightHeight + math.sin(travel / 180) * 5, -350 - travel % 1400)
                pod.model:PivotTo(CFrame.new(position) * CFrame.Angles(-0.08, 0, math.sin(travel / 230) * 0.025))
                pod.distance = pod.distance + CONFIG.lab.flightSpeed * dt
            end
            if not pod.restocked and pod.elapsed > 3 then pod.restocked = true; Lab.restockPod(pod.index) end
            if pod.seat.Occupant ~= pod.humanoid and Lab.clock - (pod.lastReseat or -10) > 0.6 then
                pod.lastReseat = Lab.clock
                pod.humanoid.Sit = true
                pod.seat:Sit(pod.humanoid)
            end
            pod.humanoid.Jump = false
        end
    end
end
function Lab.bindMap()
    Lab.spawn = Lab.map:FindFirstChild("LabSpawn", true)
    Lab.origin = Lab.map:GetAttribute("LabOrigin")
    Lab.breakables, Lab.pads, Lab.docked = {}, {}, {}
    for _, p in ipairs(Lab.map:GetDescendants()) do
        if p:IsA("BasePart") and p:GetAttribute("LabBreakable") then table.insert(Lab.breakables, p) end
    end
    for _, pad in ipairs(Lab.map.LaunchPads:GetChildren()) do if pad:IsA("BasePart") then Lab.pads[pad:GetAttribute("PadIndex")] = pad end end
    for _, pod in ipairs(Lab.map.Capsules:GetChildren()) do if pod:IsA("Model") then Lab.bindPod(pod, pod:GetAttribute("PadIndex")) end end
    local release = Lab.map:FindFirstChild("ReleaseButton", true)
    Lab.releasePrompt = Lab.prompt(release, "Создать монстра", function(player) Lab.release(player) end)
    Lab.releasePrompt.HoldDuration = 1.2
    Lab.releasePrompt.Enabled = true
    local reset = Lab.map:FindFirstChild("RestoreButton", true)
    Lab.prompt(reset, "Восстановить лабораторию", function(player, _, _, profile)
        if Lab.monster and Lab.monster.hp > 0 then Progress.notice(profile, "Сначала эвакуируйтесь. Полиция и ракета уже в деле."); return end
        if Lab.rocket and Lab.rocket.state ~= "ready" then Progress.notice(profile, "Ракета уже уходит. Подожди отделения от комплекса."); return end
        Lab.reset()
    end)
    Lab.module = Lab.module or {safeRadius = 190, monsterRadius = 88, smashMin = 2.2, smashMax = 3.4, rocketDelay = 3, rocketSpeed = 95, blastRadius = 170}
    Lab.comboActive, Lab.laboratory = false, true
    if Lab.upgrade then Lab.upgrade() end
end
function Lab.reset()
    for model, pod in pairs(Lab.pods) do if pod.state == "docked" then Lab.pods[model] = nil end end
    local replacement = templates:FindFirstChild("laboratory"):Clone()
    replacement.Name = "Laboratory"
    local previous = Lab.map
    replacement.Parent = world
    Lab.map = replacement
    Lab.actorsFolder:ClearAllChildren(); Lab.effectsFolder:ClearAllChildren()
    for _, player in ipairs(Players:GetPlayers()) do
        player:SetAttribute("BlueSheltered", nil)
        player:SetAttribute("BlueShelterUntil", nil)
        player:SetAttribute("BlueLaunchRocket", nil)
        player:SetAttribute("BlueNukeProgress", nil)
        player:SetAttribute("BlueLaunch", nil)
    end
    Lab.state, Lab.policeState, Lab.monster, Lab.cars, Lab.officers, Lab.rubble = "idle", "none", nil, {}, {}, {}
    Lab.alarm, Lab.alarmKind, Lab.alarmLevel, Lab.sensors = nil, nil, 0, {}
    Lab.comboState, Lab.comboActive = nil, false
    Lab.rocket, Lab.escapePlayers, Lab.nuke, Lab.nukeDetonated = nil, {}, nil, false
    Lab.shield, Lab.hull = 1, 1
    Lab.monsterSeen, Lab.monsterVisitAt, Lab.windowVisits = false, nil, 0
    Lab.health = CONFIG.lab.monsterHealth
    Lab.laboratory = true
    Lab.resetAt, Lab.needsReset, Lab.nukeAt = nil, false, nil
    Lab.incident = Lab.incident + 1
    Lab.bindMap()
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "laboratory" then Lab.enter(player)
        elseif player:GetAttribute("BlueMode") == "space" then
            if Lab.flights[player] then player.RespawnLocation = Lab.spawn
            else
                player:SetAttribute("BlueMode", "laboratory")
                player:SetAttribute("BlueInCapsule", false)
                player:SetAttribute("BlueFlightName", nil)
                player.RespawnLocation = Lab.spawn
                player:LoadCharacter()
            end
        end
    end
    previous:Destroy()
    Lab.notice("Комплекс восстановлен: тревога снята, броня и стекло целы. Красная кнопка снова доступна.")
end
function Lab.makePacket(player, packet)
    local mode = player:GetAttribute("BlueMode") or "laboratory"
    packet.gameMode, packet.unlimited, packet.map = mode, true, "Лаборатория-АЭС"
    packet.round, packet.total, packet.seconds, packet.progress = 0, 0, 0, 0
    packet.afk, packet.inLobby, packet.playing, packet.votes = false, false, true, {}
    packet.lab = {state = Lab.state, police = Lab.policeState, monsterHealth = Lab.monster and math.ceil(math.max(0, math.min(Lab.health or Lab.monster.hp, 9999))) or 0, origin = Lab.origin, canLeave = mode == "space" or not Lab.monster, alarm = Lab.alarmKind or "none", alarmText = Lab.alarm and Lab.alarm.text or "", shield = math.floor((Lab.shield or 0) * 100), rocket = Lab.rocket and Lab.rocket.state or "none", nuke = Lab.nuke and Lab.nuke.state or "none", threat = Lab.comboState and Lab.comboState.hud.value or "ПЕРИМЕТР ЧИСТ", combo = Lab.comboActive and true or false, sheltered = player:GetAttribute("BlueSheltered") == true, launch = player:GetAttribute("BlueLaunch") or 0, nukeProgress = player:GetAttribute("BlueNukeProgress") or 0, inRocket = player:GetAttribute("BlueLaunchRocket") == true}
    local pod = Lab.flights[player]
    if player:GetAttribute("BlueLaunchRocket") then
        packet.phase, packet.title, packet.mode = "lab_rocket", "РАКЕТА СПАСЕНИЯ / ПРОТОКОЛ ПЕПЕЛ", "ROCKET"
        packet.hint = "Держись: ракета уносит тебя на орбиту. Ядерный заряд падает на лабораторию."
        packet.unlimited = false
        packet.flight = {name = "RescueRocket", stage = "launch", distance = math.floor((player:GetAttribute("BlueLaunch") or 0) * 40), height = math.floor((player:GetAttribute("BlueLaunch") or 0) * 120)}
    elseif mode == "space" and pod then
        packet.phase, packet.title, packet.mode = "space_" .. pod.state, pod.state == "cruise" and "ПОЛЁТ В КОСМОСЕ" or "КАПСУЛА ВЗЛЕТАЕТ", "SPACE"
        packet.hint = "Полёт не ограничен временем. Через меню можно посмотреть на лабораторию или добровольно вернуться."
        packet.flight = {name = pod.model.Name, stage = pod.state, distance = math.floor(pod.distance), height = math.floor(pod.model:GetPivot().Position.Y - Lab.origin.Y)}
    else
        packet.phase, packet.title, packet.mode = "lab_" .. Lab.state, "ЛАБОРАТОРИЯ-АЭС", "LAB"
        if Lab.state == "idle" then packet.hint = "Красная кнопка создаёт монстра. Он ударит в окно снаружи: стекло треснет, но комплекс не сломать. Полиция и ядерная кнопка на панелях у пульта."
        elseif Lab.state == "secured" then packet.hint = "Угроза снята. Синяя кнопка восстановит комплекс, не прерывая космические полёты."
        elseif Lab.policeState == "defeated" then packet.hint = "Монстр съел полицию. Жми ЯДЕРНУЮ кнопку у пульта и беги к ракете справа от капсул."
        elseif Lab.policeState == "fighting" then packet.hint = "Полиция стреляет, но монстр сильнее. Надень маску в бункере и готовься к эвакуации."
        elseif Lab.policeState == "dispatched" or Lab.policeState == "driving" then packet.hint = "Полиция уже в пути. Прячься в бункере или беги к капсулам."
        elseif Lab.alarmKind == "nuke" then packet.hint = "Протокол «Пепел»: беги к ракете справа от капсул и жми E. Она улетит, а база будет стёрта."
        else packet.hint = "Монстр стучит в стекло снаружи. Ограждение держит; надень маску в бункере или вызови полицию." end
    end
end
function Lab.initialize()
    Lab.map = world:WaitForChild("Laboratory")
    Lab.actorsFolder = Instance.new("Folder"); Lab.actorsFolder.Name = "LaboratoryActors"; Lab.actorsFolder.Parent = world
    Lab.fleet = Instance.new("Folder"); Lab.fleet.Name = "SpaceFlights"; Lab.fleet.Parent = world
    Lab.effectsFolder = Instance.new("Folder"); Lab.effectsFolder.Name = "LaboratoryEffects"; Lab.effectsFolder.Parent = world
    Lab.podTemplate = templates.laboratory.Capsules:FindFirstChild("Capsule_1"):Clone()
    Lab.laboratory, Lab.health, Lab.alarmLevel, Lab.policeKilled = true, CONFIG.lab.monsterHealth, 0, false
    Lab.resetAt, Lab.resetScheduled = nil, nil
    Lab.bindMap()
    task.spawn(function()
        local previous, brain, sync = os.clock(), 0, 0
        while world.Parent and not closing do
            local now = os.clock()
            local dt = math.min(now - previous, 0.15); previous = now
            Lab.clock = Lab.clock + dt; brain = brain + dt; sync = sync + dt
            Lab.updateFlights(dt)
            if brain >= 0.1 then
                -- Единственный тик лаборатории: tickLab сам зовёт угрозы, полицию, сирену, комбо и ядерный шаг.
                Lab.tickLab()
                brain = 0
            end
            if sync >= 0.5 then
                sync = 0
                for _, player in ipairs(Players:GetPlayers()) do
                    if player:GetAttribute("BlueMode") ~= "classic" then
                        if player:GetAttribute("BlueMode") == "laboratory" then
                            local _, _, root = characterParts(player)
                            if root and (root.Position.Y < Lab.origin.Y - 18 or horizontal(root.Position, Lab.origin) > 175) then Lab.enter(player) end
                        end
                        refreshHUD(player)
                    end
                end
            end
            task.wait(0.05)
        end
    end)
end
function Network.inLobby(player)
    if player:GetAttribute("BlueMode") ~= "classic" or player:GetAttribute("BluePlaying") then return false end
    local _, _, root = characterParts(player)
    if not root then return false end
    local p = root.Position - ORIGIN
    return math.abs(p.X) < 62 and p.Z > 147 and p.Z < 253 and p.Y > 30 and p.Y < 68
end
function Network.initialize()
    local catalog = {disasters = {}, shop = CONFIG.shop}
    for _, disaster in ipairs(disasters) do table.insert(catalog.disasters, {id = disaster.id, name = disaster.name, hint = disaster.hint, risk = disaster.risk or 3}) end
    Network.bridge.OnServerEvent:Connect(function(player, action, value)
        if closing or player.Parent ~= Players or type(action) ~= "string" or #action > 16 then return end
        local now = os.clock()
        local bucket = Network.requests[player] or {tokens = 6, at = now}
        bucket.tokens = math.min(6, bucket.tokens + (now - bucket.at) * 2)
        bucket.at = now
        Network.requests[player] = bucket
        if bucket.tokens < 1 then return end
        bucket.tokens = bucket.tokens - 1
        if action == "ready" then
            Network.ready[player] = true
            if now - (Network.catalogAt[player] or -20) > 8 then Network.catalogAt[player] = now; Network.bridge:FireClient(player, "catalog", catalog) end
            refreshHUD(player, true)
            return
        end
        local profile = Progress.profiles[player]
        if not Network.ready[player] or not profile or not profile.ready or profile.closing then return end
        if action == "laboratory" then
            if player:GetAttribute("BlueMode") == "classic" and not Network.inLobby(player) then Progress.notice(profile, "Сначала закончи обычный раунд и вернись в лобби."); refreshHUD(player, true); return end
            if player:GetAttribute("BlueMode") == "laboratory" then return end
            Lab.enter(player)
            return
        elseif action == "classic" then
            if player:GetAttribute("BlueMode") == "classic" then return end
            if player:GetAttribute("BlueMode") == "laboratory" and Lab.monster and Lab.monster.hp > 0 then Progress.notice(profile, "Пока монстр на свободе, путь спасения только через капсулу или ракету."); refreshHUD(player, true); return end
            if not characterParts(player) then return end
            Lab.releaseFlight(player)
            player:SetAttribute("BlueMode", "classic"); player:SetAttribute("BluePlaying", false); player:SetAttribute("BlueAFK", false)
            player.RespawnLocation = spawn
            lobbyTeleport(player, true); refreshHUD(player, true)
            return
        end
        if not Network.inLobby(player) then Progress.notice(profile, "Это действие доступно в безопасном лобби."); refreshHUD(player, true); return end
        if action == "buy" then
            if type(value) ~= "string" or #value > 32 then return end
            for _, item in ipairs(CONFIG.shop) do if item.id == value then Lobby.purchase(profile, item); break end end
        elseif action == "vote" then
            if phase ~= "vote" or player:GetAttribute("BlueAFK") or type(value) ~= "table" or value.epoch ~= Lobby.voteEpoch then return end
            local index = value.index
            if type(index) ~= "number" or index ~= index or index < 1 or index > #Lobby.options or index % 1 ~= 0 then return end
            Lobby.votes[player] = Lobby.options[index].id
            Lobby.updateVotes()
            Progress.notice(profile, "Голос принят: " .. Lobby.options[index].name)
        elseif action == "police" then
            if player:GetAttribute("BlueMode") ~= "laboratory" then return end
            Lab.callPolice(player, profile)
        elseif action == "nuke" then
            if player:GetAttribute("BlueMode") ~= "laboratory" then return end
            Lab.callNuke(player, profile)
        elseif action == "afk" then
            local afk = not player:GetAttribute("BlueAFK")
            player:SetAttribute("BlueAFK", afk); Lobby.votes[player] = nil; Lobby.updateVotes()
            Progress.notice(profile, afk and "Пауза включена." or "Участие в раундах включено.")
        else return end
        refreshHUD(player, true)
    end)
    Network.folder:SetAttribute("Ready", true)
end
local function cleanup(refund)
    if Lobby.generator and Lobby.generator.prompt and Lobby.generator.prompt.Parent then Lobby.generator.prompt.Enabled = false end
    Lobby.generator = nil
    effects:ClearAllChildren()
    roundItems:ClearAllChildren()
    Lobby.supplyClaims = {}
    Threat.solids:ClearAllChildren()
    Threat.cover, Threat.alerts, Threat.slows, Threat.damage, Threat.sources = {}, {}, {}, {}, {}
    Threat.active, Threat.elapsed, Threat.scale, Threat.currentRisk = nil, 0, 1, nil
    restoreWeather()
    for _, player in ipairs(Players:GetPlayers()) do
        if player:GetAttribute("BlueMode") == "classic" then
            local profile = Progress.profiles[player]
            if refund and profile and profile.round and profile.round.serial == roundSerial then
                if profile.round.spentShield then profile.data.Shields = math.min(3, profile.data.Shields + 1) end
                if profile.round.boosted then profile.data.Boost = math.min(9, profile.data.Boost + 1) end
                Progress.notice(profile, "Раунд восстановлен. Потраченные в нём заряды возвращены.")
                profile.round = nil
                Progress.sync(profile)
            end
            player:SetAttribute("BluePlaying", false)
            player:SetAttribute("BlueFrozenUntil", nil)
            lobbyTeleport(player, true)
        end
    end
    participants = {}
end
local function rebuild(id)
    local template = assert(templates:FindFirstChild(id), "Missing map: " .. id)
    local nextArena = template:Clone()
    if arena then arena:Destroy() end
    arena = nextArena
    arena.Name = "Arena"
    arena.Parent = world
    released = 0
    currentMap = arena:GetAttribute("MapName")
    mapSpawns, mapDamage = {}, {}
    for _, p in ipairs(arena:GetDescendants()) do
        if p:IsA("BasePart") then
            if p.Name == "SpawnPoint" then table.insert(mapSpawns, p.Position) end
            if p:GetAttribute("MapDamage") then table.insert(mapDamage, p) end
        end
    end
    if #mapSpawns == 0 then table.insert(mapSpawns, ORIGIN + V(0, 1, 52)) end
    Threat.indexArena()
    Visual.applyMap(id)
    Lobby.installObjectives()
end
local function countdown(seconds, title, hint)
    for remaining = seconds, 1, -1 do
        if closing or not world.Parent then return end
        setHUD(title, hint, remaining, remaining / seconds)
        task.wait(1)
    end
end
local function runRound(disaster, secondary, mode)
    phase = "lobby"
    cleanup()
    modeName = mode == "double" and "ДВОЙНАЯ СТИХИЯ" or (mode == "night" and "ТЁМНАЯ НОЧЬ" or (currentRound == CYCLE and "ФИНАЛЬНЫЙ СУПЕРШТОРМ" or "КЛАССИКА"))
    local selected = Lobby.vote(disaster)
    if not selected then return false end
    roundSerial = roundSerial + 1
    rebuild(selected)
    local roster = {}
    local slot = 0
    for _, player in ipairs(Lobby.eligible()) do
        local character, humanoid, root = characterParts(player)
        if character then
            local shield = character:FindFirstChildOfClass("ForceField")
            if shield then shield:Destroy() end
            participants[player] = character
            roster[player] = character
            player:SetAttribute("BluePlaying", true)
            root.AssemblyLinearVelocity = V(0, 0, 0)
            root.AssemblyAngularVelocity = V(0, 0, 0)
            local row = math.floor(slot / #mapSpawns)
            local position = mapSpawns[slot % #mapSpawns + 1] + V((row % 3 - 1) * 2, 4, math.floor(row / 3) * 2)
            character:PivotTo(CFrame.new(position))
            Progress.prepare(player, humanoid, root, character)
            slot = slot + 1
        end
    end
    if slot == 0 then return false end
    Lobby.supplies()
    phase = "prepare"
    local headline = secondary and (disaster.name .. " + " .. secondary.name) or disaster.name
    local advice = secondary and (disaster.hint .. " / " .. secondary.hint) or disaster.hint
    countdown(PREPARE, "ПРИГОТОВЬСЯ: " .. headline, advice)
    if closing then return false end
    phase = "active"
    for _, p in ipairs(roundItems:GetDescendants()) do if p:IsA("ProximityPrompt") then p.Enabled = true end end
    if Lobby.generator then Lobby.generator.prompt.Enabled = true end
    Threat.scale = (mode == "double" and 0.82 or 1) * (currentRound <= 3 and 0.88 or 1)
    Threat.currentRisk = math.max(disaster.risk or 3, secondary and secondary.risk or 1)
    local duration = disaster.duration or (mode == "double" and 50 or (mode == "night" and 46 or ROUND_SECONDS))
    local contexts = {makeContext(disaster)}
    if secondary then table.insert(contexts, makeContext(secondary)) end
    for _, ctx in ipairs(contexts) do
        ctx.duration = duration
        local handler = assert(handlers[ctx.disaster.id], "Missing disaster handler")
        if handler.start then handler.start(ctx) end
    end
    if mode == "night" then Lighting.ClockTime = 0.5; Lighting.Brightness = 0.65 end
    local started, previous, lastSecond, lastHUD = os.clock(), os.clock(), -1, 0
    local elapsed = 0
    while world.Parent and not closing and elapsed < duration do
        local now = os.clock()
        local dt = math.min(now - previous, 0.3)
        previous = now
        elapsed = now - started
        Threat.frame, Threat.elapsed, Threat.alerts = Threat.frame + 1, elapsed, {}
        for _, ctx in ipairs(contexts) do
            ctx.time = elapsed
            Threat.active = ctx.disaster
            handlers[ctx.disaster.id].update(ctx, dt)
            updateEffects(ctx, dt)
        end
        eachAlive(function(_, humanoid, root)
            local point = root.Position - ORIGIN
            if point.Y < -12 or math.abs(point.X) > 91 or math.abs(point.Z) > 91 then humanoid.Health = 0 end
            for _, hazard in ipairs(mapDamage) do
                if hazard.Parent then
                    local p = hazard.CFrame:PointToObjectSpace(root.Position)
                    if math.abs(p.X) < hazard.Size.X / 2 + 1 and math.abs(p.Z) < hazard.Size.Z / 2 + 1 and p.Y > -2 and p.Y < 5 then hurt(humanoid, hazard:GetAttribute("MapDamage") * dt, "Лава на карте") end
                end
            end
        end)
        Threat.applyMovement()
        Progress.tick(dt)
        Lobby.tickObjectives(dt)
        Lobby.settleSupplies(dt)
        Lobby.autoCollect()
        local remaining = math.max(0, math.ceil(duration - elapsed))
        if remaining ~= lastSecond or now - lastHUD >= 0.4 then
            local liveAdvice = contexts[1].data.liveHint or disaster.hint
            if secondary then liveAdvice = liveAdvice .. " / " .. (contexts[2].data.liveHint or secondary.hint) end
            setHUD(headline, liveAdvice, remaining, remaining / duration)
            lastSecond, lastHUD = remaining, now
        end
        if elapsed > 3 and aliveCount() == 0 then break end
        task.wait(0.15)
    end
    if closing then return false end
    local survivors = 0
    local winners = {}
    eachAlive(function(player) winners[player] = true; survivors = survivors + 1 end)
    local bestScore, candidates = -1, {}
    for player in pairs(winners) do
        local profile = Progress.profiles[player]
        local score = profile and profile.round and (100 + profile.round.crates * 12 + profile.round.support * 8 + math.max(0, 30 - math.floor(profile.round.damageTaken / 5))) or 0
        if score > bestScore then bestScore, candidates = score, {player}
        elseif score == bestScore then table.insert(candidates, player) end
    end
    local mvp = #candidates > 0 and candidates[rng:NextInteger(1, #candidates)] or nil
    for player in pairs(roster) do
        local profile = Progress.profiles[player]
        if profile and profile.ready and not profile.closing and player.Parent == Players then
            local data = profile.data
            Progress.day(profile)
            local coins, xp = 10, 18
            if winners[player] then
                data.Wins, data.Streak = data.Wins + 1, data.Streak + 1
                data.Best = math.max(data.Best, data.Streak)
                data.Daily.wins = data.Daily.wins + 1
                cycleWins[player] = (cycleWins[player] or 0) + 1
                if disaster.id == "superstorm" then data.StormWins = data.StormWins + 1 end
                if currentRound == CYCLE and cycleWins[player] == CYCLE then data.Cycles = data.Cycles + 1 end
                coins, xp = (mode == "double" and 55 or 40) + math.min(data.Streak * 2, 20), 65
                for _, ctx in ipairs(contexts) do
                    if not data.Disasters[ctx.disaster.id] then
                        data.Disasters[ctx.disaster.id] = true
                        coins, xp = coins + 15, xp + 10
                        Progress.notice(profile, "Новая запись в кодексе: " .. ctx.disaster.name .. ". +15 монет, +10 XP.")
                    end
                end
                if player == mvp then coins, xp = coins + 12, xp + 10; Progress.notice(profile, "Лучший выживший раунда! Бонус: +12 монет, +10 XP.") end
            else
                data.Streak, cycleWins[player] = 0, 0
            end
            if profile.round and profile.round.boosted then coins = coins * 2 end
            Progress.reward(profile, coins, xp)
            Progress.notice(profile, (winners[player] and "Раунд пройден! " or "За участие: ") .. "+" .. coins .. " монет, +" .. xp .. " XP")
            profile.round = nil
        end
    end
    phase = "results"
    cleanup()
    local resultTitle = survivors > 0 and "СТИХИЯ ПОЗАДИ" or "СТИХИЯ ОКАЗАЛАСЬ СИЛЬНЕЕ"
    local hint = "Выжило игроков: " .. survivors .. (mvp and (". Лучший выживший: " .. mvp.DisplayName .. ".") or ". Следующий раунд даст новый шанс.")
    if currentRound == CYCLE then resultTitle = "ЦИКЛ ЗАВЕРШЁН"; hint = "20 раундов позади. Впереди новые карты и новый порядок бедствий!" end
    countdown(6, resultTitle, hint)
    return true
end

Lab.initialize()
Progress.initStorage()
Lobby.initialize()
Network.initialize()
Players.PlayerAdded:Connect(function(player) task.spawn(setupPlayer, player) end)
Players.PlayerRemoving:Connect(function(player)
    Lab.releaseFlight(player)
    local profile = Progress.profiles[player]
    if profile then
        if participants[player] then profile.data.Streak = 0 end
        profile.closing = true
        if profile.ready then
            task.spawn(function()
                Progress.save(profile, true)
                if Progress.profiles[player] == profile then Progress.profiles[player] = nil end
            end)
        end
    end
    participants[player], boundPlayers[player], cycleWins[player], Lobby.votes[player] = nil, nil, nil, nil
    Threat.sources[player], Threat.slows[player], Threat.damage[player], Threat.alerts[player] = nil, nil, nil, nil
    Network.ready[player], Network.sentAt[player], Network.signature[player], Network.requests[player], Network.catalogAt[player] = nil, nil, nil, nil, nil
    Lobby.updateVotes()
end)
for _, player in ipairs(Players:GetPlayers()) do task.spawn(setupPlayer, player) end
task.spawn(function()
    while world.Parent and not closing do
        for _, profile in pairs(Progress.profiles) do
            if profile.ready and profile.writable and not profile.closing and not profile.saving and os.clock() >= (profile.nextSave or math.huge) then
                profile.nextSave = os.clock() + CONFIG.autosaveSeconds + rng:NextNumber(-5, 5)
                task.spawn(Progress.save, profile, false)
            end
        end
        task.wait(5)
    end
end)
game:BindToClose(function()
    closing = true
    local pending = 0
    for _, profile in pairs(Progress.profiles) do
        profile.closing = true
        pending = pending + 1
        task.spawn(function()
            local deadline = os.clock() + 15
            while not profile.ready and os.clock() < deadline do task.wait(0.1) end
            Progress.save(profile, true)
            pending = pending - 1
        end)
    end
    local deadline = os.clock() + 25
    while pending > 0 and os.clock() < deadline do task.wait(0.1) end
end)

while world.Parent and not closing do
    while #Lobby.eligible() == 0 and world.Parent and not closing do
        phase = "lobby"
        setHUD("ДОМ НА ГРАНИ " .. CONFIG.version, "Ожидание готовых игроков. Если включена пауза, отключи её у терминала AFK.", 0, 1)
        task.wait(1)
    end
    if not world.Parent or closing then break end
    cycleWins = {}
    local pool, finale = {}, nil
    for _, disaster in ipairs(disasters) do
        if disaster.id == "superstorm" then finale = disaster else table.insert(pool, disaster) end
    end
    for i = #pool, 2, -1 do
        local j = rng:NextInteger(1, i)
        pool[i], pool[j] = pool[j], pool[i]
    end
    for i = 1, math.min(3, CYCLE - 1) do
        for j = i, #pool do
            if (pool[j].risk or 3) <= 3 then pool[i], pool[j] = pool[j], pool[i]; break end
        end
    end
    local deck = {}
    for i = 1, CYCLE - 1 do deck[i] = pool[i] end
    deck[CYCLE] = assert(finale, "Missing finale")
    for index, disaster in ipairs(deck) do
        if #Players:GetPlayers() == 0 or not world.Parent or closing then break end
        currentRound = index
        local mode, secondary = "classic", nil
        if index < CYCLE and index % 5 == 0 then
            mode = "double"
            local alternatives = {}
            for _, other in ipairs(pool) do
                if other.id ~= disaster.id and other.family ~= disaster.family and not (other.terrainChange and disaster.terrainChange) then table.insert(alternatives, other) end
            end
            secondary = alternatives[rng:NextInteger(1, #alternatives)]
        elseif index % 7 == 0 then mode = "night" end
        local success, result
        repeat
            while #Lobby.eligible() == 0 and #Players:GetPlayers() > 0 and world.Parent and not closing do
                phase = "lobby"
                setHUD("ОЖИДАНИЕ ИГРОКОВ", "Цикл сохранён. Отключи AFK или дождись возрождения, чтобы продолжить.", 0, 1)
                task.wait(1)
            end
            if closing or not world.Parent or #Players:GetPlayers() == 0 then break end
            success, result = xpcall(function() return runRound(disaster, secondary, mode) end, debug.traceback)
        until not success or result ~= false
        if closing or not world.Parent or #Players:GetPlayers() == 0 then break end
        if not success then
            warn("[BlueHouse20] " .. tostring(result))
            phase = "lobby"
            cleanup(true)
            Lobby.updateVotes()
            setHUD("ВОССТАНОВЛЕНИЕ РАУНДА", "Арена будет восстановлена. Подробности в Output.", 0, 0)
            task.wait(4)
        elseif result == false then break
        end
    end
end
cleanup()
tint:Destroy()
bloom:Destroy()
Network.folder:Destroy()
]====]
local CLIENT = [====[
-- Client-only HUD and visual LOD. Gameplay, purchases and rewards stay on the server.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local StarterGui = game:GetService("StarterGui")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Debris = game:GetService("Debris")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local old = playerGui:FindFirstChild("BlueHouseHUD")
if old then old:Destroy() end
local C = Color3.fromRGB
local function make(class, properties, parent)
    local object = Instance.new(class)
    for key, value in pairs(properties or {}) do object[key] = value end
    object.Parent = parent
    return object
end
local function roundCorners(object, radius)
    make("UICorner", {CornerRadius = UDim.new(0, radius or 8)}, object)
end
local function label(parent, text, size, color)
    return make("TextLabel", {Text = text or "", BackgroundTransparency = 1, BorderSizePixel = 0, Font = Enum.Font.GothamMedium, TextSize = size or 12, TextColor3 = color or C(218, 231, 246), TextWrapped = false, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left}, parent)
end
local gui = make("ScreenGui", {Name = "BlueHouseHUD", ResetOnSpawn = false, DisplayOrder = 7, ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets, SafeAreaCompatibility = Enum.SafeAreaCompatibility.None, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, playerGui)
local root = make("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Active = false}, gui)
local header = make("Frame", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.fromOffset(520, 54), BackgroundColor3 = C(12, 25, 42), BackgroundTransparency = 0.15, BorderSizePixel = 0}, root)
roundCorners(header, 9)
make("UIStroke", {Color = C(108, 149, 192), Transparency = 0.7, Thickness = 1}, header)
local title = label(header, "Подключение к игре...", 15, C(239, 245, 253))
title.Font = Enum.Font.GothamBold
title.Position, title.Size = UDim2.fromOffset(12, 7), UDim2.new(1, -116, 0, 20)
local summary = label(header, "Компактный интерфейс", 10, C(158, 189, 218))
summary.Position, summary.Size = UDim2.fromOffset(12, 30), UDim2.new(1, -116, 0, 14)
local timer = label(header, "--", 23, C(142, 191, 255))
timer.Font, timer.TextXAlignment = Enum.Font.GothamBold, Enum.TextXAlignment.Center
timer.AnchorPoint, timer.Position, timer.Size = Vector2.new(1, 0), UDim2.new(1, -49, 0, 9), UDim2.fromOffset(43, 31)
local menuButton = make("TextButton", {Text = "...", Font = Enum.Font.GothamBold, TextSize = 23, TextColor3 = C(222, 237, 255), BackgroundColor3 = C(39, 67, 103), BorderSizePixel = 0, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -4, 0, 4), Size = UDim2.fromOffset(44, 44), AutoButtonColor = true, Selectable = true}, header)
roundCorners(menuButton, 7)
local healthTrack = make("Frame", {Position = UDim2.new(0, 12, 1, -4), Size = UDim2.new(1, -128, 0, 2), BackgroundColor3 = C(43, 65, 78), BorderSizePixel = 0}, header)
local healthFill = make("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(112, 211, 169), BorderSizePixel = 0}, healthTrack)
local tip = label(root, "", 11, C(204, 222, 239))
tip.AnchorPoint, tip.TextXAlignment, tip.TextWrapped = Vector2.new(0.5, 0), Enum.TextXAlignment.Center, true
tip.BackgroundColor3, tip.BackgroundTransparency, tip.Visible = C(11, 23, 39), 0.18, false
roundCorners(tip, 6)
local toast = label(root, "", 11, C(249, 218, 151))
toast.AnchorPoint, toast.TextXAlignment, toast.Visible = Vector2.new(0.5, 0), Enum.TextXAlignment.Center, false
toast.TextStrokeTransparency = 0.55
local drawer = make("Frame", {AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = C(13, 25, 41), BackgroundTransparency = 0.04, BorderSizePixel = 0, Visible = false, ClipsDescendants = true}, root)
roundCorners(drawer, 9)
make("UIStroke", {Color = C(94, 137, 185), Thickness = 1, Transparency = 0.5}, drawer)
local tabs = make("Frame", {Size = UDim2.new(1, -12, 0, 44), Position = UDim2.fromOffset(6, 0), BackgroundTransparency = 1}, drawer)
local search = make("TextBox", {PlaceholderText = "Найти бедствие...", Text = "", ClearTextOnFocus = false, Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = C(222, 235, 249), PlaceholderColor3 = C(125, 149, 178), BackgroundColor3 = C(24, 42, 65), BorderSizePixel = 0, Position = UDim2.fromOffset(10, 48), Size = UDim2.new(1, -20, 0, 40), Visible = false}, drawer)
roundCorners(search, 6)
local rows = make("ScrollingFrame", {Position = UDim2.fromOffset(10, 48), Size = UDim2.new(1, -20, 1, -56), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = C(101, 149, 210), ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(), Active = true}, drawer)
make("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 7)}, rows)
local state = {phase = "lobby", title = "Подключение к игре...", round = 0, total = 20, seconds = 0, playing = false, ready = false, stats = {}, quests = {}, votes = {}}
local catalog = {disasters = {}, shop = {}}
local bridge, world, humanoid, spectating = nil, nil, nil, nil
local activeTab, opened, qualityMode = "game", false, "auto"
local compact, lowQuality, headerHeight = true, true, 52
local playerListSuppressed, previousPlayerList = false, true
local tipUntil, toastUntil, lastNotice, lastMenuKey = 0, 0, nil, ""
local frameEMA, fps, slowFor, fastFor = 1 / 60, 60, 0, 0
local qualityLabel, tabButtons = nil, {}
local renderMenu, updateHeader, layout
local Space = {view = "flight", folder = nil, stars = {}, walls = {}, lands = {}, travel = 0, saved = nil, mode = nil, lastCamera = nil, seated = false}
local function count(values)
    local n = 0; for _, value in pairs(values or {}) do if value == true then n = n + 1 end end; return n
end
local function fold(text)
    local result = {}
    for _, code in utf8.codes(string.lower(text)) do
        if code >= 1040 and code <= 1071 then code = code + 32 elseif code == 1025 then code = 1105 end
        table.insert(result, utf8.char(code))
    end
    return table.concat(result)
end
local function showToast(text, duration)
    toast.Text = text or ""; toastUntil = os.clock() + math.min(duration or 2.8, 3.2)
end
local function send(action, value)
    if bridge then bridge:FireServer(action, value) else showToast("Подключение ещё не завершено.") end
end
local function restoreCamera()
    spectating = nil
    local camera = workspace.CurrentCamera
    local character = player.Character
    local own = character and character:FindFirstChildOfClass("Humanoid")
    if camera and own then camera.CameraType = Enum.CameraType.Custom; camera.CameraSubject = own end
end
local function spectateNext()
    if state.playing then return end
    local choices = {}
    for _, other in ipairs(Players:GetPlayers()) do
        local char = other.Character; local hum = char and char:FindFirstChildOfClass("Humanoid")
        if other ~= player and other:GetAttribute("BluePlaying") and hum and hum.Health > 0 then table.insert(choices, other) end
    end
    table.sort(choices, function(a, b) return a.UserId < b.UserId end)
    if #choices == 0 then restoreCamera(); showToast("Сейчас не за кем наблюдать."); return end
    local index = table.find(choices, spectating) or 0
    spectating = choices[index % #choices + 1]
    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    workspace.CurrentCamera.CameraSubject = spectating.Character:FindFirstChildOfClass("Humanoid")
    showToast("Наблюдение: " .. spectating.DisplayName)
end
local function setOpen(value)
    opened = value; drawer.Visible = value; menuButton.Text = value and "X" or "..."
    if not value then search:ReleaseFocus() end
    if value then lastMenuKey = ""; renderMenu() end
    layout()
end
local function textRow(text, height, color)
    local row = label(rows, text, 12, color)
    row.TextWrapped, row.TextTruncate = true, Enum.TextTruncate.None
    row.Size = UDim2.new(1, -5, 0, height or 48)
    return row
end
local function actionRow(text, callback, enabled, height)
    local button = make("TextButton", {Text = text, TextWrapped = true, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = enabled == false and C(115, 133, 155) or C(226, 238, 251), BackgroundColor3 = enabled == false and C(24, 35, 50) or C(34, 61, 94), BorderSizePixel = 0, Size = UDim2.new(1, -5, 0, height or 48), AutoButtonColor = enabled ~= false, Selectable = enabled ~= false}, rows)
    roundCorners(button, 6)
    button.Activated:Connect(function() if enabled ~= false then callback() end end)
    return button
end
local function menuKey()
    local data = state.stats or {}
    local questKey = ""
    for _, quest in ipairs(state.quests or {}) do questKey = questKey .. quest.id .. tostring(quest.current) .. tostring(quest.claimed) end
    local voteKey = ""
    for _, option in ipairs(state.votes or {}) do voteKey = voteKey .. option.id .. tostring(option.count) end
    return table.concat({activeTab, tostring(state.ready), tostring(state.inLobby), tostring(state.playing), tostring(state.round), state.gameMode or "classic", state.map or "", state.phase or "", state.title or "", state.hint or "", state.lab and state.lab.police or "", tostring(state.lab and state.lab.monsterHealth), tostring(state.afk), tostring(state.voteId), tostring(data.coins), tostring(data.level), tostring(data.shields), tostring(data.boost), tostring(count(data.owned)), tostring(count(data.mastered)), data.saveStatus or "", questKey, voteKey, qualityMode, search.Text, Space.view, tostring(#catalog.disasters)}, "|")
end
renderMenu = function()
    if not opened then return end
    local key = menuKey()
    if key == lastMenuKey then return end
    lastMenuKey = key
    for _, child in ipairs(rows:GetChildren()) do if child:IsA("GuiObject") then child:Destroy() end end
    qualityLabel = nil
    search.Visible = activeTab == "codex"
    rows.Position = UDim2.fromOffset(10, search.Visible and 94 or 48)
    rows.Size = UDim2.new(1, -20, 1, search.Visible and -102 or -56)
    for id, button in pairs(tabButtons) do button.BackgroundColor3 = id == activeTab and C(48, 88, 139) or C(21, 36, 55) end
    local data = state.stats or {}
    if activeTab == "game" then
        textRow((state.title or "") .. "\n" .. (state.hint or ""), 72, C(216, 232, 246))
        textRow(string.format("Монеты: %d | Уровень: %d | Выживания: %d\n%s", data.coins or 0, data.level or 1, data.wins or 0, data.saveStatus or "Загрузка профиля..."), 68, C(161, 192, 218))
        if state.gameMode == "space" then
            textRow("Капсула продолжает полёт без ограничения времени. Возврат возможен только по твоему выбору.", 62, C(160, 203, 228))
            local policeStatus = {none = "не вызвана", dispatched = "выезжает", driving = "в пути", fighting = "ведёт бой", defeated = "уничтожена монстром", secured = "монстр уничтожен"}
            textRow("Полиция: " .. (policeStatus[state.lab and state.lab.police] or "на связи") .. ".\nОбъект-13: пули не берут. / ракета: " .. tostring(state.lab and state.lab.rocket or "none") .. " / заряд: " .. tostring(state.lab and state.lab.nuke or "none"), 48, C(165, 202, 231))
            actionRow(Space.view == "laboratory" and "Вернуть камеру к капсуле" or "Посмотреть на лабораторию и полицию", function()
                Space.view = Space.view == "laboratory" and "flight" or "laboratory"
                Space.lastCamera = nil; lastMenuKey = ""; renderMenu(); updateHeader()
            end, true)
            actionRow("Вернуться в лабораторию", function() send("laboratory"); setOpen(false) end, state.ready)
            actionRow("Перейти к обычному выживанию", function() send("classic"); setOpen(false) end, state.ready)
        elseif state.gameMode == "laboratory" then
            textRow("Это постоянная карта: без случайных бедствий, раундов и отсчёта. Эксперимент запускается красной кнопкой в комплексе. Монстр бьёт в стекло снаружи, стекло трещит, но лаборатория неуязвима.", 80, C(160, 203, 228))
            local lab = state.lab or {}
            textRow("Тревога: " .. (lab.alarm ~= nil and lab.alarm ~= "none" and tostring(lab.alarm) or "СПОКОЙНО") .. " / " .. tostring(lab.alarmText or "Периметр чист.") .. "\nЩит комплекса: " .. tostring(lab.shield or 100) .. "% / Полиция: " .. tostring(lab.police or "none"), 62, C(217, 188, 170))
            if lab.threat then textRow("Полиция: " .. tostring(lab.threat), 34, C(168, 204, 232)) end
            actionRow("Вызвать полицию / задавить монстра", function() send("police") end, state.ready and lab.state == "monster" and lab.police == "none", 40)
            actionRow("ЯДЕРНАЯ БОМБА / ракета спасения", function() send("nuke") end, state.ready and lab.state == "monster" and lab.rocket == "none", 40)
            actionRow("Обычное выживание / другие карты", function() send("classic"); setOpen(false) end, state.ready and state.lab and state.lab.canLeave)
            if state.lab and not state.lab.canLeave then textRow("Монстр на свободе. Спасись в капсуле, спрячься в бункере или жми ядерную кнопку и беги к ракете.", 52, C(234, 190, 123)) end
        elseif state.phase == "vote" then
            for index, option in ipairs(state.votes or {}) do
            actionRow(option.name .. "  /  " .. option.count .. " голосов", function() send("vote", {index = index, epoch = state.voteId}) end, state.ready and state.inLobby and not state.afk)
            end
        end
        if not state.gameMode or state.gameMode == "classic" then
            actionRow("Лаборатория-АЭС / без таймера", function() send("laboratory"); setOpen(false) end, state.ready and state.inLobby and not state.playing)
            actionRow(state.afk and "Вернуться к раундам" or "Включить паузу / AFK", function() send("afk") end, state.ready and state.inLobby and not state.playing)
        end
        if not state.playing and (not state.gameMode or state.gameMode == "classic") then
            actionRow("Наблюдать за следующим игроком", spectateNext, true)
            actionRow("Вернуть свою камеру", restoreCamera, true)
        end
        textRow("Меню: кнопка ... или M. В мире: E / нажатие подсказки. Меню автоматически закрывается перед раундом.", 54, C(137, 164, 192))
    elseif activeTab == "shop" then
        textRow("Монеты: " .. (data.coins or 0) .. (state.playing and "\nПокупки доступны только в лобби." or "\nПостоянные вещи включаются сами. Заряды расходуются в раундах."), 52, C(226, 207, 158))
        for _, item in ipairs(catalog.shop) do
            local owned = item.kind == "permanent" and data.owned and data.owned[item.id]
            local suffix = owned and "КУПЛЕНО" or (item.cost .. " монет")
            actionRow(item.name .. " / " .. suffix .. "\n" .. item.description, function() send("buy", item.id) end, state.ready and state.inLobby and not state.playing and not owned, 72)
        end
    elseif activeTab == "quests" then
        textRow("Ежедневные задания. Награды выдаются автоматически.", 38, C(174, 199, 221))
        for _, quest in ipairs(state.quests or {}) do
            textRow((quest.claimed and "[OK] " or "") .. quest.name .. "\n" .. quest.current .. "/" .. quest.goal .. "  /  +" .. quest.reward .. " монет", 54, quest.claimed and C(118, 214, 169) or C(213, 228, 245))
        end
    elseif activeTab == "codex" then
        local query, shown = fold(search.Text), 0
        textRow("Изучено: " .. count(data.mastered) .. "/" .. #catalog.disasters .. ". Запись открывается после выживания.", 38, C(166, 195, 219))
        for _, disaster in ipairs(catalog.disasters) do
            if query == "" or string.find(fold(disaster.name), query, 1, true) then
                shown = shown + 1
                local known = data.mastered and data.mastered[disaster.id]
                textRow((known and "[OK] " or "") .. disaster.name .. " / " .. disaster.risk .. ":5\n" .. disaster.hint, 76, known and C(153, 220, 192) or C(193, 210, 230))
            end
        end
        if shown == 0 then textRow("Ничего не найдено.", 44) end
    else
        textRow("На телефоне экономичный режим включается автоматически. Опасные объекты и предупреждения не скрываются.", 62, C(178, 205, 227))
        local names = {auto = "Автоматически", low = "Экономичный", high = "Подробный"}
        for _, id in ipairs({"auto", "low", "high"}) do
            actionRow((qualityMode == id and "[X] " or "[ ] ") .. names[id], function() qualityMode = id; lastMenuKey = ""; renderMenu() end, true)
        end
        qualityLabel = textRow("", 44, C(145, 190, 216))
        actionRow("Закрыть меню", function() setOpen(false) end, true)
    end
end
for index, entry in ipairs({{"game", "Игра"}, {"shop", "Магазин"}, {"quests", "Цели"}, {"codex", "Кодекс"}, {"settings", "Графика"}}) do
    local button = make("TextButton", {Text = entry[2], Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = C(212, 230, 248), BackgroundColor3 = C(21, 36, 55), BorderSizePixel = 0, Position = UDim2.fromScale((index - 1) / 5, 0), Size = UDim2.new(0.2, -2, 0, 44), AutoButtonColor = false, Selectable = true}, tabs)
    tabButtons[entry[1]] = button
    button.Activated:Connect(function() activeTab = entry[1]; rows.CanvasPosition = Vector2.zero; lastMenuKey = ""; renderMenu(); layout() end)
end
layout = function()
    local area = root.AbsoluteSize
    if area.X < 1 or area.Y < 1 then return end
    compact = UserInputService.TouchEnabled or GuiService.ViewportDisplaySize == Enum.DisplaySize.Small or area.Y < 520 or area.X < 640
    if compact and not playerListSuppressed then
        local success = pcall(function()
            previousPlayerList = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
        end)
        if success then playerListSuppressed = true end
    elseif not compact and playerListSuppressed then
        local success = pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, previousPlayerList) end)
        if success then playerListSuppressed = false end
    end
    headerHeight = compact and 52 or 60
    local width = math.min(area.X - 20, compact and 520 or 620)
    header.Size = UDim2.fromOffset(math.max(220, width), headerHeight)
    title.TextSize = compact and 14 or 17
    summary.TextSize = compact and 10 or 12
    summary.Position = UDim2.fromOffset(12, compact and 30 or 35)
    menuButton.Position = UDim2.new(1, -4, 0, (headerHeight - 44) / 2)
    local portrait = area.X < area.Y
    local drawerWidth = math.min(portrait and area.X - 20 or area.X * 0.5, 380)
    local drawerHeight = math.min(360, area.Y - headerHeight - 30, area.Y * (portrait and 0.58 or 0.72))
    drawer.Size = UDim2.fromOffset(math.max(220, drawerWidth), math.max(112, drawerHeight))
    drawer.Position = UDim2.new(0.5, 0, 0, headerHeight + 14)
    tip.Size, tip.Position = UDim2.fromOffset(width - 12, 29), UDim2.new(0.5, 0, 0, headerHeight + 12)
    toast.Size = UDim2.fromOffset(width - 12, 22)
    toast.Position = UDim2.new(0.5, 0, 0, headerHeight + (tip.Visible and 44 or 12))
end
updateHeader = function()
    title.Text = (state.title or "ДОМ НА ГРАНИ"):gsub("^ПРИГОТОВЬСЯ: ", "")
    timer.Visible = not state.unlimited
    title.Size = UDim2.new(1, state.unlimited and -64 or -116, 0, 20)
    summary.Size = UDim2.new(1, state.unlimited and -64 or -116, 0, 14)
    timer.Text = (state.seconds or 0) > 0 and tostring(state.seconds) or "--"
    timer.TextColor3 = (state.seconds or 0) > 0 and state.seconds <= 10 and C(242, 186, 118) or C(142, 191, 255)
    local hp, maximum = humanoid and humanoid.Health or 0, humanoid and humanoid.MaxHealth or 100
    healthFill.Size = UDim2.fromScale(math.clamp(hp / math.max(1, maximum), 0, 1), 1)
    healthFill.BackgroundColor3 = hp < maximum * 0.35 and C(242, 140, 109) or C(112, 211, 169)
    healthTrack.Visible = state.gameMode ~= "space"
    if state.gameMode == "space" then
        local distance = state.flight and state.flight.distance or 0
        if Space.view == "laboratory" then
            title.Text = "КАМЕРА ЛАБОРАТОРИИ"
            summary.Text = "Объект-13 неуязвим / полиция на связи"
        else summary.Text = "Путь: " .. distance .. " студов / без таймера" end
        summary.TextColor3 = C(161, 203, 234)
    elseif state.gameMode == "laboratory" then
        local health = state.lab and state.lab.monsterHealth or 0
        local alarm = state.lab and state.lab.alarm or "none"
        local alarmText = alarm == "monster" and "ТРЕВОГА 1: шорох" or (alarm == "breach" and "ТРЕВОГА 2: стекло треснуло" or (alarm == "police" and "ТРЕВОГА 3: полиция" or (alarm == "nuke" and "ТРЕВОГА 4: ПЕПЕЛ" or "Периметр чист")))
        local shielded = player:GetAttribute("BlueSheltered") and " / МАСКА" or ""
        local nukeState = state.lab and state.lab.nuke or "none"
        if nukeState == "falling" then
            summary.Text = "ЯДЕРНЫЙ ЗАРЯД В ВОЗДУХЕ / спасайся ракетой"
            summary.TextColor3 = C(255, 102, 84)
        elseif state.lab and state.lab.rocket ~= "none" then
            summary.Text = "РАКЕТА СПАСЕНИЯ ГОТОВА / жми E у площадки справа"
            summary.TextColor3 = C(255, 186, 128)
        else
            summary.Text = "HP " .. math.ceil(hp) .. " / " .. alarmText .. (health > 0 and " / ОБЪЕКТ-13: ПУЛИ НЕ БЕРУТ" or "") .. shielded
            summary.TextColor3 = health > 0 and C(243, 188, 123) or C(151, 210, 185)
        end
    elseif state.playing then
        local condition = state.alert and string.format("УДАР %.1fс", state.alert) or (state.protection or "")
        summary.Text = string.format("%d/%d | HP %d | %s", state.round or 1, state.total or 20, math.ceil(hp), condition)
        summary.TextColor3 = state.alert and C(255, 192, 126) or C(158, 193, 216)
    else summary.Text = state.afk and "ПАУЗА / вернись через меню" or (state.phase == "vote" and "Голосование доступно в меню" or "Лобби / магазин и задания в меню") end
end
menuButton.Activated:Connect(function() setOpen(not opened) end)
search:GetPropertyChangedSignal("Text"):Connect(function() rows.CanvasPosition = Vector2.zero; lastMenuKey = ""; renderMenu() end)
root:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
GuiService:GetPropertyChangedSignal("ViewportDisplaySize"):Connect(layout)
UserInputService:GetPropertyChangedSignal("TouchEnabled"):Connect(layout)
UserInputService.InputBegan:Connect(function(input, processed)
    if processed or UserInputService:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.M or input.KeyCode == Enum.KeyCode.ButtonY then setOpen(not opened)
    elseif input.KeyCode == Enum.KeyCode.Escape and opened then setOpen(false) end
end)
local characterConnections = {}
local function bindCharacter(character)
    for _, connection in ipairs(characterConnections) do connection:Disconnect() end
    characterConnections = {}
    local nextHumanoid = character:WaitForChild("Humanoid", 10)
    if player.Character ~= character then return end
    humanoid = nextHumanoid
    if humanoid then
        table.insert(characterConnections, humanoid.HealthChanged:Connect(updateHeader))
        table.insert(characterConnections, humanoid:GetPropertyChangedSignal("MaxHealth"):Connect(updateHeader))
    end
    restoreCamera(); updateHeader()
end
player.CharacterAdded:Connect(bindCharacter)
if player.Character then task.spawn(bindCharacter, player.Character) end
layout(); updateHeader()

function Space.build()
    if Space.folder then return end
    Space.folder = make("Folder", {Name = "BlueLocalSpace"}, workspace)
    local function spacePart(name, size, color, material, transparency)
        return make("Part", {Name = name, Size = size, Color = color, Material = material or Enum.Material.SmoothPlastic, Transparency = transparency or 0, Anchored = true, CanCollide = false, CanTouch = false, CanQuery = false, CastShadow = false}, Space.folder)
    end
    for _, offset in ipairs({Vector3.new(900, 0, 0), Vector3.new(-900, 0, 0), Vector3.new(0, 900, 0), Vector3.new(0, -900, 0), Vector3.new(0, 0, 900), Vector3.new(0, 0, -900)}) do
        local size = math.abs(offset.X) > 0 and Vector3.new(4, 1805, 1805) or (math.abs(offset.Y) > 0 and Vector3.new(1805, 4, 1805) or Vector3.new(1805, 1805, 4))
        table.insert(Space.walls, {part = spacePart("DeepSpace", size, C(3, 7, 17)), offset = offset})
    end
    local random = Random.new(913)
    for i = 1, (UserInputService.TouchEnabled and 70 or 125) do
        local radius = random:NextNumber(0.55, 1.8)
        local p = spacePart("Star", Vector3.new(radius, radius, radius), i % 6 == 0 and C(243, 216, 168) or C(177, 208, 249), Enum.Material.Neon)
        p.Shape = Enum.PartType.Ball
        table.insert(Space.stars, {part = p, offset = Vector3.new(random:NextNumber(-780, 780), random:NextNumber(-500, 500), random:NextNumber(-800, 800))})
    end
    Space.planet = spacePart("Earth", Vector3.new(650, 650, 650), C(42, 100, 153), Enum.Material.SmoothPlastic)
    Space.planet.Shape = Enum.PartType.Ball
    Space.atmosphere = spacePart("EarthAtmosphere", Vector3.new(678, 678, 678), C(109, 181, 232), Enum.Material.Neon, 0.91)
    Space.atmosphere.Shape = Enum.PartType.Ball
    for i = 1, 13 do
        local p = spacePart("Continent", Vector3.new(55 + i % 4 * 17, 8, 45 + i % 3 * 22), i % 3 == 0 and C(153, 156, 112) or C(79, 130, 116))
        p.Shape = Enum.PartType.Ball
        table.insert(Space.lands, {part = p, latitude = math.sin(i * 1.7) * 0.65, longitude = -1.5 + i * 0.23})
    end
end
function Space.environment(mode)
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
    local post = Lighting:FindFirstChild("BlueHouseWeather")
    if mode == "classic" then
        if Space.mode and Space.mode ~= "classic" then
            local data = state.environment
            if data then
                Lighting.ClockTime, Lighting.Brightness = data.clock, data.brightness
                Lighting.Ambient, Lighting.OutdoorAmbient = data.ambient, data.outdoor
                Lighting.FogColor, Lighting.FogStart, Lighting.FogEnd = data.fogColor, data.fogStart, data.fogEnd
                Lighting.ExposureCompensation = data.exposure
                if atmosphere and data.atmosphere then
                    local a = data.atmosphere
                    atmosphere.Density, atmosphere.Haze, atmosphere.Color, atmosphere.Decay, atmosphere.Glare, atmosphere.Offset = a.density, a.haze, a.color, a.decay, a.glare, a.offset
                end
            elseif Space.saved then
                for key, value in pairs(Space.saved) do if key ~= "atmosphere" then Lighting[key] = value end end
                if atmosphere and Space.saved.atmosphere then for key, value in pairs(Space.saved.atmosphere) do atmosphere[key] = value end end
            end
            if post then post.Enabled = true end
        end
        Space.mode = mode
        return
    end
    if not Space.saved then
        Space.saved = {}
        for _, key in ipairs({"ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "FogColor", "FogStart", "FogEnd", "ExposureCompensation"}) do Space.saved[key] = Lighting[key] end
        if atmosphere then Space.saved.atmosphere = {Density = atmosphere.Density, Haze = atmosphere.Haze, Color = atmosphere.Color, Decay = atmosphere.Decay, Glare = atmosphere.Glare, Offset = atmosphere.Offset} end
    end
    Lighting.ClockTime = mode == "space" and 0 or 20.5
    Lighting.Brightness = mode == "space" and 1.15 or 1.45
    Lighting.Ambient = mode == "space" and C(112, 134, 175) or C(100, 127, 153)
    Lighting.OutdoorAmbient = mode == "space" and C(93, 114, 156) or C(89, 116, 145)
    Lighting.FogColor = mode == "space" and C(3, 7, 17) or C(111, 143, 169)
    Lighting.FogStart, Lighting.FogEnd = mode == "space" and 5000 or 250, mode == "space" and 100000 or 1200
    Lighting.ExposureCompensation = mode == "space" and 0.05 or 0.08
    if atmosphere then
        atmosphere.Density = mode == "space" and 0 or 0.18
        atmosphere.Haze, atmosphere.Glare = mode == "space" and 0 or 0.8, 0
        atmosphere.Color, atmosphere.Decay = C(145, 174, 197), C(79, 107, 137)
    end
    if post then post.Enabled = false end
    Space.mode = mode
end
function Space.step(dt)
    local inSpace = state.gameMode == "space"
    if not inSpace then
        if Space.seated then
            Space.seated = false
            if humanoid then humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true); humanoid.AutoJumpEnabled = true end
            restoreCamera()
        end
        if Space.folder then Space.folder:Destroy(); Space.folder = nil; Space.stars, Space.walls, Space.lands = {}, {}, {} end
        Space.lastCamera = nil
        if state.gameMode == "laboratory" then
            if Space.mode ~= "laboratory" then Space.environment("laboratory") end
        elseif Space.mode ~= "classic" then Space.environment("classic") end
        return
    end
    local character = player.Character
    local pod = character and character.Parent
    if not pod or not pod:IsA("Model") or pod:GetAttribute("FlightOwner") ~= player.UserId or not pod.PrimaryPart then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    if humanoid then
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
        humanoid.AutoJumpEnabled, humanoid.Jump = false, false
    end
    Space.seated = true
    local origin = pod.PrimaryPart.Position
    local labOrigin = state.lab and state.lab.origin or Vector3.new(800, 60, 0)
    local height = origin.Y - labOrigin.Y
    local desired
    if Space.view == "laboratory" then
        if Space.mode ~= "laboratory" then Space.environment("laboratory") end
        local target = labOrigin + Vector3.new(0, 10, -10)
        local actors = world and world:FindFirstChild("LaboratoryActors")
        local monster = actors and actors:FindFirstChild("Object13")
        if monster and monster.PrimaryPart then target = monster.PrimaryPart.Position + Vector3.new(0, 9, 0) end
        desired = CFrame.lookAt(labOrigin + Vector3.new(100, 72, 120), target)
        if Space.folder then for _, p in ipairs(Space.folder:GetChildren()) do if p:IsA("BasePart") then p.LocalTransparencyModifier = 1 end end end
    else
        local visibility = math.clamp((height - 500) / 500, 0, 1)
        local sceneMode = visibility > 0.25 and "space" or "laboratory"
        if Space.mode ~= sceneMode then Space.environment(sceneMode) end
        desired = CFrame.lookAt(origin + Vector3.new(15, 11, 27), origin + Vector3.new(0, 3.5, 0))
        if visibility > 0 then
            Space.build()
            Space.travel = Space.travel + dt * 55
            for _, wall in ipairs(Space.walls) do wall.part.Position = origin + wall.offset; wall.part.LocalTransparencyModifier = 1 - visibility end
            for _, star in ipairs(Space.stars) do
                star.part.Position = origin + Vector3.new(star.offset.X, star.offset.Y, (star.offset.Z + Space.travel) % 1600 - 800)
                star.part.LocalTransparencyModifier = 1 - visibility
            end
            local planet = origin + Vector3.new(-300, -490, -650)
            Space.planet.Position, Space.atmosphere.Position = planet, planet
            Space.planet.LocalTransparencyModifier, Space.atmosphere.LocalTransparencyModifier = 1 - visibility, 1 - visibility
            for _, land in ipairs(Space.lands) do
                local longitude = land.longitude + Space.travel * 0.00003
                local normal = Vector3.new(math.cos(land.latitude) * math.sin(longitude), math.sin(land.latitude), math.cos(land.latitude) * math.cos(longitude))
                local point = planet + normal * 325
                land.part.CFrame = CFrame.lookAt(point, point + normal) * CFrame.Angles(math.pi / 2, 0, 0)
                land.part.LocalTransparencyModifier = 1 - visibility
            end
        end
    end
    camera.CameraType = Enum.CameraType.Scriptable
    if not Space.lastCamera or (Space.lastCamera.Position - desired.Position).Magnitude > 120 then camera.CFrame = desired
    else camera.CFrame = camera.CFrame:Lerp(desired, math.min(1, dt * 9)) end
    Space.lastCamera = camera.CFrame
end

local decorations, cosmetic, boards, warningBoards, routes = {}, {}, {}, {}, {}
local function register(object)
    if object:IsA("BasePart") then
        if object:GetAttribute("Decoration") then decorations[object] = {shadow = object.CastShadow, alpha = object.LocalTransparencyModifier} end
        if object:GetAttribute("VisualOnly") then cosmetic[object] = object.LocalTransparencyModifier end
        if object:GetAttribute("ClimbRoute") then routes[object] = true end
    elseif object:IsA("BillboardGui") then
        if object.Name == "TerminalBoard" then boards[object] = {size = object.Size, distance = object.MaxDistance}
        elseif object.Parent and object.Parent.Name == "Warning" then warningBoards[object] = {size = object.Size, distance = object.MaxDistance} end
    end
end
local compassGlow = make("Highlight", {Name = "BlueCompass", FillTransparency = 1, OutlineTransparency = 0.15, OutlineColor = C(132, 229, 183), DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Enabled = false}, workspace)
local routeGlow = make("Highlight", {Name = "BlueClimbGuide", FillTransparency = 1, OutlineTransparency = 0.35, OutlineColor = C(129, 206, 239), DepthMode = Enum.HighlightDepthMode.Occluded, Enabled = false}, workspace)
local qualityClock, uiClock = 0, 0
RunService.RenderStepped:Connect(function(dt)
    Space.step(math.min(dt, 0.1))
    frameEMA = frameEMA + (math.clamp(dt, 0.001, 1) - frameEMA) * 0.04
    qualityClock, uiClock = qualityClock + dt, uiClock + dt
    if frameEMA > 1 / 38 then slowFor, fastFor = slowFor + dt, 0 elseif frameEMA < 1 / 55 then fastFor, slowFor = fastFor + dt, 0 end
    if uiClock >= 0.25 then
        uiClock = 0
        local previousTip = tip.Visible
        toast.Visible = not opened and os.clock() < toastUntil and toast.Text ~= ""
        tip.Visible = not opened and not toast.Visible and os.clock() < tipUntil and tip.Text ~= ""
        if previousTip ~= tip.Visible then layout() end
        fps = math.floor(1 / math.max(0.001, frameEMA))
        if qualityLabel and qualityLabel.Parent then qualityLabel.Text = "FPS: " .. fps .. " / " .. (lowQuality and "экономичный профиль" or "подробный профиль") end
        if spectating then
            local char = spectating.Character; local hum = char and char:FindFirstChildOfClass("Humanoid")
            if spectating.Parent ~= Players or not hum or hum.Health <= 0 or not spectating:GetAttribute("BluePlaying") or state.playing then restoreCamera() end
        end
    end
    if qualityClock < 0.7 or not world then return end
    qualityClock = 0
    if qualityMode == "low" then lowQuality = true elseif qualityMode == "high" then lowQuality = false
    elseif UserInputService.TouchEnabled then lowQuality = true elseif slowFor > 3 then lowQuality = true elseif fastFor > 10 then lowQuality = false end
    local camera = workspace.CurrentCamera
    if not camera then return end
    local position = camera.CFrame.Position
    for part, original in pairs(decorations) do
        if part.Parent then
            local distance = (part.Position - position).Magnitude
            local essential = part.Name == "Wayfinding" or part.Name == "LampBulb" or part.Name == "InteriorLight"
            local hide = lowQuality and not essential and (distance > 80 or (distance > 35 and part.Size.Magnitude < 1.5))
            part.LocalTransparencyModifier = hide and 1 or original.alpha
            part.CastShadow = not lowQuality and original.shadow
        end
    end
    for part, alpha in pairs(cosmetic) do if part.Parent then part.LocalTransparencyModifier = lowQuality and 0.78 or alpha end end
    local post = Lighting:FindFirstChild("BlueHouseBloom")
    if post then post.Enabled = not lowQuality and (state.phase == "prepare" or state.phase == "active") end
    if state.gameMode == "laboratory" or state.gameMode == "space" then
        local mode = state.gameMode == "space" and Space.view == "flight" and Space.mode == "space" and "space" or "laboratory"
        Space.environment(mode)
    end
    local visibleBoards = {}
    for board, original in pairs(boards) do
        local adornee = board.Adornee or board.Parent
        board.Enabled = false
        if board.Parent and adornee and adornee:IsA("BasePart") then
            local distance = (adornee.Position - position).Magnitude
            if distance < (compact and 25 or math.min(original.distance, 50)) then table.insert(visibleBoards, {board = board, distance = distance}) end
        end
    end
    table.sort(visibleBoards, function(a, b) return a.distance < b.distance end)
    for i = 1, math.min(compact and 1 or 3, #visibleBoards) do
        local board = visibleBoards[i].board
        board.Enabled = not opened
        board.Size = compact and UDim2.fromOffset(165, 58) or boards[board].size
        local heading, description = board:FindFirstChild("Heading"), board:FindFirstChild("Description")
        if heading then heading.TextSize = compact and 12 or 16 end
        if description then description.TextSize = compact and 10 or 12 end
    end
    for board, original in pairs(warningBoards) do
        if board.Parent then
            board.Size = compact and UDim2.fromOffset(64, 23) or original.size
            board.MaxDistance = compact and 55 or original.distance
            local countdown = board:FindFirstChild("Countdown")
            if countdown then countdown.TextSize = compact and 12 or 15 end
        end
    end
    local character = player.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    local items = world:FindFirstChild("RoundItems")
    local closest, best = nil, 130
    if state.playing and rootPart and state.stats.owned and state.stats.owned.compass and items then
        for _, item in ipairs(items:GetChildren()) do
            if item:IsA("BasePart") and item.Name == "SupplyCrate" then
                local distance = (item.Position - rootPart.Position).Magnitude
                if distance < best then closest, best = item, distance end
            end
        end
    end
    compassGlow.Adornee, compassGlow.Enabled = closest, closest ~= nil
    local ladder, ladderDistance = nil, 28
    if state.playing and rootPart then
        for part in pairs(routes) do
            if part.Parent then
                local distance = (part.Position - rootPart.Position).Magnitude
                if distance < ladderDistance then ladder, ladderDistance = part, distance end
            end
        end
    end
    routeGlow.Adornee, routeGlow.Enabled = ladder, ladder ~= nil
end)
-- Хоррор-эффекты лаборатории: напряжение, тряска экрана, погоня, свет ракеты и вспышка ядерного удара.
local LabFx = {flicker = 0, letterbox = 0, ring = 0, pulse = 0, nukeAt = -100, chase = nil, chaseUntil = 0, lastChase = 0}
local labVignette = nil
local labFlash = make("Frame", {Name = "LabFlash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(255, 236, 214), BackgroundTransparency = 1, Visible = false, ZIndex = 40}, root)
local labLetterTop = make("Frame", {Name = "LabLetterTop", Size = UDim2.new(1, 0, 0, 0), Position = UDim2.fromOffset(0, 0), BackgroundColor3 = C(3, 6, 9), BorderSizePixel = 0, Visible = false, ZIndex = 38}, root)
local labLetterBottom = make("Frame", {Name = "LabLetterBottom", Size = UDim2.new(1, 0, 0, 0), AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), BackgroundColor3 = C(3, 6, 9), BorderSizePixel = 0, Visible = false, ZIndex = 38}, root)
local labRed = make("Frame", {Name = "LabAlarmWash", Size = UDim2.fromScale(1, 1), BackgroundColor3 = C(255, 38, 28), BackgroundTransparency = 1, Visible = false, ZIndex = 30}, root)
local labTitle = label(root, "", 34, C(232, 242, 255))
labTitle.Font, labTitle.TextXAlignment = Enum.Font.GothamBlack, Enum.TextXAlignment.Center
labTitle.AnchorPoint = Vector2.new(0.5, 0.5)
labTitle.Position = UDim2.fromScale(0.5, 0.42)
labTitle.Size = UDim2.new(1, -30, 0, 54)
labTitle.Visible = false
labTitle.ZIndex = 41
local labSub = label(root, "", 14, C(255, 198, 170))
labSub.TextXAlignment = Enum.TextXAlignment.Center
labSub.AnchorPoint = Vector2.new(0.5, 0)
labSub.Position = UDim2.fromScale(0.5, 0.42)
labSub.Size = UDim2.new(1, -30, 0, 24)
labSub.Visible = false
labSub.ZIndex = 41
local labBarTrack = make("Frame", {Name = "RocketBar", AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(340, 16), Position = UDim2.new(0.5, 0, 0.7, 0), BackgroundColor3 = C(15, 28, 40), BorderSizePixel = 0, Visible = false, ZIndex = 41}, root)
roundCorners(labBarTrack, 6)
local labBarFill = make("Frame", {Name = "Fill", Size = UDim2.fromScale(0, 1), BackgroundColor3 = C(255, 176, 86), BorderSizePixel = 0, ZIndex = 42}, labBarTrack)
roundCorners(labBarFill, 6)
local labBarText = label(labBarTrack, "", 11, C(24, 32, 44))
labBarText.TextXAlignment, labBarText.ZIndex = Enum.TextXAlignment.Center, 43
labBarText.Size = UDim2.fromScale(1, 1)
local function setLetterbox(value)
    if math.abs(LabFx.letterbox - value) < 0.01 then return end
    LabFx.letterbox = value
    labLetterTop.Size = UDim2.new(1, 0, 0, math.floor(44 * value))
    labLetterBottom.Size = UDim2.new(1, 0, 0, math.floor(44 * value))
    labLetterTop.Visible, labLetterBottom.Visible = value > 0.02, value > 0.02
end
local function showLabTitle(text, sub, seconds)
    labTitle.Text, labSub.Text = text or "", sub or ""
    labTitle.Visible, labSub.Visible = true, true
    LabFx.titleUntil = os.clock() + (seconds or 3)
end
local labVignetteValue = Instance.new("ColorCorrectionEffect")
labVignetteValue.Name = "LabVignette"
labVignetteValue.TintColor = C(255, 206, 186)
labVignetteValue.Contrast = 0.12
labVignetteValue.Saturation = -0.18
labVignetteValue.Enabled = false
labVignetteValue.Parent = Lighting
local labBlur = Instance.new("BlurEffect")
labBlur.Name, labBlur.Size, labBlur.Enabled = "LabBlur", 0, false
labBlur.Parent = Lighting
game:GetService("RunService").RenderStepped:Connect(function(dt)
    if not root.Parent then return end
    local inLab = state.gameMode == "laboratory"
    local shake = tonumber(player:GetAttribute("BlueShake")) or 0
    local until_ = tonumber(player:GetAttribute("BlueShakeUntil")) or 0
    local camera = workspace.CurrentCamera
    local chase = LabFx.chase
    local rootPart = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    local dist = (chase and chase.PrimaryPart and rootPart) and (chase.PrimaryPart.Position - rootPart.Position).Magnitude or 999
    local chaseActive = inLab and dist < 30
    LabFx.pulse = LabFx.pulse + dt
    if labVignetteValue then
        local alive = inLab and state.lab and state.lab.alarm ~= "none"
        local breath = (math.sin(LabFx.pulse * (chaseActive and 9 or 5)) * 0.5 + 0.5)
        labVignetteValue.Enabled = alive and not lowQuality
        labVignetteValue.Contrast = alive and (0.1 + breath * (chaseActive and 0.28 or 0.08)) or 0.12
        labVignetteValue.TintColor = state.lab and state.lab.alarm == "nuke" and C(255, 176, 150) or C(255, 206, 186)
        labBlur.Enabled = chaseActive and not lowQuality
        labBlur.Size = chaseActive and (8 + breath * 6) or 0
    end
    if camera and inLab and shake > 0.02 and os.clock() < until_ then
        camera.CFrame = camera.CFrame * CFrame.Angles(math.rad(math.random(-100, 100) / 100 * shake), math.rad(math.random(-100, 100) / 100 * shake), 0)
    end
    do
        local trigger = inLab and state.lab ~= nil and state.lab.alarm ~= nil and state.lab.alarm ~= "none"
        local target = trigger and math.clamp(1 - dist / 120, 0.35, 1) or 0
        if math.abs(LabFx.letterbox - target) > 0.005 then
            LabFx.letterbox = LabFx.letterbox + (target - LabFx.letterbox) * math.clamp(dt * 5, 0, 1)
            local px = math.floor(46 * LabFx.letterbox)
            labLetterTop.Size = UDim2.new(1, 0, 0, px)
            labLetterBottom.Size = UDim2.new(1, 0, 0, px)
            local visible = LabFx.letterbox > 0.02
            labLetterTop.Visible, labLetterBottom.Visible = visible, visible
        end
        if trigger then
            labRed.Visible = true
            local redTarget = 0.78
            if state.lab and state.lab.alarm == "nuke" then
                labRed.BackgroundColor3 = C(255, 186, 120)
                redTarget = 0.7
            else
                labRed.BackgroundColor3 = C(255, 38, 28)
                redTarget = 0.78 + math.sin(LabFx.pulse * 6) * 0.08
            end
            labRed.BackgroundTransparency = labRed.BackgroundTransparency + (redTarget - labRed.BackgroundTransparency) * math.clamp(dt * 4, 0, 1)
        elseif labRed.Visible then
            labRed.BackgroundTransparency = labRed.BackgroundTransparency + (1 - labRed.BackgroundTransparency) * math.clamp(dt * 4, 0, 1)
            if labRed.BackgroundTransparency > 0.99 then labRed.Visible = false end
        end
    end
    if labTitle.Visible then
        local left = (LabFx.titleUntil or 0) - os.clock()
        local alpha = left > 1.2 and 0 or math.clamp(left / 1.2, 0, 1)
        labTitle.TextTransparency, labSub.TextTransparency = 1 - alpha, 1 - alpha
        if left <= 0 then labTitle.Visible, labSub.Visible = false, false end
    end
    do
        local progress = math.clamp((state.lab and state.lab.nukeProgress) or 0, 0, 1)
        local elapsed = (state.lab and state.lab.launch) or 0
        local barActive = inLab and state.lab ~= nil and (progress > 0 or elapsed > 0 or (state.lab and (state.lab.inRocket or (state.lab.rocket and state.lab.rocket ~= "none"))))
        local fill = progress > 0 and progress or math.clamp(elapsed / 3, 0, 1)
        labBarTrack.Visible = barActive and true or false
        if barActive then
            labBarFill.Size = UDim2.fromScale(fill, 1)
            labBarFill.BackgroundColor3 = progress > 0 and C(255, 96, 70) or C(255, 196, 96)
            labBarText.Text = progress > 0 and ("ЯДЕРНЫЙ ЗАРЯД: " .. math.floor(progress * 100) .. "% / ЯДЕРНЫЙ УДАР") or ("РАКЕТА: СТАРТ / ВЫСОТА " .. math.floor(elapsed * 120) .. " М")
            labBarText.TextColor3 = C(24, 32, 44)
            if progress >= 0.999 and os.clock() - LabFx.nukeAt > 4 then
                LabFx.nukeAt = os.clock()
                labFlash.Visible = true
                labFlash.BackgroundTransparency = 0
                TweenService:Create(labFlash, TweenInfo.new(1.8), {BackgroundTransparency = 1}):Play()
                player:SetAttribute("BlueShake", 0.9)
                player:SetAttribute("BlueShakeUntil", os.clock() + 3)
                showLabTitle("ЯДЕРНЫЙ УДАР", "Вспышка на горизонте. Комплекс стёрт, ты жив.", 3)
                task.delay(1.9, function() labFlash.Visible = false end)
            end
        end
    end
    if inLab and not LabFx.chase then
        local actors = world and world:FindFirstChild("LaboratoryActors")
        local found = actors and actors:FindFirstChild("Object13")
        if found and found.PrimaryPart then LabFx.chase = found end
    end
    if LabFx.chase and (not LabFx.chase.Parent or not LabFx.chase.PrimaryPart) then LabFx.chase = nil end
    if inLab and LabFx.chase and rootPart then
        local distance = (LabFx.chase.PrimaryPart.Position - rootPart.Position).Magnitude
        if distance < 34 then
            local strength = math.clamp((34 - distance) / 34, 0, 1) * 0.45
            if strength > (tonumber(player:GetAttribute("BlueShake")) or 0) then
                player:SetAttribute("BlueShake", strength)
                player:SetAttribute("BlueShakeUntil", os.clock() + 0.35)
            end
            if distance < 22 and os.clock() - LabFx.lastChase > 7 then
                LabFx.lastChase = os.clock()
                local sound = Instance.new("Sound")
                sound.SoundId, sound.Volume, sound.PlaybackSpeed = "rbxassetid://6446539151", 0.55, 0.72
                sound.Parent = SoundService
                sound:Play()
                Debris:AddItem(sound, 3)
                showLabTitle("ОНО РЯДОМ", "Не стой у стекла. Беги в бункер или к ракете.", 2.2)
            end
        end
    end
    if inLab and (state.lab and state.lab.alarm ~= "none") and not lowQuality then
        if LabFx.flicker <= 0 then
            LabFx.flicker = math.random(35, 140) / 100
            Lighting.Brightness = math.random(5, 14) / 10
            task.delay(math.random(5, 14) / 100, function() if root.Parent and state.gameMode ~= "space" then Lighting.Brightness = 1.1 end end)
        else LabFx.flicker = LabFx.flicker - dt end
    end
end)
task.spawn(function()
    world = workspace:WaitForChild("BlueHouse20")
    for _, object in ipairs(world:GetDescendants()) do register(object) end
    world.DescendantAdded:Connect(register)
    world.DescendantRemoving:Connect(function(object) decorations[object], cosmetic[object], boards[object], warningBoards[object], routes[object] = nil, nil, nil, nil, nil end)
    local network = ReplicatedStorage:WaitForChild("BlueHouse20Network", 30)
    if not network then title.Text = "Нет связи с сервером"; showToast("Проверь Output в Roblox Studio.", 3); return end
    bridge = network:WaitForChild("Bridge", 15)
    if not bridge then return end
    bridge.OnClientEvent:Connect(function(kind, payload)
        if type(payload) ~= "table" then return end
        if kind == "catalog" then catalog = payload; lastMenuKey = ""; renderMenu(); return end
        if kind ~= "state" then return end
        local previousPhase, previousRound, previousHint, wasPlaying = state.phase, state.round, state.hint, state.playing
        state = payload
        state.stats, state.quests, state.votes = state.stats or {}, state.quests or {}, state.votes or {}
        if (state.phase == "prepare" or state.phase == "active" or state.gameMode == "space") and previousPhase ~= state.phase then setOpen(false) end
        if (state.playing and not wasPlaying) or ((state.phase == "lobby" or state.phase == "results") and previousPhase ~= state.phase) then restoreCamera() end
        if previousRound ~= state.round or previousPhase ~= state.phase or (state.playing and previousHint ~= state.hint) then
            tip.Text = (state.hint or ""):match("[^%.!]+[%.!]") or state.hint or ""
            tipUntil = os.clock() + (state.playing and 4.5 or 3)
        end
        if state.notice and state.notice.id ~= lastNotice then lastNotice = state.notice.id; showToast(state.notice.text, state.notice.remaining) end
        updateHeader(); renderMenu(); layout()
    end)
    while not network:GetAttribute("Ready") and network.Parent do task.wait(0.1) end
    send("ready")
    for _ = 1, 3 do task.wait(4); if #catalog.disasters > 0 then break end; send("ready") end
end)
script.Destroying:Connect(function()
    if Space.folder then Space.folder:Destroy() end
    state.gameMode = "classic"; Space.environment("classic")
    compassGlow:Destroy(); routeGlow:Destroy(); restoreCamera()
    if playerListSuppressed then pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, previousPlayerList) end) end
end)
]====]
local CONFIG = {
    ["version"]="4.0",
    ["hazardCount"]=88,
    ["cycleRounds"]=20,
    ["roundSeconds"]=42,
    ["lobbySeconds"]=18,
    ["prepareSeconds"]=8,
    ["saveInStudio"]=false,
    ["autosaveSeconds"]=60,
    ["detailBudget"]=340,
    ["cosmeticBudget"]=360,
    ["weatherParticles"]=8,
    ["maxProjectiles"]=24,
    ["maxDamagePerStep"]=75,
    ["bloomIntensity"]=0.16,
    ["threatGroups"]={{["id"]="water",["name"]="Вода выходит из берегов"},{["id"]="earth",["name"]="Земля больше не опора"},{["id"]="fire",["name"]="Воздух становится горячим"},{["id"]="electric",["name"]="Шторм набирает силу"},{["id"]="cold",["name"]="Холод меняет правила"},{["id"]="extreme",["name"]="Сценарии на пределе"}},
    ["newDisasters"]={{["id"]="flashflood",["name"]="Паводок",["family"]="water",["risk"]=3,["hint"]="Потоки идут по подсвеченным полосам. Держись между руслами или поднимись выше."},{["id"]="waterspout",["name"]="Водяной смерч",["family"]="water",["risk"]=4,["hint"]="Две водяные воронки обходят арену. Не попадай между ними."},{["id"]="roguewave",["name"]="Волна-убийца",["family"]="water",["risk"]=4,["hint"]="Направление волны меняется. Следи за голубой стеной и ищи высокую крышу."},{["id"]="boilingrain",["name"]="Кипящий ливень",["family"]="water",["risk"]=3,["hint"]="Капли оставляют горячие лужи. Укрывайся и не задерживайся в оранжевых пятнах."},{["id"]="icebergs",["name"]="Ледоход",["family"]="water",["risk"]=3,["hint"]="Льдины таранят всё у земли. Уходи с их пути или забирайся на платформу."},{["id"]="avalanche",["name"]="Снежная лавина",["family"]="earth",["risk"]=4,["hint"]="Снежные массы катятся с края арены. Стена или высокая площадка дадут укрытие."},{["id"]="quicksand",["name"]="Зыбучие пески",["family"]="earth",["risk"]=3,["hint"]="Песчаные круги затягивают. Прыгай и выходи из пятна, пока оно не выросло."},{["id"]="rockspires",["name"]="Каменные иглы",["family"]="earth",["risk"]=3,["hint"]="Из отмеченных кругов вырастут скалы. Отойди до начала подъёма."},{["id"]="subsidence",["name"]="Оседание почвы",["family"]="earth",["risk"]=2,["hint"]="Жёлтые участки наклоняются и проседают. Перебирайся на устойчивое основание."},{["id"]="aftershock",["name"]="Афтершоки",["family"]="earth",["risk"]=4,["hint"]="Три кольца толчков идут по земле. Перепрыгивай каждое кольцо."},{["id"]="firefront",["name"]="Огненный фронт",["family"]="fire",["risk"]=4,["hint"]="В стене пламени есть просвет. Двигайся к нему или поднимайся выше огня."},{["id"]="fumaroles",["name"]="Фумаролы",["family"]="fire",["risk"]=3,["hint"]="Каменные жерла выпускают горячий газ по очереди. Избегай светящихся жерл."},{["id"]="pyroclastic",["name"]="Пирокластический поток",["family"]="fire",["risk"]=5,["hint"]="Раскалённая туча стелется низко. Нужна высокая крыша или преграда на пути потока."},{["id"]="embers",["name"]="Огненные искры",["family"]="fire",["risk"]=3,["hint"]="Искры летят сбоку и поджигают место падения. Прячься за стеной, а не за высотой."},{["id"]="thermalpulse",["name"]="Тепловой импульс",["family"]="fire",["risk"]=4,["hint"]="Перед вспышкой небо светлеет. Успей зайти под крышу до импульса."},{["id"]="balllightning",["name"]="Шаровая молния",["family"]="electric",["risk"]=4,["hint"]="Светящийся шар преследует игрока. Обойди препятствие и не подпускай его близко."},{["id"]="chainlightning",["name"]="Цепная молния",["family"]="electric",["risk"]=4,["hint"]="Разряд перескакивает между близкими игроками. Рассредоточьтесь и уходите из кругов."},{["id"]="staticsquall",["name"]="Статический шквал",["family"]="electric",["risk"]=3,["hint"]="На металлическом полу копится заряд. Перейди на дерево, камень или землю."},{["id"]="drymicroburst",["name"]="Микропорыв",["family"]="electric",["risk"]=4,["hint"]="В круг ударит нисходящий поток. Покинь круг или зайди под крышу."},{["id"]="wallcloud",["name"]="Шкваловый вал",["family"]="electric",["risk"]=4,["hint"]="В движущейся туче есть безопасный проход. Совмести свой путь с просветом."},{["id"]="freezingfog",["name"]="Морозный туман",["family"]="cold",["risk"]=3,["hint"]="Облака холода перемещаются у земли. Выходи из них до сильного переохлаждения."},{["id"]="icicles",["name"]="Ледяные пики",["family"]="cold",["risk"]=3,["hint"]="Сосульки падают из-под крыш. Здесь привычное укрытие может оказаться ловушкой."},{["id"]="whiteout",["name"]="Белая мгла",["family"]="cold",["risk"]=4,["hint"]="Почти ничего не видно. Ищи тёплые светящиеся маяки или укрытие."},{["id"]="snowdrifts",["name"]="Снежные заносы",["family"]="cold",["risk"]=2,["hint"]="Сугробы растут и перекрывают пути. Не стой в круге и ищи другой вход."},{["id"]="sleet",["name"]="Ледяная крупа",["family"]="cold",["risk"]=3,["hint"]="Порывы льда меняют направление. Стены защищают, а попадания ненадолго замедляют."},{["id"]="dustdevils",["name"]="Пыльные вихри",["family"]="extreme",["risk"]=3,["hint"]="По земле бродят маленькие воронки. Между ними есть безопасные промежутки."},{["id"]="lahar",["name"]="Вулканический сель",["family"]="extreme",["risk"]=4,["hint"]="Горячая грязь течёт по разветвлённым руслам. Выходи из тёмных полос."},{["id"]="sulfur",["name"]="Серные озёра",["family"]="extreme",["risk"]=4,["hint"]="Жёлтые лужи медленно расширяются. Планируй путь заранее и держись выше них."},{["id"]="meteorswarm",["name"]="Осколочный поток",["family"]="extreme",["risk"]=4,["hint"]="Метеор раскалывается в воздухе. Уходи из всего большого круга, не только из центра."},{["id"]="meteorimpact",["name"]="Падение астероида",["family"]="extreme",["risk"]=5,["hint"]="Отойди от огромного круга, затем перепрыгни ударную волну. После удара останется огонь."}},
    ["chapterFourDisasters"]={{["id"]="surgecross",["name"]="Перекрёстный прибой",["family"]="water",["risk"]=3,["hint"]="Две волны идут поперёк друг друга. Следи за обоими направлениями и ищи высоту."},{["id"]="tidalbasins",["name"]="Приливные чаши",["family"]="water",["risk"]=3,["hint"]="Вода поднимается только внутри голубых чаш. Дождись отлива или выйди за круг."},{["id"]="rainbomb",["name"]="Водяные бомбы",["family"]="water",["risk"]=3,["hint"]="Огромные капли сбивают с ног и оставляют лужи. Покидай отмеченные круги."},{["id"]="ripcurrent",["name"]="Отбойное течение",["family"]="water",["risk"]=4,["hint"]="Потоки уносят к краю карты. Выходи из русла вбок, а не против течения."},{["id"]="pressurejets",["name"]="Гидравлический прорыв",["family"]="water",["risk"]=4,["hint"]="Струи воды поворачиваются. Прячься за стенами или поднимись над струёй."},{["id"]="groundheave",["name"]="Вспучивание грунта",["family"]="earth",["risk"]=3,["hint"]="Подсвеченная земля скоро поднимется. Отойди от границы плиты перед толчком."},{["id"]="rockdomino",["name"]="Каменное домино",["family"]="earth",["risk"]=4,["hint"]="Скальные столбы падают один за другим. Уходи поперёк их цепочки."},{["id"]="fracturegrid",["name"]="Сетка трещин",["family"]="earth",["risk"]=4,["hint"]="Клетки земли исчезают по очереди. Перебегай во время паузы, пока все плиты вернулись."},{["id"]="cliffburst",["name"]="Обвал карниза",["family"]="earth",["risk"]=4,["hint"]="Сверху падают широкие каменные плиты. После удара обломки станут преградами."},{["id"]="rollingfault",["name"]="Бегущий разлом",["family"]="earth",["risk"]=3,["hint"]="Гребень толчка движется по земле. Перепрыгни его или займи устойчивую площадку."},{["id"]="magmafountains",["name"]="Лавовые фонтаны",["family"]="fire",["risk"]=4,["hint"]="Лава летит по дуге. Следи за местом приземления, а не только за жерлом."},{["id"]="firebrands",["name"]="Горящие балки",["family"]="fire",["risk"]=4,["hint"]="Длинные горящие обломки летят сбоку. Стена поможет пережить удар."},{["id"]="steamcurtain",["name"]="Паровая завеса",["family"]="fire",["risk"]=3,["hint"]="Горячие стены пара то включаются, то гаснут. Проходи через них только в паузу."},{["id"]="firestormcells",["name"]="Огненные очаги",["family"]="fire",["risk"]=4,["hint"]="Кольца огня движутся. Центр и разрыв в кольце безопаснее пламени."},{["id"]="cindercones",["name"]="Шлаковые конусы",["family"]="fire",["risk"]=4,["hint"]="Мини-вулканы растут в отмеченных местах. Отойди до выброса горячих камней."},{["id"]="groundarcs",["name"]="Наземные разряды",["family"]="electric",["risk"]=3,["hint"]="Голубые линии скоро станут разрядами. Отойди или перепрыгни их."},{["id"]="rooftopcharge",["name"]="Грозовые крыши",["family"]="electric",["risk"]=4,["hint"]="Подсвеченные крыши накапливают заряд. Сойди с них до вспышки."},{["id"]="ionrain",["name"]="Ионный дождь",["family"]="electric",["risk"]=3,["hint"]="Под открытым небом опасно стоять на месте. Двигайся или найди укрытие."},{["id"]="forkedbolts",["name"]="Разветвлённая гроза",["family"]="electric",["risk"]=4,["hint"]="Разряды соединяют три точки. Не стой ни в кругах, ни между ними."},{["id"]="stormdome",["name"]="Грозовой купол",["family"]="electric",["risk"]=5,["hint"]="Светлый круг сужается и смещается. Держись внутри него."},{["id"]="icefissures",["name"]="Ледяные разломы",["family"]="cold",["risk"]=3,["hint"]="Лёд трескается, если долго стоять на одной плите. Не задерживайся на месте."},{["id"]="frostflowers",["name"]="Кристаллический иней",["family"]="cold",["risk"]=3,["hint"]="Кристаллы распространяются вокруг очагов. Покинь пятно до его расширения."},{["id"]="hailrings",["name"]="Кольцевой град",["family"]="cold",["risk"]=3,["hint"]="Льдины падают по окружности. Между отмеченными точками остаются проходы."},{["id"]="coldpockets",["name"]="Морозные вспышки",["family"]="cold",["risk"]=3,["hint"]="Белые круги быстро замораживают и замедляют. Выйди из них до отсчёта."},{["id"]="snowrollers",["name"]="Снежные рулоны",["family"]="cold",["risk"]=4,["hint"]="Снежные шары растут во время движения. Уходи с их пути заранее."},{["id"]="windborneglass",["name"]="Стеклянный шквал",["family"]="extreme",["risk"]=3,["hint"]="Окна рассыпаются на осколки. Держись подальше от подсвеченных стёкол."},{["id"]="roofcollapse",["name"]="Обрушение перекрытий",["family"]="extreme",["risk"]=4,["hint"]="Отмеченная крыша скоро рухнет. Покинь её и пространство прямо под ней."},{["id"]="gridfailure",["name"]="Авария энергосети",["family"]="extreme",["risk"]=4,["hint"]="Активируйте лечебный маяк, чтобы вернуть свет и остановить новые скачки напряжения."},{["id"]="debrisorbit",["name"]="Вихрь обломков",["family"]="extreme",["risk"]=4,["hint"]="Обломки кружат на разной высоте. Следи за их траекториями, а не только за воронкой."},{["id"]="supercell",["name"]="Суперячейка",["family"]="extreme",["risk"]=5,["hint"]="Безопасный синий сектор меняется. Перейди в него до окончания предупреждения."}},
    ["maps"]={{["id"]="home",["name"]="Дом на грани",["hint"]="Тёплые окна, сад и знакомая крыша среди непогоды.",["ground"]="#3b5e55",["accent"]="#729ec2",["art"]={["hour"]=17.2,["sky"]={153,181,193},["ambient"]={107,128,151}}},{["id"]="city",["name"]="Пустой квартал",["hint"]="Холодный бетон, вечерние фонари и мосты над улицами.",["ground"]="#485668",["accent"]="#79a4c7",["art"]={["hour"]=17.6,["sky"]={138,162,181},["ambient"]={100,119,143}}},{["id"]="island",["name"]="Остров надежды",["hint"]="Бирюзовая вода, песок и свет далёкого маяка.",["ground"]="#bbab7b",["accent"]="#59a7b7",["art"]={["hour"]=16.4,["sky"]={171,211,218},["ambient"]={122,157,163}}},{["id"]="arctic",["name"]="Полярная станция",["hint"]="Синева льда, снежные вершины и научные модули.",["ground"]="#b8d4de",["accent"]="#73acdc",["art"]={["hour"]=11.4,["sky"]={172,204,228},["ambient"]={122,155,186}}},{["id"]="desert",["name"]="Затерянный оазис",["hint"]="Золотой час, древний камень и тихая вода оазиса.",["ground"]="#c09c61",["accent"]="#d9b66b",["art"]={["hour"]=16.8,["sky"]={232,196,153},["ambient"]={168,142,111}}},{["id"]="forest",["name"]="Лес над землёй",["hint"]="Густая зелень, подвесные мосты и янтарные фонари.",["ground"]="#355343",["accent"]="#7f9d69",["art"]={["hour"]=16.7,["sky"]={156,181,167},["ambient"]={104,133,119}}},{["id"]="factory",["name"]="Сектор 07",["hint"]="Стальные резервуары, тёплый свет и индустриальные галереи.",["ground"]="#4d5860",["accent"]="#d7aa64",["art"]={["hour"]=17.4,["sky"]={156,172,184},["ambient"]={106,126,144}}},{["id"]="harbor",["name"]="Последний причал",["hint"]="Морская дымка, грузовые краны и ряды контейнеров.",["ground"]="#637b83",["accent"]="#7fb8cc",["art"]={["hour"]=16.9,["sky"]={148,185,202},["ambient"]={106,141,161}}},{["id"]="castle",["name"]="Синяя крепость",["hint"]="Каменные башни, синие знамёна и свет на крепостных стенах.",["ground"]="#52634d",["accent"]="#a8b8ba",["art"]={["hour"]=17.2,["sky"]={181,190,190},["ambient"]={129,142,146}}},{["id"]="sky",["name"]="Небесные острова",["hint"]="Светлые террасы, невесомые облака и дороги над пустотой.",["ground"]="#a2c3c2",["accent"]="#abd7de",["art"]={["hour"]=15.4,["sky"]={184,218,236},["ambient"]={130,168,190}}},{["id"]="volcanic",["name"]="Край кальдеры",["hint"]="Тёмный базальт, оранжевые разломы и наблюдательная станция.",["ground"]="#4c4850",["accent"]="#eab072",["art"]={["hour"]=18,["sky"]={180,144,127},["ambient"]={133,113,114}}},{["id"]="railway",["name"]="Нулевой экспресс",["hint"]="Уходящие вдаль рельсы, вагоны и сигналы вечернего депо.",["ground"]="#58636c",["accent"]="#78a7ba",["art"]={["hour"]=17,["sky"]={174,182,187},["ambient"]={124,137,148}}}},
    ["shop"]={{["id"]="boots",["name"]="Быстрые ботинки",["cost"]=120,["description"]="Скорость 20 вместо 16. Навсегда.",["kind"]="permanent"},{["id"]="jump",["name"]="Пружина прыжка",["cost"]=170,["description"]="Более высокий прыжок. Навсегда.",["kind"]="permanent"},{["id"]="medkit",["name"]="Автоаптечка",["cost"]=180,["description"]="+45 HP при низком здоровье, раз за раунд.",["kind"]="permanent"},{["id"]="armor",["name"]="Защитный жилет",["cost"]=220,["description"]="130 HP в начале каждого раунда.",["kind"]="permanent"},{["id"]="regen",["name"]="Регенератор",["cost"]=260,["description"]="Восстановление HP после 6 секунд без урона.",["kind"]="permanent"},{["id"]="parachute",["name"]="Автопарашют",["cost"]=200,["description"]="Замедляет падение. Открывается сам.",["kind"]="permanent"},{["id"]="shield",["name"]="Заряд щита",["cost"]=75,["description"]="Защита на первые 8 секунд следующего раунда.",["kind"]="consumable"},{["id"]="boost",["name"]="Двойные монеты",["cost"]=110,["description"]="Удваивает награду за следующие 3 раунда.",["kind"]="consumable"}},
    ["quests"]={{["id"]="wins",["name"]="Выживи в 3 раундах",["goal"]=3,["reward"]=75},{["id"]="crates",["name"]="Открой 2 ящика",["goal"]=2,["reward"]=55},{["id"]="maps",["name"]="Посети 4 разные карты",["goal"]=4,["reward"]=90}},
    ["achievements"]={{["id"]="first",["name"]="Первый шаг",["reward"]=40},{["id"]="streak",["name"]="Пять подряд",["reward"]=100},{["id"]="veteran",["name"]="Десять побед",["reward"]=100},{["id"]="explorer",["name"]="Шесть горизонтов",["reward"]=120},{["id"]="atlas",["name"]="Весь атлас",["reward"]=250},{["id"]="collector",["name"]="Снабженец",["reward"]=100},{["id"]="storm",["name"]="Сильнее супершторма",["reward"]=150},{["id"]="perfect",["name"]="Идеальные 20",["reward"]=400}}
}
-- Installer-only changes: the website's presentation remains untouched.
CONFIG.gameRevision = "mobile-118"
CONFIG.hazardCount = 118
CONFIG.cosmeticBudget = 240
CONFIG.weatherParticles = 4
CONFIG.maxProjectiles = 18
CONFIG.maxDebris = 56
CONFIG.stateInterval = 0.5
CONFIG.defaultMode = "laboratory"
CONFIG.lab = {offset = {800, 0, 0}, podCount = 8, monsterHealth = 560, monsterSpeed = 10, flightHeight = 2800, flightSpeed = 42}
table.insert(CONFIG.maps, {id = "laboratory", name = "Лаборатория-АЭС", hint = "Постоянная лаборатория. Эксперимент, монстр и эвакуация в космос без таймера.", special = "laboratory", ground = "#596c75", accent = "#80c9cc", art = {hour = 20.5, sky = {118, 145, 172}, ambient = {99, 125, 150}}})
CONFIG.mobileDisasters = {
    {id = "rainspiral", name = "Дождевая спираль", family = "water", risk = 3, hint = "Тяжёлые капли идут по спирали. Смотри на следующий круг и меняй направление."},
    {id = "countertides", name = "Встречные потоки", family = "water", risk = 4, hint = "Потоки сталкиваются в центре. Отходи вбок до столкновения."},
    {id = "floodislands", name = "Затопленные островки", family = "water", risk = 3, hint = "Вода поднимается. Найди крышу или одну из спасательных площадок с лестницей."},
    {id = "stormdrains", name = "Бурные стоки", family = "water", risk = 3, hint = "Стоки затягивают по очереди. Выйди из светящегося круга или перепрыгни его."},
    {id = "floodgates", name = "Прорыв шлюзов", family = "water", risk = 4, hint = "Шлюзы открываются по очереди. Следи за полосами потока и ищи высоту."},
    {id = "seismicchecker", name = "Сейсмические клетки", family = "earth", risk = 3, hint = "Толчок ударит по оранжевым клеткам. Перебеги на спокойный участок или прыгни."},
    {id = "stonehail", name = "Каменный ливень", family = "earth", risk = 3, hint = "Мелкие камни бьют часто. Прочная крыша остановит их."},
    {id = "faultpockets", name = "Локальные землетолчки", family = "earth", risk = 3, hint = "Короткие толчки начинаются в кругах. Прыгай в момент удара или отойди."},
    {id = "cragfall", name = "Падение каменных арок", family = "earth", risk = 4, hint = "Каменные балки рушатся на отмеченные места. Не стой под ними."},
    {id = "ridgeweave", name = "Перекрёстные гребни", family = "earth", risk = 4, hint = "По земле идут два гребня. Перепрыгивай их, не попадая на пересечение."},
    {id = "ashcolumns", name = "Пепельные колонны", family = "fire", risk = 3, hint = "В колоннах копится удушающий пепел. Выйди из облака, чтобы восстановить дыхание."},
    {id = "ignitiongrid", name = "Пожарная сетка", family = "fire", risk = 4, hint = "Клетки загораются после предупреждения. Используй незажжённые промежутки."},
    {id = "lavachannels", name = "Лавовые рукава", family = "fire", risk = 4, hint = "Лава заполняет извилистые русла. Уходи поперёк них, пока поток не разросся."},
    {id = "hotshards", name = "Раскалённые осколки", family = "fire", risk = 3, hint = "Осколки разлетаются веером. Отойди от источника и спрячься за стеной."},
    {id = "heatmirrors", name = "Горячие поверхности", family = "fire", risk = 3, hint = "Подсвеченные крыши раскаляются. Не стой на них, пока они не остынут."},
    {id = "stormbeads", name = "Грозовые бусины", family = "electric", risk = 3, hint = "Небольшие электрические шары движутся по петлям. Не пересекай их траектории."},
    {id = "lightningfences", name = "Электрические завесы", family = "electric", risk = 4, hint = "Завесы включаются по очереди. Пересекай их в паузу или поднимайся выше."},
    {id = "chargedrainbands", name = "Полосы грозы", family = "electric", risk = 4, hint = "Разряды бьют только под движущимися тучами. Выйди из их полосы или найди крышу."},
    {id = "staticbursts", name = "Статические взрывы", family = "electric", risk = 3, hint = "Разряд проходит по цепочке узлов. Отойди от следующего светящегося узла."},
    {id = "chargedmist", name = "Заряженная дымка", family = "electric", risk = 4, hint = "Опасен средний слой воздуха. Держись ниже дымки или выше неё."},
    {id = "icecombs", name = "Ледяные гребёнки", family = "cold", risk = 3, hint = "Гребни льда идут с просветом. Выбирай свободный проход."},
    {id = "snoweddies", name = "Снежные завихрения", family = "cold", risk = 3, hint = "Вихри выбрасывают льдины в стороны. Избегай снарядов и используй укрытия."},
    {id = "iceplates", name = "Скользящие ледяные плиты", family = "cold", risk = 3, hint = "Плиты сдвигают и уносят к краю. Сойди с движущегося льда."},
    {id = "frostbreath", name = "Дыхание мороза", family = "cold", risk = 4, hint = "Холодный поток поворачивается. Спрячься за стеной или заберись над ним."},
    {id = "thermalshock", name = "Температурный перепад", family = "cold", risk = 4, hint = "В жару нужна тень, в холод нужно движение. Следи за сменой фазы."},
    {id = "debrislanes", name = "Коридоры обломков", family = "extreme", risk = 3, hint = "Обломки летят по отмеченным коридорам. Перебегай в свободную полосу."},
    {id = "magneticsquall", name = "Магнитный шквал", family = "extreme", risk = 4, hint = "Металлические части срываются с места. Держись дальше от них."},
    {id = "structuralfatigue", name = "Усталость опор", family = "extreme", risk = 4, hint = "Подсвеченные опоры и крыша над ними скоро обрушатся. Покинь эту часть здания."},
    {id = "ashribbons", name = "Пепельные ленты", family = "extreme", risk = 3, hint = "Полосы пепла извиваются у земли. Пересекай их поперёк или поднимись выше."},
    {id = "calmeye", name = "Блуждающий глаз бури", family = "extreme", risk = 5, hint = "Следуй за спокойным кругом. Работающий маяк притянет и расширит его."}
}
for _, item in ipairs({
    {id = "grip", name = "Шипованные накладки", cost = 190, description = "Замедления не снижают скорость ниже 65% обычной.", kind = "permanent"},
    {id = "weathercoat", name = "Штормовой плащ", cost = 280, description = "На 15% меньше урона от воды и холода.", kind = "permanent"},
    {id = "magnet", name = "Магнит припасов", cost = 260, description = "Автоматически собирает ящики в радиусе 6 студов.", kind = "permanent"},
    {id = "compass", name = "Поисковый компас", cost = 120, description = "Подсвечивает ближайший ящик во время раунда.", kind = "permanent"}
}) do table.insert(CONFIG.shop, item) end
table.insert(CONFIG.quests, {id = "support", name = "Помоги маяку 3 раза", goal = 3, reward = 80})
table.insert(CONFIG.quests, {id = "earned", name = "Заработай 100 монет", goal = 100, reward = 70})
local SSS = game:GetService("ServerScriptService")
local Storage = game:GetService("ServerStorage")
local StarterScripts = game:GetService("StarterPlayer"):WaitForChild("StarterPlayerScripts")
local ORIGIN = Vector3.new(0, 60, 0)
local V = Vector3.new
local C = Color3.fromRGB
local OWNER = "BlueHouseGenerated"
CONFIG.detailBudget = math.clamp(tonumber(CONFIG.detailBudget) or 260, 0, 600)
local function previous(parent, name)
    local item = parent:FindFirstChild(name)
    assert(not item or item:GetAttribute(OWNER), name .. " already exists and is not owned by this installer.")
    return item
end
local oldWorld = previous(workspace, "BlueHouse20")
local oldTemplate = previous(Storage, "BlueHouse20Template")
local oldMaps = previous(Storage, "BlueHouse20Maps")
local oldScript = previous(SSS, "BlueHouse20Game")
local oldClient = previous(StarterScripts, "BlueHouse20Client")
pcall(function() game:GetService("ChangeHistoryService"):SetWaypoint("Before BlueHouse20") end)

local world = Instance.new("Model")
world.Name = "BlueHouse20"
world:SetAttribute(OWNER, true)
world:SetAttribute("Origin", ORIGIN)
local arena = Instance.new("Model")
arena.Name = "Arena"
arena.Parent = world
local home = Instance.new("Model")
home.Name = "House"
home.Parent = arena
local function part(parent, name, size, position, color, material, destructible)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.CFrame = CFrame.new(ORIGIN + position)
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.Anchored = true
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    if destructible then p:SetAttribute("Destructible", true) end
    p.Parent = parent
    return p
end
local wallColor, trimColor = C(174, 184, 170), C(218, 220, 196)
local wood, concrete = Enum.Material.WoodPlanks, Enum.Material.Concrete
for x = -3, 3 do
    for z = -3, 3 do
        local tile = part(arena, "Ground", V(20, 3, 20), V(x * 20, -1.5, z * 20), C(67 + ((x + z) % 3) * 4, 97, 66), Enum.Material.Grass)
        tile:SetAttribute("Ground", true)
    end
end
part(home, "Foundation", V(46, 1, 36), V(0, 0.5, 0), C(127, 133, 125), concrete)
part(home, "UpperFloor", V(35, 1, 36), V(-5.5, 13.5, 0), C(157, 135, 99), wood)
part(home, "UpperEdge", V(4, 1, 36), V(21, 13.5, 0), C(157, 135, 99), wood)
part(home, "StairLanding", V(11, 1, 10), V(17.5, 13.5, 13), C(157, 135, 99), wood)
for i = 1, 16 do
    part(home, "Stair", V(7, 0.82, 1.6), V(15.8, 0.65 + i * 0.8, -14 + i * 1.5), C(165, 148, 116), wood)
end

local function windowPanel(position, side)
    local size = side and V(0.2, 6, 8) or V(7, 6, 0.2)
    local glass = part(home, "Window", size, position, C(152, 200, 214), Enum.Material.Glass, true)
    glass.Transparency = 0.55
    glass.CanCollide = false
    if side then
        part(home, "WindowFrame", V(0.35, 6.5, 0.25), position, trimColor, wood, true)
        part(home, "WindowFrame", V(0.35, 0.25, 8.4), position, trimColor, wood, true)
        part(home, "WindowSill", V(1, 0.4, 9), position - V(0, 3.15, 0), trimColor, wood, true)
    else
        part(home, "WindowFrame", V(0.25, 6.5, 0.35), position, trimColor, wood, true)
        part(home, "WindowFrame", V(7.4, 0.25, 0.35), position, trimColor, wood, true)
        part(home, "WindowSill", V(8.4, 0.4, 1), position - V(0, 3.15, 0), trimColor, wood, true)
    end
end
for _, floor in ipairs({1, 14}) do
    for _, z in ipairs({-18, 18}) do
        for _, side in ipairs({-1, 1}) do
            part(home, "Wall", V(18.5, 3, 1), V(side * 13.75, floor + 1.5, z), wallColor, wood, true)
            part(home, "Wall", V(18.5, 3, 1), V(side * 13.75, floor + 10.5, z), wallColor, wood, true)
            part(home, "Wall", V(5.5, 6, 1), V(side * 20.25, floor + 6, z), wallColor, wood, true)
            part(home, "Wall", V(6, 6, 1), V(side * 7.5, floor + 6, z), wallColor, wood, true)
            windowPanel(V(side * 14, floor + 6, z), false)
        end
        if z == 18 then
            part(home, "DoorHeader", V(9, 3, 1), V(0, floor + 10.5, z), trimColor, wood, true)
        else
            part(home, "Wall", V(9, 12, 1), V(0, floor + 6, z), wallColor, wood, true)
        end
    end
    for _, x in ipairs({-23, 23}) do
        part(home, "Wall", V(1, 3, 36), V(x, floor + 1.5, 0), wallColor, wood, true)
        part(home, "Wall", V(1, 3, 36), V(x, floor + 10.5, 0), wallColor, wood, true)
        for _, z in ipairs({-15, 0, 15}) do
            part(home, "Wall", V(1, 6, 6), V(x, floor + 6, z), wallColor, wood, true)
        end
        for _, z in ipairs({-7.5, 7.5}) do windowPanel(V(x, floor + 6, z), true) end
    end
end
for _, y in ipairs({1, 13.2, 26.5}) do
    part(home, "FrontTrim", V(47.2, 0.45, 1.3), V(0, y, 18), trimColor, wood, true)
    part(home, "BackTrim", V(47.2, 0.45, 1.3), V(0, y, -18), trimColor, wood, true)
    for _, x in ipairs({-23, 23}) do part(home, "SideTrim", V(1.3, 0.45, 36), V(x, y, 0), trimColor, wood, true) end
end
local roofAngle = math.atan(9 / 25)
for _, side in ipairs({-1, 1}) do
    for row = 1, 5 do
        for col = 1, 4 do
            local t = (row - 0.5) / 5
            local roof = part(home, "Roof", V(math.sqrt(25 * 25 + 81) / 5 + 0.12, 0.65, 10), V(side * 25 * t, 36 - 9 * t, -20 + (col - 0.5) * 10), C(44, 69, 97), Enum.Material.Slate, true)
            roof.CFrame = roof.CFrame * CFrame.Angles(0, 0, -side * roofAngle)
        end
    end
end
part(home, "Ridge", V(1.2, 0.7, 41), V(0, 36.2, 0), C(78, 103, 122), Enum.Material.Metal, true)
for _, z in ipairs({-18, 18}) do
    for i = 0, 7 do
        local width = 46 * (1 - i / 9)
        part(home, "Gable", V(width, 1.05, 1), V(0, 27 + i, z), wallColor, wood, true)
    end
end
part(home, "Chimney", V(3.8, 13, 4), V(10, 32, -7), C(131, 131, 123), Enum.Material.Brick, true)
part(home, "ChimneyCap", V(4.6, 0.6, 4.8), V(10, 38.8, -7), C(169, 169, 151), concrete, true)
local ladder = Instance.new("TrussPart")
ladder.Name = "RoofLadder"
ladder.Size = V(2, 38, 2)
ladder.Position = ORIGIN + V(24.5, 19, -9)
ladder.Anchored = true
ladder.Color = C(162, 178, 183)
ladder:SetAttribute("ClimbRoute", true)
ladder.Parent = home

part(home, "Porch", V(18, 0.8, 7), V(0, 1.2, 21), C(161, 164, 142), wood)
part(home, "PorchStep", V(19, 0.5, 2), V(0, 0.3, 25), C(140, 151, 142), concrete)
part(home, "Balcony", V(18, 0.8, 6), V(0, 13.5, 21), C(163, 165, 144), wood)
for _, x in ipairs({-8, 8}) do
    part(home, "PorchPost", V(0.6, 12, 0.6), V(x, 7.5, 23.5), trimColor, wood, true)
    part(home, "BalconyRail", V(0.4, 3, 6), V(x, 15.4, 21), trimColor, wood, true)
end
part(home, "BalconyRail", V(17, 0.3, 0.5), V(0, 17, 24), trimColor, wood, true)
for x = -8, 8, 2 do part(home, "BalconyRail", V(0.2, 2.8, 0.2), V(x, 15.4, 24), trimColor, wood, true) end
local door = part(home, "OpenDoor", V(4, 8.5, 0.4), V(-4, 5.3, 16.2), C(43, 76, 109), wood, true)
door.CFrame = door.CFrame * CFrame.Angles(0, 1.25, 0)
door.CanCollide = false

part(home, "SofaSeat", V(12, 2, 4), V(-13, 2, -9), C(58, 96, 139), Enum.Material.Fabric, true)
part(home, "SofaBack", V(12, 4, 1.2), V(-13, 3.1, -11), C(48, 80, 114), Enum.Material.Fabric, true)
for _, x in ipairs({-18.5, -7.5}) do part(home, "SofaArm", V(1, 3, 4), V(x, 2.5, -9), C(48, 80, 114), Enum.Material.Fabric, true) end
part(home, "Rug", V(15, 0.08, 9), V(-12, 1.04, -1), C(112, 106, 87), Enum.Material.Fabric)
part(home, "Table", V(7, 0.4, 4), V(-12, 3.5, -1), C(126, 96, 66), wood, true)
for _, x in ipairs({-14.8, -9.2}) do
    for _, z in ipairs({-2.5, 0.5}) do part(home, "TableLeg", V(0.4, 2.3, 0.4), V(x, 2.3, z), C(99, 77, 55), wood, true) end
end
part(home, "KitchenCounter", V(11, 3, 3), V(3, 2.5, -15), C(181, 184, 163), wood, true)
part(home, "CounterTop", V(11.2, 0.3, 3.3), V(3, 4.1, -15), C(83, 101, 102), Enum.Material.Marble, true)
part(home, "BedFrame", V(8, 1.4, 12), V(-14, 14.7, -8), C(119, 94, 65), wood, true)
part(home, "Mattress", V(7.7, 0.8, 11.5), V(-14, 15.8, -8), C(66, 106, 162), Enum.Material.Fabric, true)
part(home, "Pillow", V(6, 0.5, 2.5), V(-14, 16.4, -12), C(219, 220, 202), Enum.Material.Fabric, true)
part(home, "Wardrobe", V(7, 7, 3), V(-12, 17.5, 15.7), C(138, 113, 79), wood, true)
for _, y in ipairs({10.5, 23.5}) do
    local lamp = part(home, "WarmLamp", V(2, 0.4, 2), V(-4, y, 0), C(255, 216, 145), Enum.Material.Neon, true)
    local light = Instance.new("PointLight")
    light.Color = C(255, 218, 160)
    light.Brightness = 1.5
    light.Range = 30
    light.Shadows = true
    light.Parent = lamp
end
for z = 28, 64, 6 do part(arena, "Path", V(9, 0.12, 4.6), V(0, 0.06, z), C(130, 140, 133), concrete) end
for _, point in ipairs({V(-45, 0, -35), V(45, 0, -36), V(-49, 0, 25), V(48, 0, 31), V(-28, 0, -53), V(29, 0, -55)}) do
    part(arena, "TreeTrunk", V(2, 14, 2), point + V(0, 7, 0), C(105, 86, 62), Enum.Material.Wood, true)
    for i = 1, 3 do
        local leaf = part(arena, "TreeCrown", V(15 - i * 2.3, 8, 15 - i * 2.3), point + V(0, 9 + i * 4, 0), C(44, 94 + i * 5, 67), Enum.Material.Grass, true)
        leaf.Shape = Enum.PartType.Ball
    end
end
for i = -6, 6 do
    if math.abs(i) > 1 then part(arena, "Fence", V(0.6, 5, 0.7), V(i * 7, 2.5, 45), trimColor, wood, true) end
end
for _, x in ipairs({-28, 28}) do
    for _, y in ipairs({1.7, 3.6}) do part(arena, "FenceRail", V(31, 0.4, 0.5), V(x, y, 45), trimColor, wood, true) end
end

local maps = Instance.new("Folder")
maps.Name = "BlueHouse20Maps"
maps:SetAttribute(OWNER, true)
local definitions = {}
for _, definition in ipairs(CONFIG.maps) do definitions[definition.id] = definition end
local function spawnMarker(model, position)
    local marker = part(model, "SpawnPoint", V(1, 1, 1), position, C(70, 125, 255))
    marker.Transparency = 1
    marker.CanCollide = false
    marker.CanTouch = false
    marker.CanQuery = false
end
local function describe(model, id)
    local definition = assert(definitions[id], "Unknown map " .. id)
    model:SetAttribute("MapId", id)
    model:SetAttribute("MapName", definition.name)
    model:SetAttribute("MapHint", definition.hint)
end
describe(arena, "home")
for _, x in ipairs({-6, 0, 6}) do spawnMarker(arena, V(x, 1, 31)); spawnMarker(arena, V(x, 1, 51)) end
local classic = arena:Clone()
classic.Name = "home"
classic.Parent = maps
local function newMap(id, color, material)
    local model = Instance.new("Model")
    model.Name = id
    describe(model, id)
    model.Parent = maps
    for x = -3, 3 do
        for z = -3, 3 do
            local tile = part(model, "Ground", V(20, 3, 20), V(x * 20, -1.5, z * 20), color, material)
            tile:SetAttribute("Ground", true)
        end
    end
    for _, x in ipairs({-6, 0, 6}) do spawnMarker(model, V(x, 1, 47)); spawnMarker(model, V(x, 1, 55)) end
    return model
end
local function climb(model, position, height)
    local p = Instance.new("TrussPart")
    p.Name = "AccessLadder"
    p.Size = V(2, height, 2)
    p.Position = ORIGIN + position + V(0, height / 2, 0)
    p.Anchored = true
    p.Color = C(160, 181, 192)
    p:SetAttribute("ClimbRoute", true)
    p.Parent = model
end
local function shelter(model, position, width, depth, height, color)
    local floor = part(model, "ShelterFloor", V(width, 1, depth), position + V(0, 0.5, 0), C(125, 137, 139), concrete)
    floor:SetAttribute("RoomOrigin", position)
    floor:SetAttribute("RoomWidth", width)
    floor:SetAttribute("RoomDepth", depth)
    floor:SetAttribute("RoomHeight", height)
    part(model, "Roof", V(width + 2, 0.8, depth + 2), position + V(0, height, 0), C(49, 76, 106), Enum.Material.Metal, true)
    part(model, "BackWall", V(width, height, 1), position + V(0, height / 2, -depth / 2), color, concrete, true)
    local wy = math.clamp(height * 0.55, 3.6, height - 3.1)
    local opening = math.clamp(depth * 0.24, 4, 9)
    local edges = {-depth / 2, -depth / 4 - opening / 2, -depth / 4 + opening / 2, depth / 4 - opening / 2, depth / 4 + opening / 2, depth / 2}
    for _, side in ipairs({-1, 1}) do
        part(model, "SideWall", V(1, wy - 3, depth), position + V(side * width / 2, (wy - 3) / 2, 0), color, concrete, true)
        part(model, "SideWall", V(1, height - wy - 3, depth), position + V(side * width / 2, (height + wy + 3) / 2, 0), color, concrete, true)
        for i = 1, 5, 2 do
            part(model, "WindowPier", V(1, 6, edges[i + 1] - edges[i]), position + V(side * width / 2, wy, (edges[i + 1] + edges[i]) / 2), color, concrete, true)
        end
        part(model, "EntranceWall", V((width - 9) / 2, height, 1), position + V(side * (width + 9) / 4, height / 2, depth / 2), color, concrete, true)
        for _, z in ipairs({-depth / 4, depth / 4}) do
            local pane = part(model, "Window", V(0.22, 6, opening), position + V(side * width / 2, wy, z), C(145, 193, 205), Enum.Material.Glass, true)
            pane.Transparency = 0.48
            pane.CanCollide = false
        end
    end
    part(model, "DoorHeader", V(9, math.max(1, height - 9), 1), position + V(0, (height + 9) / 2, depth / 2), color, concrete, true)
    climb(model, position + V(width / 2 + 1.7, 0, 0), height + 3)
end
local function deck(model, position, width, depth, height, color, cover)
    for _, x in ipairs({-width / 2 + 1, width / 2 - 1}) do
        for _, z in ipairs({-depth / 2 + 1, depth / 2 - 1}) do
            part(model, "Support", V(1.5, height, 1.5), position + V(x, height / 2, z), color, Enum.Material.Metal, true)
        end
    end
    part(model, "HighPlatform", V(width, 0.8, depth), position + V(0, height, 0), color, wood)
    climb(model, position + V(width / 2 + 1.6, 0, depth / 2 - 2), height + 2)
    if cover then shelter(model, position + V(0, height + 0.4, 0), width - 2, depth - 2, 9, color) end
end
local function tree(model, position, size, color)
    part(model, "TreeTrunk", V(2 * size, 12 * size, 2 * size), position + V(0, 6 * size, 0), C(106, 82, 54), wood, true)
    for i = 1, 3 do
        local crown = part(model, "TreeCrown", V((13 - i * 2) * size, 7 * size, (13 - i * 2) * size), position + V(0, (9 + i * 3) * size, 0), color, Enum.Material.Grass, true)
        crown.Shape = Enum.PartType.Ball
    end
end
local function cylinder(model, name, position, height, diameter, color, material, destructible)
    local p = part(model, name, V(height, diameter, diameter), position, color, material, destructible)
    p.Shape = Enum.PartType.Cylinder
    p.CFrame = p.CFrame * CFrame.Angles(0, 0, math.pi / 2)
    return p
end

do
    local m = newMap("city", C(99, 107, 115), concrete)
    part(m, "Road", V(16, 0.15, 140), V(0, 0.1, 0), C(51, 59, 70), Enum.Material.Asphalt)
    for z = -60, 60, 14 do part(m, "RoadStripe", V(0.5, 0.03, 6), V(0, 0.2, z), C(226, 215, 151)) end
    shelter(m, V(-30, 0, -15), 34, 35, 31, C(144, 157, 169))
    shelter(m, V(29, 0, -18), 32, 35, 38, C(159, 137, 119))
    shelter(m, V(-32, 0, 28), 28, 24, 17, C(133, 159, 146))
    part(m, "SkyBridge", V(26, 1, 8), V(0, 31, -10), C(126, 154, 173), Enum.Material.Metal)
    for _, z in ipairs({-13.5, -6.5}) do part(m, "BridgeRail", V(26, 1.8, 0.3), V(0, 32.5, z), C(177, 191, 200), Enum.Material.Metal, true) end
    climb(m, V(11, 31, -10), 10)
    for _, z in ipairs({-46, 15, 35}) do
        part(m, "Car", V(7, 3, 11), V(4.5, 2, z), C(52, 106, 169), Enum.Material.Metal, true)
        part(m, "CarGlass", V(6, 2, 5), V(4.5, 4.5, z), C(126, 178, 198), Enum.Material.Glass, true)
    end
end
do
    local m = newMap("island", C(211, 189, 134), Enum.Material.Sand)
    shelter(m, V(-27, 0, 3), 28, 24, 14, C(169, 136, 85))
    shelter(m, V(30, 0, 10), 26, 22, 14, C(170, 149, 97))
    cylinder(m, "Lighthouse", V(0, 17, -27), 34, 15, C(218, 213, 189), concrete)
    for _, y in ipairs({10, 23}) do cylinder(m, "BeaconStripe", V(0, y, -27), 3, 15.3, C(191, 72, 60), concrete) end
    deck(m, V(0, 0, -27), 21, 21, 35, C(197, 192, 162), true)
    part(m, "BeaconLight", V(5, 1, 5), V(0, 43, -27), C(255, 228, 158), Enum.Material.Neon)
    for _, p in ipairs({V(-48, 0, -30), V(46, 0, -35), V(-45, 0, 34), V(47, 0, 38)}) do
        part(m, "PalmTrunk", V(2.5, 19, 2.5), p + V(0, 9.5, 0), C(146, 115, 71), wood, true)
        for i = 1, 6 do
            local leaf = part(m, "PalmLeaf", V(17, 0.6, 3), p + V(0, 19, 0), C(67, 126, 73), Enum.Material.Grass, true)
            leaf.CFrame = leaf.CFrame * CFrame.Angles(0, i * math.pi / 3, 0.16)
        end
    end
    part(m, "Pier", V(11, 1, 29), V(0, 1, 26), C(146, 117, 79), wood)
end
do
    local m = newMap("arctic", C(212, 232, 239), Enum.Material.Snow)
    shelter(m, V(-22, 0, -16), 35, 31, 18, C(197, 211, 215))
    shelter(m, V(27, 0, 9), 31, 31, 18, C(197, 211, 215))
    deck(m, V(28, 0, -35), 20, 20, 35, C(147, 180, 192), true)
    for i = 1, 6 do part(m, "Antenna", V(1, 15, 1), V(21 + i * 2, 48, -35), C(118, 153, 171), Enum.Material.Metal, true) end
    for i = 1, 7 do
        local ice = part(m, "IceBoulder", V(7 + i, 9, 7), V(-53 + i * 15, 3, -56), C(159, 202, 218), Enum.Material.Ice, true)
        ice.CFrame = ice.CFrame * CFrame.Angles(0, i, 0.15)
    end
    part(m, "StationWalkway", V(17, 0.6, 70), V(0, 0.8, 0), C(91, 116, 134), Enum.Material.DiamondPlate)
end
do
    local m = newMap("desert", C(211, 178, 113), Enum.Material.Sand)
    for level = 1, 10 do
        local size = 73 - level * 6
        part(m, "PyramidStep", V(size, 4, size), V(-21, level * 4 - 2, -16), C(190 + level * 2, 159 + level, 102), Enum.Material.Sandstone)
    end
    shelter(m, V(35, 0, 8), 27, 31, 26, C(199, 169, 117))
    for _, x in ipairs({24, 46}) do
        cylinder(m, "TempleColumn", V(x, 13, 25), 26, 3.5, C(223, 192, 140), Enum.Material.Sandstone, true)
    end
    for _, p in ipairs({V(-48, 0, 35), V(52, 0, -35), V(33, 0, 48)}) do
        part(m, "Cactus", V(3, 11, 3), p + V(0, 5.5, 0), C(75, 119, 76), Enum.Material.Grass, true)
        part(m, "CactusArm", V(8, 2, 2), p + V(0, 6, 0), C(75, 119, 76), Enum.Material.Grass, true)
    end
end
do
    local m = newMap("forest", C(58, 95, 66), Enum.Material.Grass)
    for _, p in ipairs({V(-45, 0, -40), V(43, 0, -42), V(-49, 0, 35), V(48, 0, 32), V(-8, 0, -54)}) do tree(m, p, 1.7, C(39, 93, 62)) end
    deck(m, V(-25, 0, -7), 25, 25, 27, C(146, 119, 81), true)
    deck(m, V(25, 0, -7), 25, 25, 27, C(146, 119, 81), true)
    part(m, "SuspensionBridge", V(26, 0.6, 7), V(0, 27, -7), C(159, 130, 84), wood)
    for _, z in ipairs({-10.6, -3.4}) do part(m, "RopeRail", V(27, 0.25, 0.25), V(0, 29.6, z), C(180, 162, 114), wood, true) end
    shelter(m, V(0, 0, 23), 24, 19, 10, C(116, 138, 86))
    part(m, "CampTable", V(13, 1, 7), V(-33, 3, 27), C(132, 103, 67), wood, true)
end
do
    local m = newMap("factory", C(92, 98, 99), concrete)
    shelter(m, V(-15, 0, -5), 55, 47, 28, C(133, 140, 134))
    part(m, "YellowStripe", V(56, 1.2, 0.3), V(-15, 22, 19), C(222, 174, 65), Enum.Material.Neon, true)
    for _, z in ipairs({-33, -7, 21}) do
        cylinder(m, "StorageTank", V(42, 12, z), 24, 17, C(130, 154, 161), Enum.Material.Metal, true)
        climb(m, V(52, 0, z), 27)
    end
    deck(m, V(-37, 0, -34), 18, 18, 40, C(103, 125, 137), true)
    for _, x in ipairs({-30, -10, 10}) do part(m, "Pipe", V(2, 2, 38), V(x, 5, -8), C(173, 130, 65), Enum.Material.Metal, true) end
end
do
    local m = newMap("harbor", C(121, 132, 136), concrete)
    for row = 1, 3 do
        for col = 1, 3 do
            local position = V(-45 + col * 24, 0, -55 + row * 24)
            local height = row == 1 and 20 or 10
            part(m, "Container", V(18, height, 12), position + V(0, height / 2, 0), col % 2 == 0 and C(183, 100, 65) or C(62, 110, 141), Enum.Material.CorrodedMetal, true)
            climb(m, position + V(10.5, 0, 0), height + 2)
        end
    end
    deck(m, V(-49, 0, -18), 17, 21, 39, C(211, 165, 67), true)
    part(m, "CraneArm", V(64, 3, 4), V(-22, 49, -18), C(220, 176, 71), Enum.Material.Metal, true)
    shelter(m, V(37, 0, 30), 27, 23, 16, C(156, 170, 172))
    part(m, "CargoShipHull", V(13, 7, 75), V(60, 3.5, -10), C(48, 70, 88), Enum.Material.Metal)
    part(m, "ShipDeck", V(14, 0.8, 71), V(60, 7.5, -10), C(158, 164, 157), wood)
    climb(m, V(51, 0, 15), 11)
end
do
    local m = newMap("castle", C(92, 117, 80), Enum.Material.Grass)
    for _, x in ipairs({-37, 37}) do
        for _, z in ipairs({-35, 25}) do
            deck(m, V(x, 0, z), 22, 22, 35, C(145, 153, 155), true)
            for n = -2, 2 do part(m, "Battlement", V(3, 3, 3), V(x + n * 4.2, 47, z - 10), C(160, 166, 160), Enum.Material.Cobblestone, true) end
        end
    end
    part(m, "NorthRampart", V(76, 1, 9), V(0, 26, -35), C(147, 150, 142), Enum.Material.Cobblestone)
    for _, x in ipairs({-37, 37}) do part(m, "SideRampart", V(9, 1, 61), V(x, 26, -5), C(147, 150, 142), Enum.Material.Cobblestone) end
    shelter(m, V(0, 0, -10), 32, 26, 20, C(157, 163, 155))
    for _, x in ipairs({-12, 12}) do part(m, "GatePillar", V(5, 18, 5), V(x, 9, 33), C(151, 157, 147), Enum.Material.Cobblestone, true) end
    part(m, "GateArch", V(29, 4, 5), V(0, 18, 33), C(151, 157, 147), Enum.Material.Cobblestone, true)
end
do
    local m = newMap("sky", C(147, 178, 174), Enum.Material.Grass)
    for _, p in ipairs(m:GetChildren()) do
        if p:IsA("BasePart") and p:GetAttribute("Ground") then
            local q = (p.Position - ORIGIN) / 20
            if math.abs(q.X) > 0.5 and math.abs(q.Z) > 0.5 and (math.abs(q.X) > 1.5 or math.abs(q.Z) > 1.5) then p:Destroy() end
        end
    end
    shelter(m, V(0, 0, 0), 33, 33, 31, C(211, 218, 204))
    for _, x in ipairs({-47, 47}) do
        deck(m, V(x, 0, 0), 22, 25, 24, C(170, 195, 195), true)
        part(m, "CloudBridge", V(25, 1, 7), V(x / 2, 24, 0), C(192, 213, 209), wood)
    end
    climb(m, V(15, 24, 4), 11)
    for i = 1, 9 do
        local cloud = part(m, "Cloud", V(23, 6, 15), V(math.sin(i * 2) * 58, -10, math.cos(i * 2) * 58), C(222, 236, 239), Enum.Material.SmoothPlastic)
        cloud.Shape = Enum.PartType.Ball
        cloud.CanCollide = false
        cloud.CanQuery = false
        cloud.Transparency = 0.45
    end
end
do
    local m = newMap("volcanic", C(66, 66, 70), Enum.Material.Basalt)
    shelter(m, V(-20, 0, 10), 36, 31, 27, C(135, 143, 143))
    deck(m, V(35, 0, 11), 25, 25, 38, C(112, 124, 136), true)
    part(m, "ResearchBridge", V(33, 1, 7), V(8, 27, 10), C(156, 154, 138), Enum.Material.Metal)
    climb(m, V(23, 27, 10), 14)
    for i = 1, 5 do cylinder(m, "Caldera", V(-30, i * 3.5 - 1.75, -35), 3.5, 48 - i * 7, C(89, 80, 74), Enum.Material.Basalt) end
    for _, p in ipairs({V(31, 0.2, -35), V(-42, 0.2, 37)}) do
        local lava = part(m, "LavaPool", V(17, 0.3, 17), p, C(255, 116, 37), Enum.Material.Neon)
        lava:SetAttribute("MapDamage", 20)
    end
end
do
    local m = newMap("railway", C(117, 120, 112), Enum.Material.Pebble)
    for _, x in ipairs({-35, -8, 19}) do
        for _, offset in ipairs({-3.5, 3.5}) do part(m, "Rail", V(0.5, 0.5, 128), V(x + offset, 0.3, 0), C(146, 156, 160), Enum.Material.Metal) end
        for z = -60, 60, 8 do part(m, "Sleeper", V(11, 0.3, 1.5), V(x, 0.15, z), C(108, 91, 72), wood) end
        for _, z in ipairs({-24, 6}) do shelter(m, V(x, 1, z), 12, 23, 10, x == -8 and C(180, 79, 60) or C(66, 115, 137)) end
    end
    deck(m, V(48, 0, -10), 25, 31, 37, C(160, 166, 157), true)
    part(m, "StationCanopy", V(110, 1, 14), V(0, 29, -47), C(76, 109, 130), Enum.Material.Metal, true)
    for _, x in ipairs({-48, 0, 48}) do part(m, "CanopyPillar", V(2, 29, 2), V(x, 14.5, -47), C(118, 135, 142), Enum.Material.Metal, true) end
    climb(m, V(53, 0, -43), 33)
end

local detailCounts = {}
local function detail(model, name, size, position, color, material, attachment, frame)
    local count = detailCounts[model] or 0
    if count >= CONFIG.detailBudget then return nil end
    detailCounts[model] = count + 1
    local p = part(attachment or model, name, size, position, color, material)
    if frame then p.CFrame = frame end
    p:SetAttribute("Decoration", true)
    p.CanCollide, p.CanTouch, p.CanQuery = false, false, false
    if attachment then
        p.Anchored = false
        p.Massless = true
        local weld = Instance.new("WeldConstraint")
        weld.Part0, weld.Part1 = attachment, p
        weld.Parent = p
    end
    return p
end
local function detailBall(model, position, size, color)
    local p = detail(model, "FoliageDetail", size, position, color, Enum.Material.SmoothPlastic)
    if p then p.Shape = Enum.PartType.Ball end
    return p
end
local function lamp(model, position, color, height)
    height = height or 9
    detail(model, "LampFoot", V(1.4, 0.4, 1.4), position + V(0, 0.2, 0), C(74, 91, 104), Enum.Material.Metal)
    detail(model, "LampPost", V(0.35, height, 0.35), position + V(0, height / 2, 0), C(65, 83, 96), Enum.Material.Metal)
    local housing = detail(model, "LampHousing", V(1.8, 1.6, 1.8), position + V(0, height, 0), C(126, 153, 166), Enum.Material.Glass)
    if housing then housing.Transparency = 0.65 end
    local bulb = detail(model, "LampBulb", V(1.35, 1.05, 1.35), position + V(0, height, 0), color, Enum.Material.Neon)
    if bulb then
        local light = Instance.new("PointLight")
        light.Color, light.Brightness, light.Range = color, 0.7, 18
        light.Shadows = false
        light.Parent = bulb
    end
end
local function bench(model, position, color)
    detail(model, "BenchSeat", V(8, 0.4, 2.4), position + V(0, 2, 0), color, wood)
    detail(model, "BenchBack", V(8, 1.6, 0.3), position + V(0, 3, -1.1), color, wood)
    for _, x in ipairs({-3, 3}) do detail(model, "BenchLeg", V(0.4, 2, 2), position + V(x, 1, 0), C(62, 76, 81), Enum.Material.Metal) end
end
local function signboard(model, position, titleText, subText)
    local p = detail(model, "Wayfinding", V(10, 3, 0.3), position + V(0, 4, 0), C(25, 46, 67), Enum.Material.Metal)
    if not p then return end
    detail(model, "SignPost", V(0.35, 4, 0.35), position + V(0, 2, 0), C(127, 148, 154), Enum.Material.Metal)
    local gui = Instance.new("SurfaceGui")
    gui.Face = Enum.NormalId.Back
    gui.CanvasSize = Vector2.new(600, 180)
    gui.Parent = p
    local text = Instance.new("TextLabel")
    text.Size = UDim2.fromScale(0.94, 0.9)
    text.Position = UDim2.fromScale(0.03, 0.05)
    text.BackgroundTransparency = 1
    text.Font = Enum.Font.GothamBold
    text.TextColor3 = C(210, 230, 247)
    text.TextSize = 30
    text.TextWrapped = true
    text.Text = titleText .. "\n" .. subText
    text.Parent = gui
end
local function barrel(model, position, color)
    local body = detail(model, "Barrel", V(4, 2.8, 2.8), position + V(0, 2, 0), color, Enum.Material.Metal)
    if body then
        body.Shape = Enum.PartType.Cylinder
        body.CFrame = body.CFrame * CFrame.Angles(0, 0, math.pi / 2)
        for _, y in ipairs({0.8, 3.2}) do
            local ring = detail(model, "BarrelBand", V(0.25, 2.9, 2.9), position + V(0, y, 0), C(62, 72, 79), Enum.Material.Metal)
            if ring then ring.Shape = Enum.PartType.Cylinder; ring.CFrame = ring.CFrame * CFrame.Angles(0, 0, math.pi / 2) end
        end
    end
end
local function roomDetails(model, floor)
    local p = floor:GetAttribute("RoomOrigin")
    local w, d, h = floor:GetAttribute("RoomWidth"), floor:GetAttribute("RoomDepth"), floor:GetAttribute("RoomHeight")
    local x = -w / 2 + 3.5
    detail(model, "Desk", V(math.min(9, w * 0.4), 0.4, 3), p + V(x + 1.5, 3.4, -d / 2 + 4), C(153, 126, 90), wood, floor)
    for _, dx in ipairs({-1, 4}) do detail(model, "DeskLeg", V(0.35, 2.4, 0.35), p + V(x + dx, 2.1, -d / 2 + 4), C(98, 108, 111), Enum.Material.Metal, floor) end
    detail(model, "MonitorCase", V(3, 2, 0.35), p + V(x + 1, 4.6, -d / 2 + 3.2), C(38, 52, 65), Enum.Material.Metal, floor)
    detail(model, "MonitorScreen", V(2.65, 1.6, 0.12), p + V(x + 1, 4.6, -d / 2 + 3.45), C(72, 150, 188), Enum.Material.Neon, floor)
    detail(model, "ChairSeat", V(2.2, 0.35, 2.1), p + V(x + 1, 2.4, -d / 2 + 7), C(59, 97, 123), Enum.Material.Fabric, floor)
    detail(model, "ChairBack", V(2.2, 2.6, 0.3), p + V(x + 1, 3.3, -d / 2 + 8), C(59, 97, 123), Enum.Material.Fabric, floor)
    for level = 1, 3 do
        detail(model, "Shelf", V(2, 0.25, math.min(8, d * 0.35)), p + V(w / 2 - 2, 1.6 + level * 1.5, -d / 2 + 6), C(132, 112, 81), wood, floor)
        detail(model, "StoredSupplies", V(1.4, 1, 1.4), p + V(w / 2 - 2, 2.2 + level * 1.5, -d / 2 + 5), level % 2 == 0 and C(176, 144, 82) or C(94, 127, 138), Enum.Material.SmoothPlastic, floor)
    end
    local ceilingLamp = detail(model, "InteriorLight", V(4, 0.2, 1.5), p + V(0, h - 0.8, 0), C(255, 226, 175), Enum.Material.Neon, floor)
    if ceilingLamp then
        local light = Instance.new("PointLight")
        light.Color, light.Brightness, light.Range = C(255, 220, 173), 0.65, math.min(32, w)
        light.Parent = ceilingLamp
    end
    if h >= 20 and w >= 24 then
        local level = math.floor(h * 0.47)
        part(model, "Mezzanine", V(w * 0.48, 1, d * 0.65), p + V(-w * 0.24, level + 0.5, -d * 0.12), C(136, 142, 132), wood)
        local steps = math.clamp(math.ceil(level / 0.9), 8, 22)
        local tread = (d * 0.65) / steps
        for i = 1, steps do part(model, "InteriorStair", V(5, 0.8, tread + 0.1), p + V(3.1, 0.6 + level * i / steps, d * 0.35 - tread * i), C(153, 151, 131), wood) end
        for i = 1, 5 do detail(model, "MezzanineRailing", V(0.18, 2.8, 0.18), p + V(-w * 0.48 + i * w * 0.08, level + 2.4, d * 0.205), C(190, 198, 188), Enum.Material.Metal, floor) end
        detail(model, "MezzanineHandrail", V(w * 0.48, 0.2, 0.2), p + V(-w * 0.24, level + 3.7, d * 0.205), C(190, 198, 188), Enum.Material.Metal, floor)
    end
end
local function artPass(model)
    local definition = definitions[model:GetAttribute("MapId")]
    local hex = definition.ground or "#49645c"
    local groundColor = C(tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16))
    local snapshot = model:GetDescendants()
    local bridgeNames = {SkyBridge = true, SuspensionBridge = true, CloudBridge = true, ResearchBridge = true, NorthRampart = true, SideRampart = true}
    for index, p in ipairs(snapshot) do
        if p:IsA("BasePart") and not p:GetAttribute("Decoration") then
            if p:GetAttribute("Ground") then
                p.Color = groundColor:Lerp(C(231, 237, 223), (index % 5) * 0.018)
                if index % 3 == 0 then
                    for j = 1, 2 do
                        local frame = p.CFrame * CFrame.new(math.sin(index + j * 4) * 7, p.Size.Y / 2 + 0.035, math.cos(index * 2 + j) * 7)
                        detail(model, "SurfaceVariation", V(2.5 + j, 0.05, 1.2 + j), frame.Position - ORIGIN, p.Color:Lerp(C(176, 192, 169), 0.15), p.Material, p, frame)
                    end
                end
            elseif bridgeNames[p.Name] then
                local alongX = p.Size.X >= p.Size.Z
                for _, side in ipairs({-1, 1}) do
                    local offset = alongX and V(0, p.Size.Y / 2 + 2, side * (p.Size.Z / 2 - 0.2)) or V(side * (p.Size.X / 2 - 0.2), p.Size.Y / 2 + 2, 0)
                    local frame = p.CFrame * CFrame.new(offset)
                    local rail = part(model, "BridgeGuard", alongX and V(p.Size.X, 0.7, 0.3) or V(0.3, 0.7, p.Size.Z), frame.Position - ORIGIN, C(164, 188, 189), Enum.Material.Metal, true)
                    rail.CFrame = frame
                    local length = alongX and p.Size.X or p.Size.Z
                    for n = -math.floor(length / 12), math.floor(length / 12) do
                        local localPoint = alongX and V(n * 6, p.Size.Y / 2 + 1, offset.Z) or V(offset.X, p.Size.Y / 2 + 1, n * 6)
                        local postFrame = p.CFrame * CFrame.new(localPoint)
                        detail(model, "BridgePost", V(0.2, 2, 0.2), postFrame.Position - ORIGIN, C(138, 164, 171), Enum.Material.Metal, p, postFrame)
                    end
                end
            elseif (p.Name == "BackWall" or p.Name == "EntranceWall") and p.Size.Y > 5 and p.Size.X > 5 then
                for y = -p.Size.Y / 2 + 3, p.Size.Y / 2 - 1, 4 do
                    local frame = p.CFrame * CFrame.new(0, y, p.Size.Z / 2 + 0.04)
                    detail(model, "FacadeCourse", V(p.Size.X - 0.2, 0.09, 0.08), frame.Position - ORIGIN, p.Color:Lerp(C(69, 92, 104), 0.24), p.Material, p, frame)
                end
            elseif p.Name == "Roof" and p.Size.X > 18 and p.Size.Z > 15 and (definition.id == "factory" or definition.id == "city" or definition.id == "arctic") then
                local at = p.CFrame * CFrame.new(p.Size.X * 0.25, p.Size.Y / 2 + 1, -p.Size.Z * 0.22)
                detail(model, "RoofVent", V(4, 2, 3.5), at.Position - ORIGIN, C(138, 160, 169), Enum.Material.Metal, p, at)
                for j = -2, 2 do
                    local frame = at * CFrame.new(j * 0.65, 1.05, 0)
                    detail(model, "VentGrille", V(0.18, 0.1, 3), frame.Position - ORIGIN, C(62, 85, 101), Enum.Material.Metal, p, frame)
                end
            end
        end
    end
    for i = -2, 2 do
        local height = 24 + math.abs(math.sin(i * 2.3 + #definition.id)) * 24
        local color = groundColor:Lerp(C(127, 154, 169), 0.4)
        local p = detail(model, "DistantLandscape", V(36, height, 34), V(i * 49, height / 2 - 5, -108 - math.abs(i) * 7), color, Enum.Material.Rock)
        if p then
            p.CastShadow = false
            if definition.id == "sky" or definition.id == "arctic" or definition.id == "island" then p.Shape = Enum.PartType.Ball end
            if definition.id == "sky" then p.Color = C(203, 227, 235); p.Transparency = 0.6; p.Size = V(48, 12, 36); p.Position = ORIGIN + V(i * 49, 10, -108) end
            if definition.id == "city" or definition.id == "factory" or definition.id == "railway" then p.Material = Enum.Material.Concrete; p.Size = V(18 + i % 3 * 5, height, 22) end
        end
    end
    model:SetAttribute("ArtVersion", CONFIG.version)
end
local function finishMap(model)
    local id = model:GetAttribute("MapId")
    signboard(model, V(13, 0, 47), definitions[id].name, "ЛЕСТНИЦЫ ВЕДУТ НАВЕРХ")
    for _, p in ipairs(model:GetDescendants()) do
        if p:IsA("BasePart") and p:GetAttribute("RoomOrigin") then roomDetails(model, p) end
        if p:IsA("BasePart") and p.Name == "Window" and id ~= "home" then
            local at = p.Position - ORIGIN
            local side = p.Size.X < 0.5
            detail(model, "Mullion", side and V(0.35, p.Size.Y + 0.3, 0.16) or V(0.16, p.Size.Y + 0.3, 0.35), at, C(196, 211, 205), Enum.Material.Metal, p)
            detail(model, "WindowBar", side and V(0.35, 0.17, p.Size.Z) or V(p.Size.X, 0.17, 0.35), at, C(196, 211, 205), Enum.Material.Metal, p)
            for _, y in ipairs({-1, 1}) do detail(model, "WindowSeal", side and V(0.4, 0.2, p.Size.Z + 0.4) or V(p.Size.X + 0.4, 0.2, 0.4), at + V(0, y * p.Size.Y / 2, 0), C(184, 198, 192), Enum.Material.Metal, p) end
        elseif p:IsA("BasePart") and p.Name == "Roof" and p.Size.X > 12 and p.Size.Z > 12 then
            local at = p.Position - ORIGIN
            for _, z in ipairs({-1, 1}) do detail(model, "RoofGutter", V(p.Size.X, 0.25, 0.35), at + V(0, -0.2, z * p.Size.Z / 2), C(112, 137, 151), Enum.Material.Metal, p) end
            for i = -2, 2 do detail(model, "RoofSeam", V(p.Size.X, 0.1, 0.1), at + V(0, 0.45, i * p.Size.Z / 5), C(78, 112, 137), Enum.Material.Metal, p) end
        end
    end
    artPass(model)
    local generator = part(model, "RescueGenerator", V(4.4, 3.6, 3.5), V(-5, 2.2, 40), C(49, 70, 91), Enum.Material.Metal)
    generator:SetAttribute("RescueGenerator", true)
    local lampPart = part(generator, "BeaconLamp", V(1.1, 1.1, 1.1), V(-5, 4.6, 40), C(226, 158, 65), Enum.Material.Neon)
    lampPart.Shape = Enum.PartType.Ball
    local beaconLight = Instance.new("PointLight")
    beaconLight.Brightness, beaconLight.Range, beaconLight.Color = 0.7, 12, C(255, 180, 92)
    beaconLight.Parent = lampPart
    for _, x in ipairs({-1, 1}) do part(generator, "BeaconHandle", V(0.3, 0.3, 2.4), V(-5 + x * 2.5, 3.4, 40), C(164, 184, 198), Enum.Material.Metal) end
    model:SetAttribute("DetailParts", detailCounts[model] or 0)
end
-- Theme-specific props are built once, then cloned with their arena each round.
for _, model in ipairs(maps:GetChildren()) do
    local id = model:GetAttribute("MapId")
    if id == "home" then
        for _, x in ipairs({-17, 17}) do
            detail(model, "FlowerBed", V(9, 1, 3), V(x, 0.5, 22), C(118, 87, 58), wood)
            for i = -2, 2 do
                detail(model, "FlowerStem", V(0.12, 1.3, 0.12), V(x + i * 1.4, 1.4, 22), C(76, 123, 65))
                detailBall(model, V(x + i * 1.4, 2.1, 22), V(0.8, 0.6, 0.8), i % 2 == 0 and C(225, 185, 99) or C(151, 178, 226))
            end
            lamp(model, V(x, 0, 32), C(255, 214, 151), 8)
        end
        bench(model, V(-34, 0, 18), C(135, 104, 72))
        signboard(model, V(13, 0, 37), "ДОМ 01", "НЕ ЗАБУДЬ ПРО ЛЕСТНИЦУ СПРАВА")
        detail(model, "Mailbox", V(2.8, 1.6, 1.8), V(13, 3, 42), C(62, 111, 164), Enum.Material.Metal)
        detail(model, "MailboxPost", V(0.4, 2.5, 0.4), V(13, 1.3, 42), C(131, 105, 72), wood)
        for _, x in ipairs({-22, 22}) do detail(model, "DrainPipe", V(0.35, 24, 0.35), V(x, 13, 18.8), C(148, 163, 160), Enum.Material.Metal) end
    elseif id == "city" then
        for _, z in ipairs({-47, 5, 40}) do
            for _, x in ipairs({-11, 11}) do lamp(model, V(x, 0, z), C(240, 213, 161), 12) end
        end
        for i = -4, 4 do detail(model, "Crosswalk", V(15, 0.05, 0.65), V(0, 0.22, 42 + i * 1.2), C(219, 220, 200)) end
        bench(model, V(-29, 0, 46), C(131, 112, 91))
        signboard(model, V(47, 0, 23), "СЕКТОР B", "ПЕРЕХОД МЕЖДУ КРЫШАМИ")
        for _, z in ipairs({-46, 15, 35}) do
            for _, side in ipairs({-1, 1}) do
                detail(model, "Headlight", V(1.2, 0.6, 0.2), V(4.5 + side * 2.3, 2.6, z + 5.6), C(255, 224, 158), Enum.Material.Neon)
                for _, dz in ipairs({-3.5, 3.5}) do detailBall(model, V(4.5 + side * 3.5, 1.3, z + dz), V(0.7, 2, 2), C(39, 44, 49)) end
            end
        end
    elseif id == "island" then
        local ocean = detail(model, "DistantOcean", V(280, 0.3, 280), V(0, -4, 0), C(43, 115, 148), Enum.Material.SmoothPlastic)
        if ocean then ocean.Transparency = 0.25 end
        for i = 1, 7 do
            detail(model, "PierPost", V(0.4, 3, 0.4), V(5.4, 2.3, 10 + i * 4), C(139, 112, 75), wood)
            detail(model, "PierPlank", V(11, 0.1, 0.3), V(0, 1.55, 12 + i * 3.5), C(111, 87, 57), wood)
        end
        barrel(model, V(-43, 0, 12), C(120, 101, 66)); barrel(model, V(-40, 0, 16), C(137, 112, 75))
        bench(model, V(38, 0, 30), C(168, 139, 88))
        lamp(model, V(10, 0, -15), C(255, 223, 151), 7)
        for i = 1, 6 do detailBall(model, V(-56 + i * 17, 0.4, 59), V(1, 0.4, 0.8), C(236, 219, 178)) end
    elseif id == "arctic" then
        for i = 1, 4 do
            local panel = detail(model, "SolarPanel", V(9, 0.5, 6), V(-45 + i * 12, 3, 33), C(35, 77, 128), Enum.Material.Glass)
            if panel then panel.CFrame = panel.CFrame * CFrame.Angles(-0.2, 0, 0) end
            for row = -2, 2 do detail(model, "SolarGrid", V(0.08, 0.06, 5.8), V(-45 + i * 12 + row * 1.6, 3.4, 33), C(130, 174, 211), Enum.Material.Metal) end
        end
        for _, x in ipairs({-48, 48}) do lamp(model, V(x, 0, 24), C(158, 215, 255), 10) end
        for i = 1, 6 do detailBall(model, V(-55 + i * 17, 1.4, -50), V(13, 3.2, 8), C(228, 241, 245)) end
        signboard(model, V(-41, 0, 12), "ПОЛЯРНАЯ СТАНЦИЯ", "СВЯЗЬ / ЭНЕРГОБЛОК")
    elseif id == "desert" then
        for _, x in ipairs({-57, 55}) do
            detail(model, "Obelisk", V(4, 18, 4), V(x, 9, 34), C(202, 170, 117), Enum.Material.Sandstone)
            for i = 1, 5 do detail(model, "StoneGlyph", V(1.3, 0.25, 0.12), V(x, 3 + i * 2.2, 36.1), C(128, 105, 72)) end
        end
        for i = 1, 9 do detailBall(model, V(-55 + i * 11, 0.5, 58), V(2 + i % 3, 1.6, 2), C(184, 151, 100)) end
        local water = detail(model, "OasisPool", V(17, 0.15, 12), V(35, 0.12, -39), C(61, 151, 163), Enum.Material.Glass)
        if water then water.Transparency = 0.25 end
        bench(model, V(34, 0, 32), C(173, 143, 92))
        signboard(model, V(9, 0, 33), "ДРЕВНИЙ ПУТЬ", "ПИРАМИДА / ХРАМ")
    elseif id == "forest" then
        for _, x in ipairs({-25, 25}) do
            detail(model, "OldTreeTrunk", V(4, 26, 4), V(x, 13, -7), C(105, 82, 55), wood)
            lamp(model, V(x - 7, 27.4, -1), C(255, 203, 120), 5)
        end
        for i = -8, 8 do detail(model, "BridgeBoard", V(1.4, 0.16, 7), V(i * 1.5, 27.4, -7), i % 2 == 0 and C(149, 119, 78) or C(131, 103, 67), wood) end
        bench(model, V(-30, 0, 34), C(125, 91, 57))
        for i = 1, 7 do
            detail(model, "MushroomStem", V(0.4, 1, 0.4), V(39 + math.sin(i) * 7, 0.5, 33 + math.cos(i) * 7), C(211, 201, 159))
            detailBall(model, V(39 + math.sin(i) * 7, 1.2, 33 + math.cos(i) * 7), V(1.6, 0.6, 1.6), C(161, 96, 72))
        end
    elseif id == "factory" then
        for i = 1, 8 do detail(model, "SafetyStripe", V(4, 0.05, 0.8), V(-18 + i * 5, 0.12, 39), C(227, 178, 64)) end
        for i = 1, 4 do barrel(model, V(-51, 0, -18 + i * 11), i % 2 == 0 and C(160, 111, 53) or C(73, 107, 121)) end
        signboard(model, V(24, 0, 38), "СЕКТОР 07", "ВЫХОД К ВЫШКЕ СЛЕВА")
        for _, z in ipairs({-33, -7, 21}) do
            for y = 1, 3 do detail(model, "TankBrace", V(17.2, 0.4, 0.4), V(42, y * 6, z + 8.5), C(73, 94, 105), Enum.Material.Metal) end
            detail(model, "TankGauge", V(1, 5, 0.2), V(42, 13, z + 8.65), C(84, 182, 169), Enum.Material.Neon)
        end
        lamp(model, V(-49, 0, 31), C(255, 186, 101), 12)
    elseif id == "harbor" then
        for _, p in ipairs(model:GetChildren()) do
            if p.Name == "Container" then
                local at = p.Position - ORIGIN
                for i = -3, 3 do detail(model, "ContainerRib", V(0.14, p.Size.Y - 0.4, 0.18), at + V(i * 2.3, 0, 6.1), p.Color:Lerp(C(235, 235, 220), 0.18), Enum.Material.Metal, p) end
                detail(model, "ContainerLock", V(0.18, p.Size.Y - 1, 0.3), at + V(0, 0, -6.1), C(186, 197, 190), Enum.Material.Metal, p)
            end
        end
        detail(model, "CraneCable", V(0.15, 30, 0.15), V(7, 33, -18), C(55, 66, 74), Enum.Material.Metal)
        detail(model, "CargoHook", V(3, 1, 2), V(7, 18, -18), C(202, 166, 85), Enum.Material.Metal)
        for i = 1, 7 do detailBall(model, V(52.8, 4.2, -40 + i * 8), V(0.3, 1.5, 1.5), C(156, 205, 212)) end
        lamp(model, V(-45, 0, 32), C(255, 222, 159), 13)
    elseif id == "castle" then
        for _, x in ipairs({-12, 12}) do
            detail(model, "RoyalBanner", V(4.3, 9, 0.15), V(x, 13, 35.6), C(45, 91, 172), Enum.Material.Fabric)
            detail(model, "BannerEmblem", V(1.3, 3.4, 0.18), V(x, 13, 35.8), C(221, 193, 116), Enum.Material.Metal)
            lamp(model, V(x * 1.6, 0, 34), C(255, 191, 105), 8)
        end
        for _, x in ipairs({-37, 37}) do
            for _, z in ipairs({-35, 25}) do
                for i = 1, 5 do detail(model, "StoneCourse", V(22.2, 0.18, 0.3), V(x, 35 + i * 1.6, z + 11), C(111, 124, 128), Enum.Material.Cobblestone) end
            end
        end
        bench(model, V(-22, 0, 11), C(118, 96, 70)); bench(model, V(22, 0, 11), C(118, 96, 70))
    elseif id == "sky" then
        for _, x in ipairs({-47, 47}) do
            lamp(model, V(x, 24.4, 7), C(128, 215, 251), 5)
            for i = 1, 5 do detail(model, "HangingChain", V(0.18, 3, 0.18), V(x + 8, 22 - i * 3, 11), C(168, 193, 200), Enum.Material.Metal) end
        end
        for i = -3, 3 do detail(model, "TempleInlay", V(0.2, 0.06, 30), V(i * 3, 31.5, 0), C(122, 193, 218), Enum.Material.Neon) end
        bench(model, V(0, 0, -49), C(163, 184, 176))
        signboard(model, V(0, 0, 28), "НЕБЕСНЫЙ ХРАМ", "ДЕРЖИСЬ ОСНОВНОГО МОСТА")
    elseif id == "volcanic" then
        for i = 1, 9 do
            local crack = detail(model, "LavaFissureGlow", V(0.22, 0.06, 6), V(26 + math.sin(i) * 9, 0.12, -34 + math.cos(i) * 9), C(255, 125, 42), Enum.Material.Neon)
            if crack then crack.CFrame = crack.CFrame * CFrame.Angles(0, i * 0.7, 0) end
        end
        signboard(model, V(-25, 0, 35), "ГОРЯЧАЯ ЗОНА", "НЕ НАСТУПАЙ НА ЛАВУ")
        barrel(model, V(-46, 0, 12), C(161, 117, 63))
        lamp(model, V(30, 38.5, 15), C(179, 221, 249), 6)
        detail(model, "Telescope", V(2.5, 2.5, 9), V(35, 43, 6), C(161, 178, 187), Enum.Material.Metal)
        detail(model, "TelescopeLens", V(2, 2, 0.2), V(35, 43, 10.6), C(88, 160, 195), Enum.Material.Glass)
    elseif id == "railway" then
        for _, x in ipairs({-35, -8, 19}) do
            for _, z in ipairs({-24, 6}) do
                for _, side in ipairs({-1, 1}) do
                    for _, dz in ipairs({-7, 7}) do detailBall(model, V(x + side * 6, 1.4, z + dz), V(0.9, 2.8, 2.8), C(44, 54, 64)) end
                end
                detail(model, "TrainBumper", V(9, 0.8, 1), V(x, 2.5, z + 12), C(74, 82, 83), Enum.Material.Metal)
            end
        end
        for _, x in ipairs({-46, 32}) do
            detail(model, "SignalMast", V(0.5, 9, 0.5), V(x, 4.5, 32), C(104, 121, 130), Enum.Material.Metal)
            detail(model, "SignalBox", V(1.8, 3.8, 0.6), V(x, 9, 32), C(41, 54, 65), Enum.Material.Metal)
            for i = 1, 3 do detailBall(model, V(x, 10.8 - i * 0.9, 32.4), V(0.7, 0.7, 0.2), i == 3 and C(102, 217, 145) or C(117, 85, 68)) end
        end
        bench(model, V(47, 0, 31), C(138, 115, 83))
    end
    finishMap(model)
end
do
    local offset = V(CONFIG.lab.offset[1], CONFIG.lab.offset[2], CONFIG.lab.offset[3])
    local facility = Instance.new("Model")
    facility.Name = "laboratory"
    facility.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
    describe(facility, "laboratory")
    facility:SetAttribute("PermanentMap", true)
    facility:SetAttribute("LabOrigin", ORIGIN + offset)
    facility.Parent = maps
    local structures = Instance.new("Model")
    structures.Name = "Structures"
    structures.Parent = facility
    local protected = Instance.new("Model")
    protected.Name = "Protected"
    protected.Parent = facility
    local capsules = Instance.new("Folder")
    capsules.Name = "Capsules"
    capsules.Parent = facility
    local pads = Instance.new("Folder")
    pads.Name = "LaunchPads"
    pads.Parent = facility
    local function labPart(parent, name, size, position, color, material, breakable)
        local p = part(parent, name, size, offset + position, color, material)
        if breakable then p:SetAttribute("LabBreakable", true) end
        return p
    end
    local function labText(parent, titleText, subText)
        local surface = Instance.new("SurfaceGui")
        surface.Face = Enum.NormalId.Back
        surface.CanvasSize = Vector2.new(700, 220)
        surface.Parent = parent
        local label = Instance.new("TextLabel")
        label.Size, label.Position = UDim2.fromScale(0.94, 0.9), UDim2.fromScale(0.03, 0.05)
        label.BackgroundTransparency = 1
        label.Font, label.TextSize, label.TextWrapped = Enum.Font.GothamBold, 32, true
        label.TextColor3 = C(219, 240, 246)
        label.Text = titleText .. "\n" .. subText
        label.Parent = surface
    end
    labPart(protected, "Foundation", V(220, 4, 200), V(0, -2, 0), C(71, 86, 95), Enum.Material.Concrete)
    labPart(protected, "PoliceAccessRoad", V(48, 1, 100), V(0, -0.5, 138), C(47, 59, 69), Enum.Material.Asphalt)
    for z = 100, 178, 12 do labPart(protected, "RoadStripe", V(0.5, 0.06, 5), V(0, 0.04, z), C(223, 216, 167)) end
    for x = -3, 3 do
        for z = -3, 2 do
            labPart(structures, "FloorPanel", V(13.6, 0.2, 13.6), V(x * 14, 0.12, z * 14 - 10), C(125 + (x + z) % 2 * 8, 144, 151), Enum.Material.DiamondPlate, true)
        end
    end
    for _, z in ipairs({-61, 24}) do
        for x = -42, 42, 12 do
            if z < 0 or math.abs(x) > 7 then
                labPart(structures, "ContainmentWall", V(11.8, 16, 1.2), V(x, 8, z), C(154, 174, 180), Enum.Material.Concrete, true)
                local glass = labPart(structures, "ObservationWindow", V(8, 5.5, 0.3), V(x, 10, z + 0.8), C(107, 184, 204), Enum.Material.Glass, true)
                glass.Transparency = 0.4
            end
        end
    end
    for _, x in ipairs({-48, 48}) do
        for z = -54, 18, 12 do labPart(structures, "SideWall", V(1.2, 16, 11.8), V(x, 8, z), C(147, 169, 177), Enum.Material.Metal, true) end
    end
    for x = -36, 36, 24 do
        for z = -49, 11, 20 do labPart(structures, "RoofPanel", V(23.7, 0.8, 19.7), V(x, 24, z), C(58, 86, 110), Enum.Material.Metal, true) end
    end
    for _, x in ipairs({-47, 47}) do
        labPart(structures, "Gallery", V(10, 0.8, 75), V(x, 16, -18), C(121, 146, 159), Enum.Material.Metal, true)
        local ladder = Instance.new("TrussPart")
        ladder.Name = "LaboratoryLadder"; ladder.Size = V(2, 27, 2); ladder.Position = ORIGIN + offset + V(x + (x < 0 and -3 or 3), 13.5, 18)
        ladder.Anchored = true; ladder.Color = C(117, 191, 211); ladder:SetAttribute("ClimbRoute", true); ladder.Parent = protected
    end
    for _, x in ipairs({-37, 37}) do
        for _, z in ipairs({-48, -12, 17}) do labPart(structures, "SupportPillar", V(2, 24, 2), V(x, 12, z), C(119, 146, 154), Enum.Material.Metal, true) end
    end
    local core = labPart(structures, "ReactorCore", V(16, 12, 12), V(0, 8, -33), C(106, 223, 180), Enum.Material.Neon, true)
    core.Shape = Enum.PartType.Cylinder
    core.CFrame = CFrame.new(core.Position) * CFrame.Angles(0, 0, math.pi / 2)
    local coreLight = Instance.new("PointLight")
    coreLight.Color, coreLight.Brightness, coreLight.Range = C(117, 235, 189), 1.5, 38
    coreLight.Parent = core
    for i = 1, 4 do
        local ring = labPart(structures, "ReactorRing", V(1, 17, 17), V(0, 2 + i * 3.5, -33), C(79, 111, 122), Enum.Material.Metal, true)
        ring.Shape = Enum.PartType.Cylinder; ring.CFrame = ring.CFrame * CFrame.Angles(0, 0, math.pi / 2)
    end
    for _, side in ipairs({-1, 1}) do
        local glass = labPart(structures, "TestCellGlass", V(0.4, 20, 29), V(side * 18, 10, -32), C(112, 191, 207), Enum.Material.Glass, true)
        glass.Transparency = 0.55
    end
    local cellDoor = labPart(structures, "TestCellDoor", V(36, 20, 0.5), V(0, 10, -17), C(117, 194, 207), Enum.Material.Glass, true)
    cellDoor.Transparency = 0.45
    for _, x in ipairs({-78, 78}) do
        for layer = 1, 7 do
            local diameter = 27 - math.sin(layer / 7 * math.pi) * 6
            local ring = labPart(structures, "CoolingTower", V(5.4, diameter, diameter), V(x, 2.7 + (layer - 1) * 5.2, -43), C(175, 184, 180), Enum.Material.Concrete, true)
            ring.Shape = Enum.PartType.Cylinder; ring.CFrame = ring.CFrame * CFrame.Angles(0, 0, math.pi / 2)
        end
        labPart(structures, "CoolingPipe", V(29, 3.5, 3.5), V(x / 1.3, 3, -43), C(96, 133, 148), Enum.Material.Metal, true)
        labPart(structures, "ServiceCabinet", V(11, 8, 7), V(x, 4, -3), C(116, 146, 157), Enum.Material.Metal, true)
    end
    for _, x in ipairs({-32, 32}) do
        for i = 1, 4 do
            local z = -49 + i * 15
            labPart(structures, "ResearchDesk", V(8, 3, 4), V(x, 1.7, z), C(80, 106, 121), Enum.Material.Metal, true)
            labPart(structures, "TerminalScreen", V(5, 2.8, 0.3), V(x, 4.6, z - 1.4), C(93, 177, 211), Enum.Material.Neon, true)
            labPart(structures, "SampleContainer", V(2, 3, 2), V(x + 3.2, 4.5, z + 0.5), C(151, 202, 192), Enum.Material.Glass, true).Transparency = 0.4
        end
    end
    labPart(protected, "ControlDesk", V(15, 3, 5), V(0, 1.7, 30), C(41, 70, 96), Enum.Material.Metal)
    local release = labPart(protected, "ReleaseButton", V(3, 1, 3), V(-3.6, 3.9, 30), C(234, 84, 68), Enum.Material.Neon)
    release.Shape = Enum.PartType.Ball; release:SetAttribute("LabAction", "release")
    local reset = labPart(protected, "RestoreButton", V(2.7, 0.5, 2.7), V(3.8, 3.7, 30), C(92, 166, 222), Enum.Material.Neon)
    reset:SetAttribute("LabAction", "restore")
    local instructions = labPart(protected, "ExperimentInstructions", V(24, 7, 0.4), V(0, 8, 26.5), C(17, 35, 54), Enum.Material.Metal)
    instructions.CanCollide = false
    labText(instructions, "ОБЪЕКТ-13 / ЛАБОРАТОРИЯ-АЭС", "КРАСНАЯ КНОПКА: СОЗДАТЬ МОНСТРА\nЗЕЛЁНЫЙ МАРШРУТ: ЭВАКУАЦИЯ В КОСМОС")
    for z = 36, 63, 7 do labPart(protected, "EscapeGuide", V(7, 0.08, 2), V(0, 0.15, z), C(103, 229, 176), Enum.Material.Neon) end
    for _, x in ipairs({-94, 94}) do
        for _, z in ipairs({-70, -20, 33, 77}) do
            labPart(protected, "FacilityLampPost", V(0.6, 14, 0.6), V(x, 7, z), C(100, 133, 151), Enum.Material.Metal)
            local bulb = labPart(protected, "FacilityLamp", V(2.5, 0.6, 2.5), V(x, 14, z), C(168, 213, 234), Enum.Material.Neon)
            local light = Instance.new("PointLight"); light.Color = bulb.Color; light.Range = 24; light.Brightness = 0.65; light.Parent = bulb
        end
    end
    local safe = Instance.new("SpawnLocation")
    safe.Name = "LabSpawn"; safe.Size = V(14, 0.5, 14); safe.Position = ORIGIN + offset + V(-88, 0.3, 77)
    safe.Anchored = true; safe.Neutral = true; safe.Duration = 6; safe.Color = C(76, 153, 207); safe.Material = Enum.Material.Neon; safe.Parent = protected
    local safeSign = labPart(protected, "SafeStation", V(17, 6, 0.5), V(-88, 5, 67), C(24, 56, 79), Enum.Material.Metal)
    safeSign.CanCollide = false
    labText(safeSign, "ЗАЩИЩЁННАЯ ЗОНА", "МОНСТР НЕ ВХОДИТ СЮДА\nКАПСУЛЫ СПРАВА / БЕЗ ТАЙМЕРА")
    for i = 1, CONFIG.lab.podCount do
        local x = -77 + (i - 1) * 22
        local pad = labPart(pads, "LaunchPad", V(13, 1, 18), V(x, 0.5, 77), C(66, 102, 126), Enum.Material.Metal)
        pad:SetAttribute("PadIndex", i)
        local pod = Instance.new("Model")
        pod.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
        pod.Name = "Capsule_" .. i; pod:SetAttribute("PadIndex", i); pod.Parent = capsules
        local base = V(x, 1.4, 77)
        local pivot = labPart(pod, "PodRoot", V(1, 1, 1), base, C(91, 153, 192))
        pivot.Transparency = 1; pivot.CanCollide = false; pivot.CanTouch = false; pivot.CanQuery = false
        pod.PrimaryPart = pivot
        labPart(pod, "PodFloor", V(7, 0.6, 8.2), base + V(0, 0.3, 0), C(94, 129, 153), Enum.Material.Metal)
        for _, side in ipairs({-1, 1}) do
            labPart(pod, "PodHull", V(0.5, 7, 8), base + V(side * 3.3, 3.7, 0), C(188, 210, 216), Enum.Material.Metal)
            labPart(pod, "PodFin", V(1.3, 4, 4), base + V(side * 4, 2.5, -1), C(65, 121, 164), Enum.Material.Metal)
        end
        labPart(pod, "PodBack", V(6.5, 7.2, 0.45), base + V(0, 3.8, -3.8), C(176, 200, 209), Enum.Material.Metal)
        labPart(pod, "PodRoof", V(7, 0.7, 8.2), base + V(0, 7.4, 0), C(77, 135, 174), Enum.Material.Metal)
        local canopy = labPart(pod, "Canopy", V(6, 6.7, 0.3), base + V(0, 3.8, 4), C(126, 204, 222), Enum.Material.Glass)
        canopy.Transparency = 0.75; canopy.CanCollide = false
        local engine = labPart(pod, "EngineGlow", V(3.5, 0.4, 3.5), base - V(0, 0.2, 0), C(94, 198, 244), Enum.Material.Neon)
        engine.CanCollide = false; engine:SetAttribute("PodEngine", true)
        local seat = Instance.new("Seat")
        seat.Name = "PilotSeat"; seat.Size = V(2.4, 0.5, 2.5); seat.CFrame = CFrame.new(ORIGIN + offset + base + V(0, 1.25, 0.6)) * CFrame.Angles(0, math.pi, 0)
        seat.Anchored = true; seat.Color = C(52, 87, 119); seat.Material = Enum.Material.Fabric; seat.Parent = pod
        local back = labPart(pod, "SeatBack", V(2.4, 2.8, 0.4), base + V(0, 2.6, -0.8), C(52, 87, 119), Enum.Material.Fabric)
        back.CanCollide = false
    end
end
assert(#maps:GetChildren() == #CONFIG.maps, "Map catalog is incomplete")
arena:Destroy()
arena = maps:FindFirstChild("home"):Clone()
arena.Name = "Arena"
arena.Parent = world
local permanentLaboratory = maps:FindFirstChild("laboratory"):Clone()
permanentLaboratory.Name = "Laboratory"
permanentLaboratory.Parent = world
world:SetAttribute("LabOrigin", permanentLaboratory:GetAttribute("LabOrigin"))

local lobby = Instance.new("Model")
lobby.Name = "Lobby"
lobby.Parent = world
part(lobby, "Platform", V(120, 2, 96), V(0, 36, 200), C(39, 54, 77), concrete)
part(lobby, "BlueEdge", V(120, 0.3, 1), V(0, 37.1, 152), C(64, 120, 255), Enum.Material.Neon)
for _, x in ipairs({-59, 59}) do
    local rail = part(lobby, "SafetyGlass", V(1, 18, 96), V(x, 46, 200), C(123, 164, 211), Enum.Material.Glass)
    rail.Transparency = 0.7
end
for _, z in ipairs({152, 248}) do
    local rail = part(lobby, "SafetyGlass", V(120, 18, 1), V(0, 46, z), C(123, 164, 211), Enum.Material.Glass)
    rail.Transparency = 0.7
end
local spawn = Instance.new("SpawnLocation")
spawn.Name = "LobbySpawn"
spawn.Size = V(8, 0.5, 8)
spawn.Position = ORIGIN + V(0, 37.25, 193)
spawn.Anchored = true
spawn.Neutral = true
spawn.Duration = 0
spawn.Material = Enum.Material.Neon
spawn.Color = C(61, 116, 255)
spawn.Parent = lobby
local sign = part(lobby, "WelcomeSign", V(75, 12, 0.8), V(0, 52, 247), C(12, 21, 37), Enum.Material.SmoothPlastic)
local surface = Instance.new("SurfaceGui")
surface.Face = Enum.NormalId.Front
surface.CanvasSize = Vector2.new(1000, 250)
surface.Parent = sign
local title = Instance.new("TextLabel")
title.Size = UDim2.fromScale(1, 0.6)
title.BackgroundTransparency = 1
title.Text = "ДОМ НА ГРАНИ " .. CONFIG.version
title.Font = Enum.Font.GothamBlack
title.TextSize = 66
title.TextColor3 = C(237, 242, 255)
title.Parent = surface
local note = title:Clone()
note.Position = UDim2.fromScale(0, 0.61)
note.Size = UDim2.fromScale(1, 0.3)
note.Text = #CONFIG.maps .. " КАРТ  /  " .. CONFIG.hazardCount .. " БЕДСТВИЙ  /  ЛЕЧЕБНЫЕ МАЯКИ  /  E: ВЗАИМОДЕЙСТВИЕ"
note.Font = Enum.Font.GothamMedium
note.TextSize = 22
note.TextColor3 = C(130, 171, 255)
note.Parent = surface
for i = 1, 3 do
    local terminal = part(lobby, "VoteTerminal" .. i, V(9, 3, 6), V((i - 2) * 28, 38.5, 166), C(51, 98, 184), Enum.Material.Metal)
    terminal:SetAttribute("VoteSlot", i)
end
for i, item in ipairs(CONFIG.shop) do
    local terminal = part(lobby, "Shop_" .. item.id, V(8, 2.5, 6), V(-36 + ((i - 1) % 4) * 24, 38.25, 208 + math.floor((i - 1) / 4) * 15), C(55, 79, 112), Enum.Material.Metal)
    terminal:SetAttribute("ShopId", item.id)
end
local afk = part(lobby, "AFKTerminal", V(7, 2, 7), V(-51, 38, 192), C(104, 109, 136), Enum.Material.Metal)
afk:SetAttribute("AFKTerminal", true)
for i = 1, 8 do
    local p = part(lobby, "ObbyCheckpoint", V(4.5, 1, 4.5), V(i % 2 == 0 and 53 or 47, 38 + ((i - 1) % 4) * 1.5, 170 + i * 7), i == 8 and C(85, 204, 158) or C(72, 129, 231), Enum.Material.Neon)
    p:SetAttribute("ObbyIndex", i)
end
local runtime = Instance.new("Script")
runtime.Name = "BlueHouse20_Staging_" .. math.floor(os.clock() * 1000000)
runtime:SetAttribute(OWNER, true)
runtime.Enabled = false
runtime.RunContext = Enum.RunContext.Server
runtime.Parent = SSS
local client = Instance.new("LocalScript")
client.Name = "BlueHouse20Client_Staging_" .. math.floor(os.clock() * 1000000)
client:SetAttribute(OWNER, true)
client.Enabled = false
client.Parent = StarterScripts
-- Large sources use the editor API instead of the limited Source setter.
local function writeSource(target, source)
    if #source < 199000 then
        target.Source = source
    else
        local editor = game:GetService("ScriptEditorService")
        editor:UpdateSourceAsync(target, function() return source end)
        assert(editor:GetEditorSource(target) == source, "Script source verification failed")
    end
    assert(target.Source == source, "Stored script source does not match the installer")
end
local written, writeError = pcall(function()
    writeSource(runtime, RUNTIME)
    writeSource(client, CLIENT)
end)
if not written then
    runtime:Destroy()
    client:Destroy()
    world:Destroy()
    maps:Destroy()
    error("Установка остановлена, старая версия не изменена. Обнови Studio и попробуй снова: " .. tostring(writeError))
end
-- Commit only after the entire replacement has been built successfully.
if oldScript then oldScript:Destroy() end
if oldClient then oldClient:Destroy() end
if oldWorld then oldWorld:Destroy() end
if oldTemplate then oldTemplate:Destroy() end
if oldMaps then oldMaps:Destroy() end
world.Parent = workspace
maps.Parent = Storage
runtime.Name = "BlueHouse20Game"
runtime.Parent = SSS
runtime.Enabled = true
client.Name = "BlueHouse20Client"
client.Enabled = true
pcall(function()
    game:GetService("Selection"):Set({world})
    local focus = world:GetAttribute("LabOrigin") or ORIGIN
    workspace.CurrentCamera.CFrame = CFrame.lookAt(focus + V(125, 95, 145), focus + V(0, 12, 0))
    game:GetService("ChangeHistoryService"):SetWaypoint("Installed BlueHouse20")
end)
print("ДОМ НА ГРАНИ " .. CONFIG.version .. " установлен: " .. #CONFIG.maps .. " карт, " .. CONFIG.hazardCount .. " бедствий. Нажми Play. Сохранения Studio по умолчанию отключены.")
