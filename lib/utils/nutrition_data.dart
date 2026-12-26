// Nutrition data for the BeTaller app — 11-language support.
// en, tr, de, fr, es, pt, it, hi, nl, pl, sv
// The other languages read the English text through veriCevir.

import '../gokyuzu/dil/ceviri.dart';

List<String> _own(Map<String, List<String>> table, String lang) =>
    table[lang] ?? [for (final s in table['en']!) veriCevir(lang, s)];

// ══════════════════════════════════════════════════════════════════════
// A) Growth-Critical Nutrients
// ══════════════════════════════════════════════════════════════════════

List<Map<String, dynamic>> getGrowthNutrients(String languageCode) {
  final names = _own(_nutrientNames, languageCode);
  final roles = _own(_nutrientRoles, languageCode);
  return List.generate(_nutrientIds.length, (i) => {
    'id': _nutrientIds[i],
    'name': names[i],
    'icon': _nutrientIcons[i],
    'role': roles[i],
    'dailyNeedByAge': _nutrientDailyNeeds[i],
    'topFoods': getTopFoodsForNutrient(i, languageCode),
  });
}

const _nutrientIds = [
  'nutrient_calcium', 'nutrient_protein', 'nutrient_zinc',
  'nutrient_vitamin_d', 'nutrient_vitamin_a', 'nutrient_iron',
  'nutrient_phosphorus', 'nutrient_magnesium', 'nutrient_l_arginine',
];

const _nutrientIcons = ['🦴', '🥩', '⚡', '☀️', '🥕', '🩸', '🔬', '🌿', '💪'];

const _nutrientDailyNeeds = [
  {'6-8': '1,000 mg', '9-13': '1,300 mg', '14-18': '1,300 mg', '19-25': '1,000 mg'},
  {'6-8': '20 g',     '9-13': '35-45 g',  '14-18': '50-65 g',  '19-25': '55-70 g'},
  {'6-8': '5 mg',     '9-13': '8 mg',     '14-18': '11 mg',    '19-25': '11 mg'},
  {'6-8': '600 IU',   '9-13': '1,000 IU', '14-18': '2,000 IU', '19-25': '3,000 IU'},
  {'6-8': '400 mcg RAE', '9-13': '600 mcg RAE', '14-18': '700-900 mcg RAE', '19-25': '700-900 mcg RAE'},
  {'6-8': '10 mg',    '9-13': '8 mg',     '14-18': '11-15 mg', '19-25': '8-18 mg'},
  {'6-8': '500 mg',   '9-13': '1,250 mg', '14-18': '1,250 mg', '19-25': '700 mg'},
  {'6-8': '130 mg',   '9-13': '240 mg',   '14-18': '360-410 mg','19-25': '310-400 mg'},
  {'6-8': '2-3 g',    '9-13': '3-4 g',    '14-18': '4-5 g',    '19-25': '4-6 g'},
];

// Top food sources per nutrient — amounts are universal, names are localized via _topFoodNames
const _topFoodAmounts = [
  // Calcium
  ['300 mg', '275 mg', '200 mg', '325 mg', '350 mg'],
  // Protein
  ['31 g', '12 g', '17 g', '18 g', '25 g'],
  // Zinc
  ['32 mg', '5.5 mg', '2.5 mg', '2.5 mg', '1.6 mg'],
  // Vitamin D
  ['570 IU', '120 IU', '44 IU', '80 IU', '~1,000 IU'],
  // Vitamin A
  ['1,100 mcg RAE', '509 mcg RAE', '472 mcg RAE', '6,582 mcg RAE', '187 mcg RAE'],
  // Iron
  ['2.6 mg', '3.2 mg', '6.6 mg', '8.0 mg', '3.4 mg'],
  // Phosphorus
  ['228 mg', '252 mg', '356 mg', '247 mg', '206 mg'],
  // Magnesium
  ['156 mg', '80 mg', '78 mg', '65 mg', '32 mg'],
  // L-Arginine
  ['1.6 g', '1.4 g', '2.5 g', '1.4 g', '1.0 g'],
];

const _topFoodNames = <String, List<List<String>>>{
  'en': [
    ['Milk (1 cup / 240 ml)', 'Yogurt (1 cup / 245 g)', 'Cheddar cheese (30 g)', 'Sardines with bones (85 g)', 'Fortified orange juice (1 cup)'],
    ['Chicken breast (100 g)', 'Eggs (2 large)', 'Greek yogurt (170 g)', 'Lentils, cooked (1 cup)', 'Salmon fillet (100 g)'],
    ['Oysters (6 medium)', 'Beef steak (100 g)', 'Pumpkin seeds (30 g)', 'Chickpeas, cooked (1 cup)', 'Cashews (30 g)'],
    ['Salmon (100 g)', 'Fortified milk (1 cup)', 'Egg yolk (1 large)', 'Fortified cereal (1 serving)', 'Sunlight (15 min, midday)'],
    ['Sweet potato (1 medium)', 'Carrots (1 medium)', 'Spinach, cooked (1/2 cup)', 'Beef liver (85 g)', 'Red bell pepper (1 medium)'],
    ['Beef steak (100 g)', 'Spinach, cooked (1/2 cup)', 'Lentils, cooked (1 cup)', 'Fortified cereal (1 serving)', 'Dark chocolate (30 g)'],
    ['Chicken breast (100 g)', 'Salmon (100 g)', 'Lentils, cooked (1 cup)', 'Milk (1 cup)', 'Sunflower seeds (30 g)'],
    ['Pumpkin seeds (30 g)', 'Almonds (30 g)', 'Spinach, cooked (1/2 cup)', 'Dark chocolate (30 g)', 'Banana (1 medium)'],
    ['Turkey breast (100 g)', 'Pumpkin seeds (30 g)', 'Soybeans, cooked (1 cup)', 'Chicken breast (100 g)', 'Peanuts (30 g)'],
  ],
  'tr': [
    ['Süt (1 su bardağı / 240 ml)', 'Yoğurt (1 su bardağı / 245 g)', 'Cheddar peyniri (30 g)', 'Kemikli sardalye (85 g)', 'Zenginleştirilmiş portakal suyu (1 bardak)'],
    ['Tavuk göğsü (100 g)', 'Yumurta (2 büyük)', 'Yunan yoğurdu (170 g)', 'Mercimek, pişmiş (1 bardak)', 'Somon fileto (100 g)'],
    ['İstiridye (6 orta boy)', 'Biftek (100 g)', 'Kabak çekirdeği (30 g)', 'Nohut, pişmiş (1 bardak)', 'Kaju (30 g)'],
    ['Somon (100 g)', 'Zenginleştirilmiş süt (1 bardak)', 'Yumurta sarısı (1 büyük)', 'Zenginleştirilmiş tahıl (1 porsiyon)', 'Güneş ışığı (15 dk, öğlen)'],
    ['Tatlı patates (1 orta boy)', 'Havuç (1 orta boy)', 'Ispanak, pişmiş (1/2 bardak)', 'Dana ciğeri (85 g)', 'Kırmızı biber (1 orta boy)'],
    ['Biftek (100 g)', 'Ispanak, pişmiş (1/2 bardak)', 'Mercimek, pişmiş (1 bardak)', 'Zenginleştirilmiş tahıl (1 porsiyon)', 'Bitter çikolata (30 g)'],
    ['Tavuk göğsü (100 g)', 'Somon (100 g)', 'Mercimek, pişmiş (1 bardak)', 'Süt (1 bardak)', 'Ayçiçek çekirdeği (30 g)'],
    ['Kabak çekirdeği (30 g)', 'Badem (30 g)', 'Ispanak, pişmiş (1/2 bardak)', 'Bitter çikolata (30 g)', 'Muz (1 orta boy)'],
    ['Hindi göğsü (100 g)', 'Kabak çekirdeği (30 g)', 'Soya fasulyesi, pişmiş (1 bardak)', 'Tavuk göğsü (100 g)', 'Yer fıstığı (30 g)'],
  ],
  'de': [
    ['Milch (1 Tasse / 240 ml)', 'Joghurt (1 Tasse / 245 g)', 'Cheddar-Käse (30 g)', 'Sardinen mit Knochen (85 g)', 'Angereicherter Orangensaft (1 Tasse)'],
    ['Hähnchenbrust (100 g)', 'Eier (2 groß)', 'Griechischer Joghurt (170 g)', 'Linsen, gekocht (1 Tasse)', 'Lachsfilet (100 g)'],
    ['Austern (6 mittelgroß)', 'Rindersteak (100 g)', 'Kürbiskerne (30 g)', 'Kichererbsen, gekocht (1 Tasse)', 'Cashews (30 g)'],
    ['Lachs (100 g)', 'Angereicherte Milch (1 Tasse)', 'Eigelb (1 groß)', 'Angereichertes Müsli (1 Portion)', 'Sonnenlicht (15 Min, mittags)'],
    ['Süßkartoffel (1 mittelgroß)', 'Karotten (1 mittelgroß)', 'Spinat, gekocht (1/2 Tasse)', 'Rinderleber (85 g)', 'Rote Paprika (1 mittelgroß)'],
    ['Rindersteak (100 g)', 'Spinat, gekocht (1/2 Tasse)', 'Linsen, gekocht (1 Tasse)', 'Angereichertes Müsli (1 Portion)', 'Dunkle Schokolade (30 g)'],
    ['Hähnchenbrust (100 g)', 'Lachs (100 g)', 'Linsen, gekocht (1 Tasse)', 'Milch (1 Tasse)', 'Sonnenblumenkerne (30 g)'],
    ['Kürbiskerne (30 g)', 'Mandeln (30 g)', 'Spinat, gekocht (1/2 Tasse)', 'Dunkle Schokolade (30 g)', 'Banane (1 mittelgroß)'],
    ['Putenbrust (100 g)', 'Kürbiskerne (30 g)', 'Sojabohnen, gekocht (1 Tasse)', 'Hähnchenbrust (100 g)', 'Erdnüsse (30 g)'],
  ],
  'fr': [
    ['Lait (1 tasse / 240 ml)', 'Yaourt (1 tasse / 245 g)', 'Cheddar (30 g)', 'Sardines avec os (85 g)', 'Jus d\'orange enrichi (1 tasse)'],
    ['Blanc de poulet (100 g)', 'Œufs (2 gros)', 'Yaourt grec (170 g)', 'Lentilles, cuites (1 tasse)', 'Filet de saumon (100 g)'],
    ['Huîtres (6 moyennes)', 'Steak de bœuf (100 g)', 'Graines de courge (30 g)', 'Pois chiches, cuits (1 tasse)', 'Noix de cajou (30 g)'],
    ['Saumon (100 g)', 'Lait enrichi (1 tasse)', 'Jaune d\'œuf (1 gros)', 'Céréales enrichies (1 portion)', 'Soleil (15 min, midi)'],
    ['Patate douce (1 moyenne)', 'Carottes (1 moyenne)', 'Épinards, cuits (1/2 tasse)', 'Foie de bœuf (85 g)', 'Poivron rouge (1 moyen)'],
    ['Steak de bœuf (100 g)', 'Épinards, cuits (1/2 tasse)', 'Lentilles, cuites (1 tasse)', 'Céréales enrichies (1 portion)', 'Chocolat noir (30 g)'],
    ['Blanc de poulet (100 g)', 'Saumon (100 g)', 'Lentilles, cuites (1 tasse)', 'Lait (1 tasse)', 'Graines de tournesol (30 g)'],
    ['Graines de courge (30 g)', 'Amandes (30 g)', 'Épinards, cuits (1/2 tasse)', 'Chocolat noir (30 g)', 'Banane (1 moyenne)'],
    ['Blanc de dinde (100 g)', 'Graines de courge (30 g)', 'Soja, cuit (1 tasse)', 'Blanc de poulet (100 g)', 'Cacahuètes (30 g)'],
  ],
  'es': [
    ['Leche (1 taza / 240 ml)', 'Yogur (1 taza / 245 g)', 'Queso cheddar (30 g)', 'Sardinas con huesos (85 g)', 'Jugo de naranja enriquecido (1 taza)'],
    ['Pechuga de pollo (100 g)', 'Huevos (2 grandes)', 'Yogur griego (170 g)', 'Lentejas, cocidas (1 taza)', 'Filete de salmón (100 g)'],
    ['Ostras (6 medianas)', 'Bistec de res (100 g)', 'Semillas de calabaza (30 g)', 'Garbanzos, cocidos (1 taza)', 'Anacardos (30 g)'],
    ['Salmón (100 g)', 'Leche enriquecida (1 taza)', 'Yema de huevo (1 grande)', 'Cereal enriquecido (1 porción)', 'Sol (15 min, mediodía)'],
    ['Camote (1 mediano)', 'Zanahorias (1 mediana)', 'Espinacas, cocidas (1/2 taza)', 'Hígado de res (85 g)', 'Pimiento rojo (1 mediano)'],
    ['Bistec de res (100 g)', 'Espinacas, cocidas (1/2 taza)', 'Lentejas, cocidas (1 taza)', 'Cereal enriquecido (1 porción)', 'Chocolate negro (30 g)'],
    ['Pechuga de pollo (100 g)', 'Salmón (100 g)', 'Lentejas, cocidas (1 taza)', 'Leche (1 taza)', 'Semillas de girasol (30 g)'],
    ['Semillas de calabaza (30 g)', 'Almendras (30 g)', 'Espinacas, cocidas (1/2 taza)', 'Chocolate negro (30 g)', 'Plátano (1 mediano)'],
    ['Pechuga de pavo (100 g)', 'Semillas de calabaza (30 g)', 'Soja, cocida (1 taza)', 'Pechuga de pollo (100 g)', 'Maníes (30 g)'],
  ],
  'pt': [
    ['Leite (1 xícara / 240 ml)', 'Iogurte (1 xícara / 245 g)', 'Queijo cheddar (30 g)', 'Sardinhas com ossos (85 g)', 'Suco de laranja enriquecido (1 xícara)'],
    ['Peito de frango (100 g)', 'Ovos (2 grandes)', 'Iogurte grego (170 g)', 'Lentilhas, cozidas (1 xícara)', 'Filé de salmão (100 g)'],
    ['Ostras (6 médias)', 'Bife de vaca (100 g)', 'Sementes de abóbora (30 g)', 'Grão-de-bico, cozido (1 xícara)', 'Castanha de caju (30 g)'],
    ['Salmão (100 g)', 'Leite enriquecido (1 xícara)', 'Gema de ovo (1 grande)', 'Cereal enriquecido (1 porção)', 'Sol (15 min, meio-dia)'],
    ['Batata-doce (1 média)', 'Cenouras (1 média)', 'Espinafre, cozido (1/2 xícara)', 'Fígado de vaca (85 g)', 'Pimentão vermelho (1 médio)'],
    ['Bife de vaca (100 g)', 'Espinafre, cozido (1/2 xícara)', 'Lentilhas, cozidas (1 xícara)', 'Cereal enriquecido (1 porção)', 'Chocolate amargo (30 g)'],
    ['Peito de frango (100 g)', 'Salmão (100 g)', 'Lentilhas, cozidas (1 xícara)', 'Leite (1 xícara)', 'Sementes de girassol (30 g)'],
    ['Sementes de abóbora (30 g)', 'Amêndoas (30 g)', 'Espinafre, cozido (1/2 xícara)', 'Chocolate amargo (30 g)', 'Banana (1 média)'],
    ['Peito de peru (100 g)', 'Sementes de abóbora (30 g)', 'Soja, cozida (1 xícara)', 'Peito de frango (100 g)', 'Amendoins (30 g)'],
  ],
  'it': [
    ['Latte (1 tazza / 240 ml)', 'Yogurt (1 tazza / 245 g)', 'Formaggio cheddar (30 g)', 'Sardine con le lische (85 g)', 'Succo d\'arancia arricchito (1 tazza)'],
    ['Petto di pollo (100 g)', 'Uova (2 grandi)', 'Yogurt greco (170 g)', 'Lenticchie, cotte (1 tazza)', 'Filetto di salmone (100 g)'],
    ['Ostriche (6 medie)', 'Bistecca di manzo (100 g)', 'Semi di zucca (30 g)', 'Ceci, cotti (1 tazza)', 'Anacardi (30 g)'],
    ['Salmone (100 g)', 'Latte arricchito (1 tazza)', 'Tuorlo d\'uovo (1 grande)', 'Cereali arricchiti (1 porzione)', 'Sole (15 min, mezzogiorno)'],
    ['Patata dolce (1 media)', 'Carote (1 media)', 'Spinaci, cotti (1/2 tazza)', 'Fegato di manzo (85 g)', 'Peperone rosso (1 medio)'],
    ['Bistecca di manzo (100 g)', 'Spinaci, cotti (1/2 tazza)', 'Lenticchie, cotte (1 tazza)', 'Cereali arricchiti (1 porzione)', 'Cioccolato fondente (30 g)'],
    ['Petto di pollo (100 g)', 'Salmone (100 g)', 'Lenticchie, cotte (1 tazza)', 'Latte (1 tazza)', 'Semi di girasole (30 g)'],
    ['Semi di zucca (30 g)', 'Mandorle (30 g)', 'Spinaci, cotti (1/2 tazza)', 'Cioccolato fondente (30 g)', 'Banana (1 media)'],
    ['Petto di tacchino (100 g)', 'Semi di zucca (30 g)', 'Soia, cotta (1 tazza)', 'Petto di pollo (100 g)', 'Arachidi (30 g)'],
  ],
  'hi': [
    ['दूध (1 कप / 240 मि.ली.)', 'दही (1 कप / 245 ग्रा.)', 'चेडर पनीर (30 ग्रा.)', 'हड्डी सहित सार्डिन (85 ग्रा.)', 'फोर्टिफाइड संतरे का रस (1 कप)'],
    ['चिकन ब्रेस्ट (100 ग्रा.)', 'अंडे (2 बड़े)', 'ग्रीक योगर्ट (170 ग्रा.)', 'दाल, पकी (1 कप)', 'सामन फिलेट (100 ग्रा.)'],
    ['सीप (6 मध्यम)', 'बीफ स्टेक (100 ग्रा.)', 'कद्दू के बीज (30 ग्रा.)', 'छोले, पके (1 कप)', 'काजू (30 ग्रा.)'],
    ['सामन (100 ग्रा.)', 'फोर्टिफाइड दूध (1 कप)', 'अंडे की जर्दी (1 बड़ी)', 'फोर्टिफाइड अनाज (1 सर्विंग)', 'धूप (15 मिनट, दोपहर)'],
    ['शकरकंद (1 मध्यम)', 'गाजर (1 मध्यम)', 'पालक, पकी (1/2 कप)', 'बीफ लिवर (85 ग्रा.)', 'लाल शिमला मिर्च (1 मध्यम)'],
    ['बीफ स्टेक (100 ग्रा.)', 'पालक, पकी (1/2 कप)', 'दाल, पकी (1 कप)', 'फोर्टिफाइड अनाज (1 सर्विंग)', 'डार्क चॉकलेट (30 ग्रा.)'],
    ['चिकन ब्रेस्ट (100 ग्रा.)', 'सामन (100 ग्रा.)', 'दाल, पकी (1 कप)', 'दूध (1 कप)', 'सूरजमुखी के बीज (30 ग्रा.)'],
    ['कद्दू के बीज (30 ग्रा.)', 'बादाम (30 ग्रा.)', 'पालक, पकी (1/2 कप)', 'डार्क चॉकलेट (30 ग्रा.)', 'केला (1 मध्यम)'],
    ['टर्की ब्रेस्ट (100 ग्रा.)', 'कद्दू के बीज (30 ग्रा.)', 'सोयाबीन, पकी (1 कप)', 'चिकन ब्रेस्ट (100 ग्रा.)', 'मूंगफली (30 ग्रा.)'],
  ],
  'nl': [
    ['Melk (1 glas / 240 ml)', 'Yoghurt (1 kom / 245 g)', 'Cheddar (30 g)', 'Sardines met graat (85 g)', 'Verrijkt sinaasappelsap (1 glas)'],
    ['Kipfilet (100 g)', 'Eieren (2 grote)', 'Griekse yoghurt (170 g)', 'Linzen, gekookt (1 kopje)', 'Zalmfilet (100 g)'],
    ['Oesters (6 middelgrote)', 'Biefstuk (100 g)', 'Pompoenpitten (30 g)', 'Kikkererwten, gekookt (1 kopje)', 'Cashewnoten (30 g)'],
    ['Zalm (100 g)', 'Verrijkte melk (1 glas)', 'Eigeel (1 groot ei)', 'Verrijkte ontbijtgranen (1 portie)', 'Zonlicht (15 min, rond het middaguur)'],
    ['Zoete aardappel (1 middelgrote)', 'Wortel (1 middelgrote)', 'Spinazie, gekookt (1/2 kopje)', 'Runderlever (85 g)', 'Rode paprika (1 middelgrote)'],
    ['Biefstuk (100 g)', 'Spinazie, gekookt (1/2 kopje)', 'Linzen, gekookt (1 kopje)', 'Verrijkte ontbijtgranen (1 portie)', 'Pure chocolade (30 g)'],
    ['Kipfilet (100 g)', 'Zalm (100 g)', 'Linzen, gekookt (1 kopje)', 'Melk (1 glas)', 'Zonnebloempitten (30 g)'],
    ['Pompoenpitten (30 g)', 'Amandelen (30 g)', 'Spinazie, gekookt (1/2 kopje)', 'Pure chocolade (30 g)', 'Banaan (1 middelgrote)'],
    ['Kalkoenfilet (100 g)', 'Pompoenpitten (30 g)', 'Sojabonen, gekookt (1 kopje)', 'Kipfilet (100 g)', 'Pinda\'s (30 g)'],
  ],
  'pl': [
    ['Mleko (1 szklanka / 240 ml)', 'Jogurt (1 szklanka / 245 g)', 'Ser cheddar (30 g)', 'Sardynki z ośćmi (85 g)', 'Wzbogacany sok pomarańczowy (1 szklanka)'],
    ['Pierś z kurczaka (100 g)', 'Jajka (2 duże)', 'Jogurt grecki (170 g)', 'Soczewica, gotowana (1 szklanka)', 'Filet z łososia (100 g)'],
    ['Ostrygi (6 średnich)', 'Stek wołowy (100 g)', 'Pestki dyni (30 g)', 'Ciecierzyca, gotowana (1 szklanka)', 'Orzechy nerkowca (30 g)'],
    ['Łosoś (100 g)', 'Wzbogacane mleko (1 szklanka)', 'Żółtko (z 1 dużego jajka)', 'Wzbogacane płatki śniadaniowe (1 porcja)', 'Słońce (15 min, w południe)'],
    ['Batat (1 średni)', 'Marchewka (1 średnia)', 'Szpinak, gotowany (1/2 szklanki)', 'Wątróbka wołowa (85 g)', 'Czerwona papryka (1 średnia)'],
    ['Stek wołowy (100 g)', 'Szpinak, gotowany (1/2 szklanki)', 'Soczewica, gotowana (1 szklanka)', 'Wzbogacane płatki śniadaniowe (1 porcja)', 'Gorzka czekolada (30 g)'],
    ['Pierś z kurczaka (100 g)', 'Łosoś (100 g)', 'Soczewica, gotowana (1 szklanka)', 'Mleko (1 szklanka)', 'Pestki słonecznika (30 g)'],
    ['Pestki dyni (30 g)', 'Migdały (30 g)', 'Szpinak, gotowany (1/2 szklanki)', 'Gorzka czekolada (30 g)', 'Banan (1 średni)'],
    ['Pierś z indyka (100 g)', 'Pestki dyni (30 g)', 'Soja, gotowana (1 szklanka)', 'Pierś z kurczaka (100 g)', 'Orzeszki ziemne (30 g)'],
  ],
  'sv': [
    ['Mjölk (1 glas / 240 ml)', 'Yoghurt (2,4 dl / 245 g)', 'Cheddarost (30 g)', 'Sardiner med ben (85 g)', 'Berikad apelsinjuice (1 glas)'],
    ['Kycklingbröst (100 g)', 'Ägg (2 stora)', 'Grekisk yoghurt (170 g)', 'Linser, kokta (2,4 dl)', 'Laxfilé (100 g)'],
    ['Ostron (6 medelstora)', 'Nötbiff (100 g)', 'Pumpafrön (30 g)', 'Kikärtor, kokta (2,4 dl)', 'Cashewnötter (30 g)'],
    ['Lax (100 g)', 'Berikad mjölk (1 glas)', 'Äggula (1 stor)', 'Berikade frukostflingor (1 portion)', 'Solljus (15 min, mitt på dagen)'],
    ['Sötpotatis (1 medelstor)', 'Morot (1 medelstor)', 'Spenat, kokt (1,2 dl)', 'Oxlever (85 g)', 'Röd paprika (1 medelstor)'],
    ['Nötbiff (100 g)', 'Spenat, kokt (1,2 dl)', 'Linser, kokta (2,4 dl)', 'Berikade frukostflingor (1 portion)', 'Mörk choklad (30 g)'],
    ['Kycklingbröst (100 g)', 'Lax (100 g)', 'Linser, kokta (2,4 dl)', 'Mjölk (1 glas)', 'Solrosfrön (30 g)'],
    ['Pumpafrön (30 g)', 'Mandlar (30 g)', 'Spenat, kokt (1,2 dl)', 'Mörk choklad (30 g)', 'Banan (1 medelstor)'],
    ['Kalkonbröst (100 g)', 'Pumpafrön (30 g)', 'Sojabönor, kokta (2,4 dl)', 'Kycklingbröst (100 g)', 'Jordnötter (30 g)'],
  ],
};

/// Returns top food sources for a nutrient at [nutrientIndex] in the given language.
List<Map<String, dynamic>> getTopFoodsForNutrient(int nutrientIndex, String languageCode) {
  final own = _topFoodNames[languageCode];
  final names = own != null
      ? own[nutrientIndex]
      : [
          for (final s in _topFoodNames['en']![nutrientIndex])
            veriCevir(languageCode, s),
        ];
  final amounts = _topFoodAmounts[nutrientIndex];
  return List.generate(names.length, (i) => {'name': names[i], 'amount': amounts[i]});
}

const _nutrientNames = {
  'en': ['Calcium', 'Protein', 'Zinc', 'Vitamin D', 'Vitamin A', 'Iron', 'Phosphorus', 'Magnesium', 'L-Arginine'],
  'tr': ['Kalsiyum', 'Protein', 'Çinko', 'D Vitamini', 'A Vitamini', 'Demir', 'Fosfor', 'Magnezyum', 'L-Arjinin'],
  'de': ['Kalzium', 'Protein', 'Zink', 'Vitamin D', 'Vitamin A', 'Eisen', 'Phosphor', 'Magnesium', 'L-Arginin'],
  'fr': ['Calcium', 'Protéines', 'Zinc', 'Vitamine D', 'Vitamine A', 'Fer', 'Phosphore', 'Magnésium', 'L-Arginine'],
  'es': ['Calcio', 'Proteínas', 'Zinc', 'Vitamina D', 'Vitamina A', 'Hierro', 'Fósforo', 'Magnesio', 'L-Arginina'],
  'pt': ['Cálcio', 'Proteína', 'Zinco', 'Vitamina D', 'Vitamina A', 'Ferro', 'Fósforo', 'Magnésio', 'L-Arginina'],
  'it': ['Calcio', 'Proteina', 'Zinco', 'Vitamina D', 'Vitamina A', 'Ferro', 'Fosforo', 'Magnesio', 'L-Arginina'],
  'hi': ['कैल्शियम', 'प्रोटीन', 'जिंक', 'विटामिन D', 'विटामिन A', 'आयरन', 'फास्फोरस', 'मैग्नीशियम', 'L-आर्जिनिन'],
  'nl': ['Calcium', 'Eiwit', 'Zink', 'Vitamine D', 'Vitamine A', 'IJzer', 'Fosfor', 'Magnesium', 'L-arginine'],
  'pl': ['Wapń', 'Białko', 'Cynk', 'Witamina D', 'Witamina A', 'Żelazo', 'Fosfor', 'Magnez', 'L-arginina'],
  'sv': ['Kalcium', 'Protein', 'Zink', 'D-vitamin', 'A-vitamin', 'Järn', 'Fosfor', 'Magnesium', 'L-arginin'],
};

const _nutrientRoles = {
  'en': [
    'Calcium is the primary structural mineral in bones and teeth. About 99% of your body\'s calcium is stored in your skeleton. During growth spurts, your bones need large amounts of calcium to build new bone tissue. Insufficient calcium forces the body to pull from existing bone, weakening your skeleton.',
    'Protein supplies the amino acids that build and repair every tissue in your body — bones, muscles, cartilage, and skin. During adolescence, protein needs increase significantly to support rapid growth. Amino acids like arginine and lysine also directly stimulate growth hormone release.',
    'Zinc is essential for cell division, DNA synthesis, and immune function — all critical during growth. Zinc deficiency is one of the most common causes of growth retardation worldwide. It also plays a role in growth hormone signaling and bone mineralization.',
    'Vitamin D is critical for calcium absorption — without it, your body absorbs only 10-15% of dietary calcium (vs. 30-40% with adequate vitamin D). It also directly influences growth plate chondrocyte activity and bone mineralization. Many teens are deficient, especially those who spend most of their time indoors.',
    'Vitamin A plays a key role in bone remodeling — the process where old bone is broken down and replaced with new, stronger tissue. It is also essential for growth plate function and cell differentiation. Both deficiency and excess can impair growth, so balance is important.',
    'Iron carries oxygen in your blood to every cell in your body, including growing bone and muscle tissue. During puberty, iron needs increase sharply — especially for girls after the onset of menstruation. Iron deficiency anemia is linked to stunted growth and delayed development.',
    'Phosphorus is the second most abundant mineral in your body after calcium, and about 85% of it is in your bones and teeth. It works together with calcium to form hydroxyapatite, the mineral crystal that gives bones their hardness and strength. It is also essential for energy production (ATP) in growing cells.',
    'Magnesium is involved in over 300 enzymatic reactions, including bone formation and calcium metabolism. It helps convert vitamin D into its active form, which is needed for calcium absorption. Magnesium deficiency can impair bone growth and reduce bone density. It also supports muscle relaxation and sleep quality.',
    'L-Arginine is an amino acid that directly stimulates the release of growth hormone from the pituitary gland. It is also a precursor to nitric oxide, which improves blood flow to growing tissues. Studies show that arginine supplementation can increase HGH secretion, especially when combined with exercise.',
  ],
  'tr': [
    'Kalsiyum, kemik ve dişlerin birincil yapısal mineralidir. Vücudunuzdaki kalsiyumun yaklaşık %99\'u iskelet sisteminizde depolanır. Büyüme dönemlerinde kemikleriniz yeni kemik dokusu oluşturmak için büyük miktarda kalsiyuma ihtiyaç duyar. Yetersiz kalsiyum, vücudu mevcut kemiklerden kalsiyum çekmeye zorlayarak iskelet sisteminizi zayıflatır.',
    'Protein, vücudunuzdaki kemik, kas, kıkırdak ve deri dahil her dokuyu oluşturan ve onaran amino asitleri sağlar. Ergenlik döneminde protein ihtiyacı hızlı büyümeyi desteklemek için önemli ölçüde artar. Arjinin ve lizin gibi amino asitler büyüme hormonu salgılanmasını da doğrudan uyarır.',
    'Çinko, büyüme sırasında kritik öneme sahip hücre bölünmesi, DNA sentezi ve bağışıklık fonksiyonu için gereklidir. Çinko eksikliği, dünya genelinde büyüme geriliğinin en yaygın nedenlerinden biridir. Aynı zamanda büyüme hormonu sinyalleşmesi ve kemik mineralizasyonunda da rol oynar.',
    'D Vitamini, kalsiyum emilimi için kritik öneme sahiptir — yetersiz D Vitamini ile vücudunuz besinsel kalsiyumun yalnızca %10-15\'ini emer (yeterli D Vitamini ile %30-40). Ayrıca büyüme plakası kıkırdak hücresi aktivitesini ve kemik mineralizasyonunu doğrudan etkiler. Zamanlarının çoğunu kapalı mekânlarda geçiren pek çok genç yetersiz D Vitaminine sahiptir.',
    'A Vitamini, eski kemiğin parçalanarak yeni, daha güçlü dokuyla değiştirildiği kemik yeniden yapılanmasında önemli rol oynar. Aynı zamanda büyüme plakası fonksiyonu ve hücre farklılaşması için de gereklidir. Hem eksiklik hem de fazlalık büyümeyi olumsuz etkileyebilir; bu nedenle denge önemlidir.',
    'Demir, kandaki oksijeni büyüyen kemik ve kas dokusu dahil vücudunuzdaki her hücreye taşır. Ergenlik döneminde, özellikle kızlarda adet başlangıcından sonra demir ihtiyacı önemli ölçüde artar. Demir eksikliği anemisi, büyüme geriliği ve gelişimsel gecikme ile bağlantılıdır.',
    'Fosfor, vücudunuzdaki kalsiyumdan sonra ikinci en bol mineraldir ve yaklaşık %85\'i kemik ve dişlerde bulunur. Kemiklere sertlik ve dayanıklılık kazandıran mineral kristali olan hidroksiapatit oluşumunda kalsiyumla birlikte çalışır. Aynı zamanda büyüyen hücrelerde enerji üretimi (ATP) için de gereklidir.',
    'Magnezyum, kemik oluşumu ve kalsiyum metabolizması dahil 300\'den fazla enzimatik reaksiyona dahildir. D Vitaminini kalsiyum emilimi için gereken aktif formuna dönüştürmeye yardımcı olur. Magnezyum eksikliği kemik büyümesini engelleyebilir ve kemik yoğunluğunu azaltabilir. Aynı zamanda kas gevşemesi ve uyku kalitesini de destekler.',
    'L-Arjinin, hipofiz bezinden büyüme hormonu salgılanmasını doğrudan uyaran bir amino asittir. Aynı zamanda büyüyen dokulara kan akışını iyileştiren nitrik oksitin öncüsüdür. Araştırmalar, arjinin takviyesinin özellikle egzersizle birleştirildiğinde büyüme hormonu salgısını artırabileceğini göstermektedir.',
  ],
  'de': [
    'Kalzium ist das primäre Strukturmineral in Knochen und Zähnen. Etwa 99% des Kalziums im Körper ist im Skelett gespeichert. Während Wachstumsschüben benötigen die Knochen große Mengen Kalzium, um neues Knochengewebe aufzubauen. Unzureichendes Kalzium zwingt den Körper, aus bestehenden Knochen zu schöpfen, was das Skelett schwächt.',
    'Protein liefert die Aminosäuren, die jedes Gewebe im Körper aufbauen und reparieren — Knochen, Muskeln, Knorpel und Haut. In der Pubertät steigt der Proteinbedarf erheblich, um das schnelle Wachstum zu unterstützen. Aminosäuren wie Arginin und Lysin stimulieren auch direkt die Ausschüttung von Wachstumshormonen.',
    'Zink ist für Zellteilung, DNA-Synthese und Immunfunktion unerlässlich — alles entscheidend während des Wachstums. Zinkmangel ist eine der häufigsten Ursachen für Wachstumsverzögerung weltweit. Es spielt auch eine Rolle bei der Wachstumshormon-Signalübertragung und Knochenmineralisierung.',
    'Vitamin D ist entscheidend für die Kalziumaufnahme — ohne es nimmt der Körper nur 10-15% des Nahrungskalziums auf (gegenüber 30-40% mit ausreichendem Vitamin D). Es beeinflusst auch direkt die Chondrozytenaktivität der Wachstumsplatte und die Knochenmineralisierung. Viele Jugendliche haben einen Mangel, besonders solche, die die meiste Zeit drinnen verbringen.',
    'Vitamin A spielt eine Schlüsselrolle beim Knochenumbau — dem Prozess, bei dem alter Knochen abgebaut und durch neues, stärkeres Gewebe ersetzt wird. Es ist auch für die Wachstumsplattenfunktion und Zelldifferenzierung unerlässlich. Sowohl Mangel als auch Überschuss können das Wachstum beeinträchtigen, daher ist Balance wichtig.',
    'Eisen transportiert Sauerstoff im Blut zu jeder Zelle im Körper, einschließlich wachsenden Knochen- und Muskelgeweben. In der Pubertät steigt der Eisenbedarf stark — besonders bei Mädchen nach Beginn der Menstruation. Eisenmangelanämie ist mit vermindertem Wachstum und verzögerter Entwicklung verbunden.',
    'Phosphor ist das zweithäufigste Mineral im Körper nach Kalzium, und etwa 85% davon befinden sich in Knochen und Zähnen. Es arbeitet zusammen mit Kalzium, um Hydroxylapatit zu bilden, den Mineralkristall, der Knochen ihre Härte und Stärke verleiht. Es ist auch für die Energieproduktion (ATP) in wachsenden Zellen unerlässlich.',
    'Magnesium ist an über 300 Enzymreaktionen beteiligt, einschließlich Knochenbildung und Kalziumstoffwechsel. Es hilft, Vitamin D in seine aktive Form umzuwandeln, die für die Kalziumaufnahme benötigt wird. Magnesiummangel kann das Knochenwachstum beeinträchtigen und die Knochendichte reduzieren. Es unterstützt auch Muskelentspannung und Schlafqualität.',
    'L-Arginin ist eine Aminosäure, die direkt die Freisetzung von Wachstumshormonen aus der Hypophyse stimuliert. Es ist auch ein Vorläufer von Stickstoffmonoxid, das den Blutfluss zu wachsenden Geweben verbessert. Studien zeigen, dass Arginin-Supplementierung die HGH-Sekretion erhöhen kann, besonders in Kombination mit Sport.',
  ],
  'fr': [
    'Le calcium est le principal minéral structurel des os et des dents. Environ 99% du calcium corporel est stocké dans le squelette. Pendant les poussées de croissance, les os ont besoin de grandes quantités de calcium pour construire de nouveaux tissus osseux. Un apport insuffisant en calcium oblige le corps à puiser dans les os existants, fragilisant le squelette.',
    'Les protéines fournissent les acides aminés qui construisent et réparent chaque tissu du corps — os, muscles, cartilages et peau. À l\'adolescence, les besoins en protéines augmentent considérablement pour soutenir la croissance rapide. Des acides aminés comme l\'arginine et la lysine stimulent également directement la libération de l\'hormone de croissance.',
    'Le zinc est essentiel à la division cellulaire, à la synthèse de l\'ADN et à la fonction immunitaire — tous critiques pendant la croissance. La carence en zinc est l\'une des causes les plus courantes de retard de croissance dans le monde. Il joue également un rôle dans la signalisation de l\'hormone de croissance et la minéralisation osseuse.',
    'La vitamine D est essentielle à l\'absorption du calcium — sans elle, l\'organisme n\'absorbe que 10 à 15% du calcium alimentaire (contre 30 à 40% avec une vitamine D adéquate). Elle influence également directement l\'activité des chondrocytes de la plaque de croissance et la minéralisation osseuse. De nombreux adolescents en sont déficients, surtout ceux qui passent la plupart du temps à l\'intérieur.',
    'La vitamine A joue un rôle clé dans le remodelage osseux — le processus par lequel le vieil os est décomposé et remplacé par un tissu nouveau et plus solide. Elle est également essentielle au fonctionnement de la plaque de croissance et à la différenciation cellulaire. Un déficit comme un excès peut nuire à la croissance, l\'équilibre est donc important.',
    'Le fer transporte l\'oxygène dans le sang vers chaque cellule du corps, y compris les tissus osseux et musculaires en croissance. À la puberté, les besoins en fer augmentent considérablement — surtout pour les filles après le début des menstruations. L\'anémie ferriprive est liée au retard de croissance et au développement retardé.',
    'Le phosphore est le deuxième minéral le plus abondant du corps après le calcium, et environ 85% se trouvent dans les os et les dents. Il travaille avec le calcium pour former l\'hydroxyapatite, le cristal minéral qui donne aux os leur dureté et leur résistance. Il est également essentiel à la production d\'énergie (ATP) dans les cellules en croissance.',
    'Le magnésium est impliqué dans plus de 300 réactions enzymatiques, dont la formation osseuse et le métabolisme du calcium. Il aide à convertir la vitamine D en sa forme active, nécessaire à l\'absorption du calcium. La carence en magnésium peut altérer la croissance osseuse et réduire la densité osseuse. Il soutient également la relaxation musculaire et la qualité du sommeil.',
    'La L-Arginine est un acide aminé qui stimule directement la libération d\'hormone de croissance par l\'hypophyse. C\'est également un précurseur du monoxyde d\'azote, qui améliore la circulation sanguine vers les tissus en croissance. Des études montrent que la supplémentation en arginine peut augmenter la sécrétion d\'HGH, surtout combinée à l\'exercice.',
  ],
  'es': [
    'El calcio es el mineral estructural primario en huesos y dientes. Aproximadamente el 99% del calcio corporal se almacena en el esqueleto. Durante los brotes de crecimiento, los huesos necesitan grandes cantidades de calcio para construir nuevo tejido óseo. La insuficiencia de calcio obliga al cuerpo a extraer de los huesos existentes, debilitando el esqueleto.',
    'Las proteínas suministran los aminoácidos que construyen y reparan cada tejido del cuerpo — huesos, músculos, cartílagos y piel. Durante la adolescencia, las necesidades de proteínas aumentan significativamente para apoyar el crecimiento rápido. Aminoácidos como la arginina y la lisina también estimulan directamente la liberación de hormona de crecimiento.',
    'El zinc es esencial para la división celular, la síntesis de ADN y la función inmunológica — todo crítico durante el crecimiento. La deficiencia de zinc es una de las causas más comunes de retraso en el crecimiento en todo el mundo. También juega un papel en la señalización de la hormona de crecimiento y la mineralización ósea.',
    'La vitamina D es crítica para la absorción de calcio — sin ella, el cuerpo absorbe solo el 10-15% del calcio dietético (frente al 30-40% con vitamina D adecuada). También influye directamente en la actividad de los condrocitos de la placa de crecimiento y la mineralización ósea. Muchos adolescentes tienen deficiencia, especialmente los que pasan la mayor parte del tiempo en interiores.',
    'La vitamina A juega un papel clave en la remodelación ósea — el proceso donde el hueso viejo se descompone y se reemplaza con tejido nuevo y más fuerte. También es esencial para la función de la placa de crecimiento y la diferenciación celular. Tanto la deficiencia como el exceso pueden deteriorar el crecimiento, por lo que el equilibrio es importante.',
    'El hierro transporta oxígeno en la sangre a cada célula del cuerpo, incluidos los tejidos óseos y musculares en crecimiento. Durante la pubertad, las necesidades de hierro aumentan drásticamente — especialmente para las niñas después del inicio de la menstruación. La anemia por deficiencia de hierro está vinculada al retraso del crecimiento y el desarrollo tardío.',
    'El fósforo es el segundo mineral más abundante del cuerpo después del calcio, y aproximadamente el 85% se encuentra en los huesos y dientes. Trabaja junto con el calcio para formar la hidroxiapatita, el cristal mineral que da a los huesos su dureza y resistencia. También es esencial para la producción de energía (ATP) en las células en crecimiento.',
    'El magnesio está involucrado en más de 300 reacciones enzimáticas, incluyendo la formación ósea y el metabolismo del calcio. Ayuda a convertir la vitamina D en su forma activa, necesaria para la absorción de calcio. La deficiencia de magnesio puede deteriorar el crecimiento óseo y reducir la densidad ósea. También apoya la relajación muscular y la calidad del sueño.',
    'La L-Arginina es un aminoácido que estimula directamente la liberación de hormona de crecimiento de la hipófisis. También es un precursor del óxido nítrico, que mejora el flujo sanguíneo hacia los tejidos en crecimiento. Los estudios muestran que la suplementación con arginina puede aumentar la secreción de HGH, especialmente cuando se combina con ejercicio.',
  ],
  'pt': [
    'O cálcio é o principal mineral estrutural em ossos e dentes. Aproximadamente 99% do cálcio corporal é armazenado no esqueleto. Durante os surtos de crescimento, os ossos precisam de grandes quantidades de cálcio para construir novo tecido ósseo. O cálcio insuficiente força o corpo a extrair dos ossos existentes, enfraquecendo o esqueleto.',
    'A proteína fornece os aminoácidos que constroem e reparam todos os tecidos do corpo — ossos, músculos, cartilagem e pele. Durante a adolescência, as necessidades de proteína aumentam significativamente para suportar o crescimento rápido. Aminoácidos como arginina e lisina também estimulam diretamente a liberação do hormônio do crescimento.',
    'O zinco é essencial para a divisão celular, síntese de DNA e função imunológica — todos críticos durante o crescimento. A deficiência de zinco é uma das causas mais comuns de retardo de crescimento em todo o mundo. Também desempenha um papel na sinalização do hormônio de crescimento e mineralização óssea.',
    'A vitamina D é crítica para a absorção de cálcio — sem ela, o corpo absorve apenas 10-15% do cálcio dietético (contra 30-40% com vitamina D adequada). Ela também influencia diretamente a atividade dos condrócitos da placa de crescimento e a mineralização óssea. Muitos adolescentes têm deficiência, especialmente aqueles que passam a maior parte do tempo em ambientes fechados.',
    'A vitamina A desempenha um papel fundamental na remodelação óssea — o processo onde o osso antigo é decomposto e substituído por tecido novo e mais forte. Também é essencial para a função da placa de crescimento e diferenciação celular. Tanto a deficiência quanto o excesso podem prejudicar o crescimento, portanto o equilíbrio é importante.',
    'O ferro transporta oxigênio no sangue para cada célula do corpo, incluindo tecidos ósseos e musculares em crescimento. Durante a puberdade, as necessidades de ferro aumentam acentuadamente — especialmente para as meninas após o início da menstruação. A anemia por deficiência de ferro está ligada ao retardo de crescimento e desenvolvimento tardio.',
    'O fósforo é o segundo mineral mais abundante do corpo após o cálcio, e aproximadamente 85% encontra-se nos ossos e dentes. Trabalha junto com o cálcio para formar a hidroxiapatita, o cristal mineral que confere aos ossos sua dureza e resistência. Também é essencial para a produção de energia (ATP) em células em crescimento.',
    'O magnésio está envolvido em mais de 300 reações enzimáticas, incluindo formação óssea e metabolismo de cálcio. Ajuda a converter a vitamina D em sua forma ativa, necessária para a absorção de cálcio. A deficiência de magnésio pode prejudicar o crescimento ósseo e reduzir a densidade óssea. Também apoia o relaxamento muscular e a qualidade do sono.',
    'A L-Arginina é um aminoácido que estimula diretamente a liberação do hormônio de crescimento da hipófise. Também é precursor do óxido nítrico, que melhora o fluxo sanguíneo para tecidos em crescimento. Estudos mostram que a suplementação com arginina pode aumentar a secreção de HGH, especialmente quando combinada com exercício.',
  ],
  'it': [
    'Il calcio è il principale minerale strutturale delle ossa e dei denti. Circa il 99% del calcio corporeo è immagazzinato nel scheletro. Durante gli scatti di crescita, le ossa hanno bisogno di grandi quantità di calcio per costruire nuovo tessuto osseo. L\'insufficienza di calcio costringe il corpo ad attingere dalle ossa esistenti, indebolendo lo scheletro.',
    'La proteina fornisce gli aminoacidi che costruiscono e riparano ogni tessuto del corpo — ossa, muscoli, cartilagine e pelle. Durante l\'adolescenza, il fabbisogno proteico aumenta significativamente per sostenere la rapida crescita. Aminoacidi come arginina e lisina stimolano anche direttamente il rilascio dell\'ormone della crescita.',
    'Lo zinco è essenziale per la divisione cellulare, la sintesi del DNA e la funzione immunitaria — tutti critici durante la crescita. La carenza di zinco è una delle cause più comuni di ritardo della crescita nel mondo. Svolge anche un ruolo nella segnalazione dell\'ormone della crescita e nella mineralizzazione ossea.',
    'La vitamina D è fondamentale per l\'assorbimento del calcio — senza di essa, il corpo assorbe solo il 10-15% del calcio alimentare (contro il 30-40% con una vitamina D adeguata). Influenza anche direttamente l\'attività dei condrociti della placca di crescita e la mineralizzazione ossea. Molti adolescenti ne sono carenti, specialmente coloro che trascorrono la maggior parte del tempo al chiuso.',
    'La vitamina A svolge un ruolo chiave nel rimodellamento osseo — il processo in cui l\'osso vecchio viene demolito e sostituito con tessuto nuovo e più forte. È anche essenziale per la funzione della placca di crescita e la differenziazione cellulare. Sia la carenza che l\'eccesso possono compromettere la crescita, quindi l\'equilibrio è importante.',
    'Il ferro trasporta l\'ossigeno nel sangue a ogni cellula del corpo, compresi i tessuti ossei e muscolari in crescita. Durante la pubertà, il fabbisogno di ferro aumenta bruscamente — specialmente per le ragazze dopo l\'inizio delle mestruazioni. L\'anemia da carenza di ferro è associata al ritardo della crescita e allo sviluppo ritardato.',
    'Il fosforo è il secondo minerale più abbondante nel corpo dopo il calcio, e circa l\'85% si trova nelle ossa e nei denti. Lavora insieme al calcio per formare l\'idrossiapatite, il cristallo minerale che conferisce alle ossa durezza e resistenza. È anche essenziale per la produzione di energia (ATP) nelle cellule in crescita.',
    'Il magnesio è coinvolto in oltre 300 reazioni enzimatiche, tra cui la formazione ossea e il metabolismo del calcio. Aiuta a convertire la vitamina D nella sua forma attiva, necessaria per l\'assorbimento del calcio. La carenza di magnesio può compromettere la crescita ossea e ridurre la densità ossea. Supporta anche il rilassamento muscolare e la qualità del sonno.',
    'La L-Arginina è un aminoacido che stimola direttamente il rilascio dell\'ormone della crescita dall\'ipofisi. È anche un precursore dell\'ossido nitrico, che migliora il flusso sanguigno verso i tessuti in crescita. Gli studi dimostrano che l\'integrazione di arginina può aumentare la secrezione di HGH, specialmente quando combinata con l\'esercizio fisico.',
  ],
  'hi': [
    'कैल्शियम हड्डियों और दांतों में प्राथमिक संरचनात्मक खनिज है। आपके शरीर का लगभग 99% कैल्शियम आपके कंकाल में संग्रहित होता है। विकास के दौर में, नए हड्डी ऊतक बनाने के लिए हड्डियों को बड़ी मात्रा में कैल्शियम की आवश्यकता होती है। अपर्याप्त कैल्शियम शरीर को मौजूदा हड्डियों से खींचने के लिए मजबूर करता है, जिससे आपका कंकाल कमजोर होता है।',
    'प्रोटीन वे अमीनो एसिड प्रदान करता है जो आपके शरीर में हर ऊतक — हड्डियों, मांसपेशियों, उपास्थि और त्वचा — का निर्माण और मरम्मत करते हैं। किशोरावस्था के दौरान, तेज विकास को सहारा देने के लिए प्रोटीन की जरूरत काफी बढ़ जाती है। आर्जिनिन और लाइसिन जैसे अमीनो एसिड सीधे वृद्धि हार्मोन के स्राव को भी उत्तेजित करते हैं।',
    'जिंक कोशिका विभाजन, DNA संश्लेषण और प्रतिरक्षा कार्य के लिए आवश्यक है — ये सभी विकास के दौरान महत्वपूर्ण हैं। जिंक की कमी दुनिया भर में विकास मंदता के सबसे सामान्य कारणों में से एक है। यह वृद्धि हार्मोन सिग्नलिंग और हड्डी खनिजीकरण में भी भूमिका निभाता है।',
    'विटामिन D कैल्शियम अवशोषण के लिए महत्वपूर्ण है — इसके बिना, आपका शरीर केवल 10-15% आहार कैल्शियम अवशोषित करता है (पर्याप्त विटामिन D के साथ 30-40% के मुकाबले)। यह सीधे विकास प्लेट कोंड्रोसाइट गतिविधि और हड्डी खनिजीकरण को भी प्रभावित करता है। बहुत से किशोर इसकी कमी से पीड़ित हैं, विशेष रूप से वे जो अधिकांश समय घर के अंदर बिताते हैं।',
    'विटामिन A हड्डी पुनर्निर्माण में महत्वपूर्ण भूमिका निभाता है — वह प्रक्रिया जहाँ पुरानी हड्डी टूट जाती है और नए, मजबूत ऊतक से बदल दी जाती है। यह विकास प्लेट कार्य और कोशिका भेदभाव के लिए भी आवश्यक है। कमी और अधिकता दोनों ही विकास को बाधित कर सकते हैं, इसलिए संतुलन महत्वपूर्ण है।',
    'आयरन आपके रक्त में ऑक्सीजन को आपके शरीर की प्रत्येक कोशिका तक ले जाता है, जिसमें बढ़ती हड्डी और मांसपेशियों के ऊतक भी शामिल हैं। यौवन के दौरान, आयरन की जरूरत तेजी से बढ़ती है — विशेष रूप से लड़कियों के लिए मासिक धर्म शुरू होने के बाद। आयरन की कमी से होने वाला एनीमिया अवरुद्ध विकास और विलंबित विकास से जुड़ा हुआ है।',
    'फास्फोरस कैल्शियम के बाद आपके शरीर में दूसरा सबसे प्रचुर खनिज है, और इसका लगभग 85% हड्डियों और दांतों में होता है। यह हाइड्रोक्सीअपेटाइट बनाने के लिए कैल्शियम के साथ मिलकर काम करता है, जो खनिज क्रिस्टल है जो हड्डियों को उनकी कठोरता और मजबूती देता है। यह बढ़ती कोशिकाओं में ऊर्जा उत्पादन (ATP) के लिए भी आवश्यक है।',
    'मैग्नीशियम 300 से अधिक एंजाइमेटिक प्रतिक्रियाओं में शामिल है, जिसमें हड्डी निर्माण और कैल्शियम चयापचय शामिल हैं। यह विटामिन D को उसके सक्रिय रूप में बदलने में मदद करता है, जो कैल्शियम अवशोषण के लिए आवश्यक है। मैग्नीशियम की कमी हड्डी के विकास को बाधित कर सकती है और हड्डी घनत्व को कम कर सकती है। यह मांसपेशी विश्राम और नींद की गुणवत्ता को भी सहारा देता है।',
    'L-आर्जिनिन एक अमीनो एसिड है जो सीधे पिट्यूटरी ग्रंथि से वृद्धि हार्मोन के स्राव को उत्तेजित करता है। यह नाइट्रिक ऑक्साइड का अग्रदूत भी है, जो बढ़ते ऊतकों में रक्त प्रवाह में सुधार करता है। अध्ययनों से पता चलता है कि आर्जिनिन पूरकता HGH स्राव बढ़ा सकती है, खासकर जब व्यायाम के साथ संयुक्त हो।',
  ],
  'nl': [
    'Calcium is het belangrijkste bouwmineraal van je botten en tanden. Ongeveer 99% van het calcium in je lichaam zit in je skelet. Tijdens groeispurts hebben je botten veel calcium nodig om nieuw botweefsel te maken. Krijg je te weinig calcium binnen, dan haalt je lichaam het uit je bestaande botten, waardoor je skelet zwakker wordt.',
    'Eiwit levert de aminozuren waarmee elk weefsel in je lichaam wordt opgebouwd en hersteld — botten, spieren, kraakbeen en huid. In de puberteit heb je flink meer eiwit nodig om snelle groei te ondersteunen. Aminozuren zoals arginine en lysine stimuleren ook direct de afgifte van groeihormoon.',
    'Zink is essentieel voor celdeling, de aanmaak van DNA en je immuunsysteem — allemaal cruciaal tijdens de groei. Zinktekort is wereldwijd een van de meest voorkomende oorzaken van groeiachterstand. Zink speelt ook een rol bij de signalering van groeihormoon en de mineralisatie van je botten.',
    'Vitamine D is cruciaal voor de opname van calcium — zonder vitamine D neemt je lichaam maar 10-15% van het calcium uit je eten op (tegenover 30-40% met genoeg vitamine D). Het heeft ook direct invloed op de activiteit van de kraakbeencellen in je groeischijven en op de mineralisatie van je botten. Veel tieners hebben een tekort, vooral als ze het grootste deel van hun tijd binnen zitten.',
    'Vitamine A speelt een sleutelrol bij botombouw — het proces waarbij oud bot wordt afgebroken en vervangen door nieuw, sterker weefsel. Het is ook essentieel voor de werking van je groeischijven en voor celdifferentiatie. Zowel een tekort als een teveel kan de groei remmen, dus balans is belangrijk.',
    'IJzer vervoert zuurstof via je bloed naar elke cel in je lichaam, ook naar groeiend bot- en spierweefsel. In de puberteit heb je veel meer ijzer nodig — vooral meisjes zodra ze ongesteld worden. Bloedarmoede door ijzertekort wordt in verband gebracht met groeiachterstand en een vertraagde ontwikkeling.',
    'Fosfor is na calcium het meest voorkomende mineraal in je lichaam, en ongeveer 85% ervan zit in je botten en tanden. Samen met calcium vormt het hydroxyapatiet, het mineraalkristal dat je botten hard en sterk maakt. Het is ook essentieel voor de energieproductie (ATP) in groeiende cellen.',
    'Magnesium is betrokken bij meer dan 300 enzymreacties, waaronder botvorming en de calciumstofwisseling. Het helpt vitamine D om te zetten in de actieve vorm, die nodig is voor de opname van calcium. Een magnesiumtekort kan de botgroei remmen en de botdichtheid verlagen. Magnesium helpt ook je spieren te ontspannen en ondersteunt een goede nachtrust.',
    'L-arginine is een aminozuur dat direct de afgifte van groeihormoon uit de hypofyse stimuleert. Het is ook een voorloper van stikstofmonoxide, dat de doorbloeding van groeiende weefsels verbetert. Onderzoek laat zien dat een argininesupplement de afgifte van HGH kan verhogen, vooral in combinatie met sporten.',
  ],
  'pl': [
    'Wapń to główny minerał budujący kości i zęby. Około 99% wapnia w twoim organizmie jest zmagazynowane w szkielecie. W czasie skoków wzrostowych kości potrzebują dużo wapnia, by budować nową tkankę kostną. Gdy wapnia brakuje, organizm pobiera go z istniejących kości, co osłabia szkielet.',
    'Białko dostarcza aminokwasów, które budują i naprawiają każdą tkankę w twoim ciele — kości, mięśnie, chrząstki i skórę. W okresie dojrzewania zapotrzebowanie na białko wyraźnie rośnie, by nadążyć za szybkim wzrostem. Aminokwasy takie jak arginina i lizyna bezpośrednio pobudzają też wydzielanie hormonu wzrostu.',
    'Cynk jest niezbędny do podziału komórek, syntezy DNA i pracy układu odpornościowego — a wszystko to ma kluczowe znaczenie w czasie wzrostu. Niedobór cynku to jedna z najczęstszych przyczyn zahamowania wzrostu na świecie. Cynk bierze też udział w sygnalizacji hormonu wzrostu i mineralizacji kości.',
    'Witamina D jest kluczowa dla wchłaniania wapnia — bez niej organizm przyswaja tylko 10-15% wapnia z jedzenia (a przy odpowiednim poziomie witaminy D 30-40%). Wpływa też bezpośrednio na aktywność chondrocytów w chrząstkach wzrostowych i na mineralizację kości. Wielu nastolatkom jej brakuje, zwłaszcza tym, którzy większość czasu spędzają w pomieszczeniach.',
    'Witamina A odgrywa kluczową rolę w przebudowie kości — procesie, w którym stara tkanka kostna jest rozkładana i zastępowana nową, mocniejszą. Jest też niezbędna dla pracy chrząstek wzrostowych i różnicowania komórek. Zarówno niedobór, jak i nadmiar mogą zaburzać wzrost, dlatego ważna jest równowaga.',
    'Żelazo przenosi tlen we krwi do każdej komórki ciała, także do rosnącej tkanki kostnej i mięśniowej. W okresie dojrzewania zapotrzebowanie na żelazo gwałtownie rośnie — zwłaszcza u dziewczyn po pierwszej miesiączce. Niedokrwistość z niedoboru żelaza wiąże się z zahamowaniem wzrostu i opóźnionym rozwojem.',
    'Fosfor to po wapniu drugi najobficiej występujący minerał w organizmie, a około 85% fosforu znajduje się w kościach i zębach. Razem z wapniem tworzy hydroksyapatyt — kryształ mineralny, który nadaje kościom twardość i wytrzymałość. Jest też niezbędny do wytwarzania energii (ATP) w rosnących komórkach.',
    'Magnez bierze udział w ponad 300 reakcjach enzymatycznych, w tym w tworzeniu kości i gospodarce wapniem. Pomaga przekształcać witaminę D w jej aktywną formę, potrzebną do wchłaniania wapnia. Niedobór magnezu może zaburzać wzrost kości i obniżać ich gęstość. Magnez wspiera też rozluźnienie mięśni i jakość snu.',
    'L-arginina to aminokwas, który bezpośrednio pobudza wydzielanie hormonu wzrostu przez przysadkę mózgową. Jest też prekursorem tlenku azotu, który poprawia przepływ krwi do rosnących tkanek. Badania pokazują, że suplementacja argininy może zwiększać wydzielanie HGH, zwłaszcza w połączeniu z wysiłkiem fizycznym.',
  ],
  'sv': [
    'Kalcium är det viktigaste byggmineralet i skelett och tänder. Ungefär 99 % av kroppens kalcium finns i skelettet. Under tillväxtspurter behöver skelettet stora mängder kalcium för att bygga ny benvävnad. Får du i dig för lite kalcium hämtar kroppen det från befintligt skelett, vilket försvagar det.',
    'Protein ger de aminosyror som bygger upp och reparerar alla vävnader i kroppen – skelett, muskler, brosk och hud. Under tonåren ökar proteinbehovet tydligt för att stödja den snabba tillväxten. Aminosyror som arginin och lysin stimulerar dessutom direkt utsöndringen av tillväxthormon.',
    'Zink behövs för celldelning, DNA-syntes och immunförsvaret – allt avgörande under tillväxten. Zinkbrist är en av de vanligaste orsakerna till hämmad tillväxt i världen. Zink spelar också en roll för tillväxthormonets signalering och för mineraliseringen av skelettet.',
    'D-vitamin är avgörande för kalciumupptaget – utan det tar kroppen bara upp 10–15 % av kalciumet i maten (jämfört med 30–40 % med tillräckligt D-vitamin). Det påverkar också direkt broskcellernas aktivitet i tillväxtzonerna och mineraliseringen av skelettet. Många tonåringar har brist, särskilt de som är inomhus större delen av tiden.',
    'A-vitamin spelar en nyckelroll i skelettets ombyggnad – processen där gammal benvävnad bryts ned och ersätts med ny, starkare vävnad. Det behövs också för att tillväxtzonerna ska fungera och för celldifferentiering. Både brist och överskott kan störa tillväxten, så balans är viktigt.',
    'Järn transporterar syre i blodet till kroppens alla celler, även till växande ben- och muskelvävnad. Under puberteten ökar järnbehovet kraftigt – särskilt för tjejer efter att mensen har börjat. Järnbristanemi har kopplats till hämmad tillväxt och försenad utveckling.',
    'Fosfor är det näst vanligaste mineralet i kroppen efter kalcium, och ungefär 85 % av det finns i skelett och tänder. Tillsammans med kalcium bildar det hydroxiapatit, den mineralkristall som gör skelettet hårt och starkt. Det behövs också för energiproduktionen (ATP) i växande celler.',
    'Magnesium deltar i över 300 enzymreaktioner, bland annat benbildning och kalciumomsättning. Det hjälper till att omvandla D-vitamin till sin aktiva form, som behövs för kalciumupptaget. Magnesiumbrist kan försämra skelettets tillväxt och minska bentätheten. Magnesium bidrar också till muskelavslappning och bättre sömn.',
    'L-arginin är en aminosyra som direkt stimulerar hypofysen att frisätta tillväxthormon. Den är också ett förstadium till kväveoxid, som förbättrar blodflödet till växande vävnader. Studier visar att tillskott av arginin kan öka utsöndringen av HGH, särskilt i kombination med träning.',
  ],
};

// ══════════════════════════════════════════════════════════════════════
// B) Food Database (40+ growth-friendly foods — language-independent)
// ══════════════════════════════════════════════════════════════════════

// Food database — 'nameKey' is the canonical English name used for search/reference.
// Localized names are in _foodNames map below.
const List<Map<String, dynamic>> foodDatabase = [
  {'nameKey': 'Whole Milk',             'icon': '🥛', 'category': 'dairy',     'caloriesPer100g': 61,  'protein': 3.2,  'calcium': 125, 'zinc': 0.4, 'vitaminD': 50},
  {'nameKey': 'Greek Yogurt',           'icon': '🥛', 'category': 'dairy',     'caloriesPer100g': 97,  'protein': 9.0,  'calcium': 110, 'zinc': 0.5, 'vitaminD': 0},
  {'nameKey': 'Cheddar Cheese',         'icon': '🧀', 'category': 'dairy',     'caloriesPer100g': 403, 'protein': 24.9, 'calcium': 721, 'zinc': 3.1, 'vitaminD': 24},
  {'nameKey': 'Cottage Cheese',         'icon': '🧀', 'category': 'dairy',     'caloriesPer100g': 98,  'protein': 11.1, 'calcium': 83,  'zinc': 0.4, 'vitaminD': 3},
  {'nameKey': 'Mozzarella',             'icon': '🧀', 'category': 'dairy',     'caloriesPer100g': 280, 'protein': 28.0, 'calcium': 505, 'zinc': 2.9, 'vitaminD': 16},
  {'nameKey': 'Chicken Breast',         'icon': '🍗', 'category': 'meat',      'caloriesPer100g': 165, 'protein': 31.0, 'calcium': 15,  'zinc': 1.0, 'vitaminD': 5},
  {'nameKey': 'Turkey Breast',          'icon': '🦃', 'category': 'meat',      'caloriesPer100g': 135, 'protein': 30.0, 'calcium': 11,  'zinc': 1.7, 'vitaminD': 6},
  {'nameKey': 'Beef Steak (Sirloin)',   'icon': '🥩', 'category': 'meat',      'caloriesPer100g': 271, 'protein': 26.0, 'calcium': 18,  'zinc': 5.5, 'vitaminD': 7},
  {'nameKey': 'Lean Ground Beef',       'icon': '🥩', 'category': 'meat',      'caloriesPer100g': 250, 'protein': 26.1, 'calcium': 18,  'zinc': 5.3, 'vitaminD': 6},
  {'nameKey': 'Lamb Chop',              'icon': '🍖', 'category': 'meat',      'caloriesPer100g': 282, 'protein': 25.5, 'calcium': 17,  'zinc': 4.5, 'vitaminD': 2},
  {'nameKey': 'Beef Liver',             'icon': '🥩', 'category': 'meat',      'caloriesPer100g': 135, 'protein': 20.4, 'calcium': 5,   'zinc': 4.0, 'vitaminD': 49},
  {'nameKey': 'Salmon',                 'icon': '🐟', 'category': 'meat',      'caloriesPer100g': 208, 'protein': 25.4, 'calcium': 12,  'zinc': 0.6, 'vitaminD': 570},
  {'nameKey': 'Sardines (canned)',      'icon': '🐟', 'category': 'meat',      'caloriesPer100g': 208, 'protein': 24.6, 'calcium': 382, 'zinc': 1.3, 'vitaminD': 193},
  {'nameKey': 'Tuna (canned in water)', 'icon': '🐟', 'category': 'meat',      'caloriesPer100g': 116, 'protein': 25.5, 'calcium': 11,  'zinc': 0.8, 'vitaminD': 68},
  {'nameKey': 'Shrimp',                 'icon': '🦐', 'category': 'meat',      'caloriesPer100g': 99,  'protein': 24.0, 'calcium': 52,  'zinc': 1.6, 'vitaminD': 3},
  {'nameKey': 'Mackerel',               'icon': '🐟', 'category': 'meat',      'caloriesPer100g': 205, 'protein': 18.6, 'calcium': 12,  'zinc': 0.6, 'vitaminD': 360},
  {'nameKey': 'Whole Egg',              'icon': '🥚', 'category': 'meat',      'caloriesPer100g': 155, 'protein': 12.6, 'calcium': 56,  'zinc': 1.3, 'vitaminD': 87},
  {'nameKey': 'Lentils (cooked)',       'icon': '🫘', 'category': 'grain',     'caloriesPer100g': 116, 'protein': 9.0,  'calcium': 19,  'zinc': 1.3, 'vitaminD': 0},
  {'nameKey': 'Chickpeas (cooked)',     'icon': '🫘', 'category': 'grain',     'caloriesPer100g': 164, 'protein': 8.9,  'calcium': 49,  'zinc': 1.5, 'vitaminD': 0},
  {'nameKey': 'Black Beans (cooked)',   'icon': '🫘', 'category': 'grain',     'caloriesPer100g': 132, 'protein': 8.9,  'calcium': 27,  'zinc': 1.1, 'vitaminD': 0},
  {'nameKey': 'Soybeans (cooked)',      'icon': '🫘', 'category': 'grain',     'caloriesPer100g': 173, 'protein': 16.6, 'calcium': 102, 'zinc': 1.2, 'vitaminD': 0},
  {'nameKey': 'Tofu (firm)',            'icon': '🧊', 'category': 'grain',     'caloriesPer100g': 144, 'protein': 15.5, 'calcium': 350, 'zinc': 1.0, 'vitaminD': 0},
  {'nameKey': 'Spinach (cooked)',       'icon': '🥬', 'category': 'vegetable', 'caloriesPer100g': 23,  'protein': 2.9,  'calcium': 136, 'zinc': 0.8, 'vitaminD': 0},
  {'nameKey': 'Broccoli',               'icon': '🥦', 'category': 'vegetable', 'caloriesPer100g': 34,  'protein': 2.8,  'calcium': 47,  'zinc': 0.4, 'vitaminD': 0},
  {'nameKey': 'Kale (cooked)',          'icon': '🥬', 'category': 'vegetable', 'caloriesPer100g': 28,  'protein': 1.9,  'calcium': 150, 'zinc': 0.3, 'vitaminD': 0},
  {'nameKey': 'Sweet Potato',           'icon': '🍠', 'category': 'vegetable', 'caloriesPer100g': 86,  'protein': 1.6,  'calcium': 30,  'zinc': 0.3, 'vitaminD': 0},
  {'nameKey': 'Carrots',                'icon': '🥕', 'category': 'vegetable', 'caloriesPer100g': 41,  'protein': 0.9,  'calcium': 33,  'zinc': 0.2, 'vitaminD': 0},
  {'nameKey': 'Red Bell Pepper',        'icon': '🫑', 'category': 'vegetable', 'caloriesPer100g': 31,  'protein': 1.0,  'calcium': 7,   'zinc': 0.3, 'vitaminD': 0},
  {'nameKey': 'Edamame',                'icon': '🫛', 'category': 'vegetable', 'caloriesPer100g': 121, 'protein': 11.9, 'calcium': 63,  'zinc': 1.4, 'vitaminD': 0},
  {'nameKey': 'Banana',                 'icon': '🍌', 'category': 'fruit',     'caloriesPer100g': 89,  'protein': 1.1,  'calcium': 5,   'zinc': 0.2, 'vitaminD': 0},
  {'nameKey': 'Orange',                 'icon': '🍊', 'category': 'fruit',     'caloriesPer100g': 47,  'protein': 0.9,  'calcium': 40,  'zinc': 0.1, 'vitaminD': 0},
  {'nameKey': 'Avocado',                'icon': '🥑', 'category': 'fruit',     'caloriesPer100g': 160, 'protein': 2.0,  'calcium': 12,  'zinc': 0.6, 'vitaminD': 0},
  {'nameKey': 'Blueberries',            'icon': '🫐', 'category': 'fruit',     'caloriesPer100g': 57,  'protein': 0.7,  'calcium': 6,   'zinc': 0.2, 'vitaminD': 0},
  {'nameKey': 'Strawberries',           'icon': '🍓', 'category': 'fruit',     'caloriesPer100g': 32,  'protein': 0.7,  'calcium': 16,  'zinc': 0.1, 'vitaminD': 0},
  {'nameKey': 'Kiwi',                   'icon': '🥝', 'category': 'fruit',     'caloriesPer100g': 61,  'protein': 1.1,  'calcium': 34,  'zinc': 0.1, 'vitaminD': 0},
  {'nameKey': 'Oats (dry)',             'icon': '🌾', 'category': 'grain',     'caloriesPer100g': 389, 'protein': 16.9, 'calcium': 54,  'zinc': 3.6, 'vitaminD': 0},
  {'nameKey': 'Quinoa (cooked)',        'icon': '🌾', 'category': 'grain',     'caloriesPer100g': 120, 'protein': 4.4,  'calcium': 17,  'zinc': 1.1, 'vitaminD': 0},
  {'nameKey': 'Brown Rice (cooked)',    'icon': '🍚', 'category': 'grain',     'caloriesPer100g': 123, 'protein': 2.7,  'calcium': 10,  'zinc': 0.6, 'vitaminD': 0},
  {'nameKey': 'Whole Wheat Bread',      'icon': '🍞', 'category': 'grain',     'caloriesPer100g': 247, 'protein': 12.9, 'calcium': 107, 'zinc': 1.8, 'vitaminD': 0},
  {'nameKey': 'Almonds',                'icon': '🌰', 'category': 'nuts',      'caloriesPer100g': 579, 'protein': 21.2, 'calcium': 269, 'zinc': 3.1, 'vitaminD': 0},
  {'nameKey': 'Pumpkin Seeds',          'icon': '🎃', 'category': 'nuts',      'caloriesPer100g': 559, 'protein': 30.2, 'calcium': 46,  'zinc': 7.8, 'vitaminD': 0},
  {'nameKey': 'Peanuts',                'icon': '🥜', 'category': 'nuts',      'caloriesPer100g': 567, 'protein': 25.8, 'calcium': 92,  'zinc': 3.3, 'vitaminD': 0},
  {'nameKey': 'Cashews',                'icon': '🥜', 'category': 'nuts',      'caloriesPer100g': 553, 'protein': 18.2, 'calcium': 37,  'zinc': 5.8, 'vitaminD': 0},
  {'nameKey': 'Sunflower Seeds',        'icon': '🌻', 'category': 'nuts',      'caloriesPer100g': 584, 'protein': 20.8, 'calcium': 78,  'zinc': 5.0, 'vitaminD': 0},
  {'nameKey': 'Chia Seeds',             'icon': '🌱', 'category': 'nuts',      'caloriesPer100g': 486, 'protein': 16.5, 'calcium': 631, 'zinc': 4.6, 'vitaminD': 0},
  {'nameKey': 'Walnuts',                'icon': '🌰', 'category': 'nuts',      'caloriesPer100g': 654, 'protein': 15.2, 'calcium': 98,  'zinc': 3.1, 'vitaminD': 0},
];

// Localized food names — same order as foodDatabase
const _foodNames = <String, List<String>>{
  'en': [
    'Whole Milk', 'Greek Yogurt', 'Cheddar Cheese', 'Cottage Cheese', 'Mozzarella',
    'Chicken Breast', 'Turkey Breast', 'Beef Steak (Sirloin)', 'Lean Ground Beef', 'Lamb Chop',
    'Beef Liver', 'Salmon', 'Sardines (canned)', 'Tuna (canned in water)', 'Shrimp',
    'Mackerel', 'Whole Egg', 'Lentils (cooked)', 'Chickpeas (cooked)', 'Black Beans (cooked)',
    'Soybeans (cooked)', 'Tofu (firm)', 'Spinach (cooked)', 'Broccoli', 'Kale (cooked)',
    'Sweet Potato', 'Carrots', 'Red Bell Pepper', 'Edamame', 'Banana',
    'Orange', 'Avocado', 'Blueberries', 'Strawberries', 'Kiwi',
    'Oats (dry)', 'Quinoa (cooked)', 'Brown Rice (cooked)', 'Whole Wheat Bread',
    'Almonds', 'Pumpkin Seeds', 'Peanuts', 'Cashews', 'Sunflower Seeds', 'Chia Seeds', 'Walnuts',
  ],
  'tr': [
    'Tam Yağlı Süt', 'Yunan Yoğurdu', 'Cheddar Peyniri', 'Lor Peyniri', 'Mozzarella',
    'Tavuk Göğsü', 'Hindi Göğsü', 'Biftek (Sığır)', 'Yağsız Kıyma', 'Kuzu Pirzola',
    'Dana Ciğeri', 'Somon', 'Sardalye (konserve)', 'Ton Balığı (suda konserve)', 'Karides',
    'Uskumru', 'Bütün Yumurta', 'Mercimek (pişmiş)', 'Nohut (pişmiş)', 'Siyah Fasulye (pişmiş)',
    'Soya Fasulyesi (pişmiş)', 'Tofu (sert)', 'Ispanak (pişmiş)', 'Brokoli', 'Kara Lahana (pişmiş)',
    'Tatlı Patates', 'Havuç', 'Kırmızı Biber', 'Edamame', 'Muz',
    'Portakal', 'Avokado', 'Yaban Mersini', 'Çilek', 'Kivi',
    'Yulaf (kuru)', 'Kinoa (pişmiş)', 'Esmer Pirinç (pişmiş)', 'Tam Buğday Ekmeği',
    'Badem', 'Kabak Çekirdeği', 'Yer Fıstığı', 'Kaju', 'Ayçiçek Çekirdeği', 'Chia Tohumu', 'Ceviz',
  ],
  'de': [
    'Vollmilch', 'Griechischer Joghurt', 'Cheddar-Käse', 'Hüttenkäse', 'Mozzarella',
    'Hähnchenbrust', 'Putenbrust', 'Rindersteak (Sirloin)', 'Mageres Hackfleisch', 'Lammkotelett',
    'Rinderleber', 'Lachs', 'Sardinen (Dose)', 'Thunfisch (in Wasser, Dose)', 'Garnelen',
    'Makrele', 'Ganzes Ei', 'Linsen (gekocht)', 'Kichererbsen (gekocht)', 'Schwarze Bohnen (gekocht)',
    'Sojabohnen (gekocht)', 'Tofu (fest)', 'Spinat (gekocht)', 'Brokkoli', 'Grünkohl (gekocht)',
    'Süßkartoffel', 'Karotten', 'Rote Paprika', 'Edamame', 'Banane',
    'Orange', 'Avocado', 'Heidelbeeren', 'Erdbeeren', 'Kiwi',
    'Haferflocken (trocken)', 'Quinoa (gekocht)', 'Brauner Reis (gekocht)', 'Vollkornbrot',
    'Mandeln', 'Kürbiskerne', 'Erdnüsse', 'Cashews', 'Sonnenblumenkerne', 'Chiasamen', 'Walnüsse',
  ],
  'fr': [
    'Lait entier', 'Yaourt grec', 'Cheddar', 'Fromage cottage', 'Mozzarella',
    'Blanc de poulet', 'Blanc de dinde', 'Steak de bœuf (faux-filet)', 'Bœuf haché maigre', 'Côtelette d\'agneau',
    'Foie de bœuf', 'Saumon', 'Sardines (en boîte)', 'Thon (en boîte dans l\'eau)', 'Crevettes',
    'Maquereau', 'Œuf entier', 'Lentilles (cuites)', 'Pois chiches (cuits)', 'Haricots noirs (cuits)',
    'Soja (cuit)', 'Tofu (ferme)', 'Épinards (cuits)', 'Brocoli', 'Chou frisé (cuit)',
    'Patate douce', 'Carottes', 'Poivron rouge', 'Edamame', 'Banane',
    'Orange', 'Avocat', 'Myrtilles', 'Fraises', 'Kiwi',
    'Flocons d\'avoine (secs)', 'Quinoa (cuit)', 'Riz brun (cuit)', 'Pain complet',
    'Amandes', 'Graines de courge', 'Cacahuètes', 'Noix de cajou', 'Graines de tournesol', 'Graines de chia', 'Noix',
  ],
  'es': [
    'Leche entera', 'Yogur griego', 'Queso cheddar', 'Requesón', 'Mozzarella',
    'Pechuga de pollo', 'Pechuga de pavo', 'Bistec de res (solomillo)', 'Carne molida magra', 'Chuleta de cordero',
    'Hígado de res', 'Salmón', 'Sardinas (en lata)', 'Atún (en agua, en lata)', 'Camarones',
    'Caballa', 'Huevo entero', 'Lentejas (cocidas)', 'Garbanzos (cocidos)', 'Frijoles negros (cocidos)',
    'Soja (cocida)', 'Tofu (firme)', 'Espinacas (cocidas)', 'Brócoli', 'Col rizada (cocida)',
    'Camote', 'Zanahorias', 'Pimiento rojo', 'Edamame', 'Plátano',
    'Naranja', 'Aguacate', 'Arándanos', 'Fresas', 'Kiwi',
    'Avena (seca)', 'Quinoa (cocida)', 'Arroz integral (cocido)', 'Pan integral',
    'Almendras', 'Semillas de calabaza', 'Maníes', 'Anacardos', 'Semillas de girasol', 'Semillas de chía', 'Nueces',
  ],
  'pt': [
    'Leite integral', 'Iogurte grego', 'Queijo cheddar', 'Queijo cottage', 'Mozzarella',
    'Peito de frango', 'Peito de peru', 'Bife de vaca (lombo)', 'Carne moída magra', 'Costeleta de cordeiro',
    'Fígado de vaca', 'Salmão', 'Sardinhas (em lata)', 'Atum (em água, em lata)', 'Camarão',
    'Cavala', 'Ovo inteiro', 'Lentilhas (cozidas)', 'Grão-de-bico (cozido)', 'Feijão preto (cozido)',
    'Soja (cozida)', 'Tofu (firme)', 'Espinafre (cozido)', 'Brócolis', 'Couve (cozida)',
    'Batata-doce', 'Cenouras', 'Pimentão vermelho', 'Edamame', 'Banana',
    'Laranja', 'Abacate', 'Mirtilos', 'Morangos', 'Kiwi',
    'Aveia (seca)', 'Quinoa (cozida)', 'Arroz integral (cozido)', 'Pão integral',
    'Amêndoas', 'Sementes de abóbora', 'Amendoins', 'Castanha de caju', 'Sementes de girassol', 'Sementes de chia', 'Nozes',
  ],
  'it': [
    'Latte intero', 'Yogurt greco', 'Formaggio cheddar', 'Ricotta', 'Mozzarella',
    'Petto di pollo', 'Petto di tacchino', 'Bistecca di manzo (controfiletto)', 'Macinato magro', 'Costoletta di agnello',
    'Fegato di manzo', 'Salmone', 'Sardine (in scatola)', 'Tonno (in acqua, in scatola)', 'Gamberi',
    'Sgombro', 'Uovo intero', 'Lenticchie (cotte)', 'Ceci (cotti)', 'Fagioli neri (cotti)',
    'Soia (cotta)', 'Tofu (sodo)', 'Spinaci (cotti)', 'Broccoli', 'Cavolo riccio (cotto)',
    'Patata dolce', 'Carote', 'Peperone rosso', 'Edamame', 'Banana',
    'Arancia', 'Avocado', 'Mirtilli', 'Fragole', 'Kiwi',
    'Fiocchi d\'avena (secchi)', 'Quinoa (cotta)', 'Riso integrale (cotto)', 'Pane integrale',
    'Mandorle', 'Semi di zucca', 'Arachidi', 'Anacardi', 'Semi di girasole', 'Semi di chia', 'Noci',
  ],
  'hi': [
    'पूर्ण वसा दूध', 'ग्रीक योगर्ट', 'चेडर पनीर', 'कॉटेज चीज़', 'मोज़रेला',
    'चिकन ब्रेस्ट', 'टर्की ब्रेस्ट', 'बीफ स्टेक (सिरलोइन)', 'लीन कीमा', 'लैम्ब चॉप',
    'बीफ लिवर', 'सामन', 'सार्डिन (डिब्बाबंद)', 'टूना (पानी में, डिब्बाबंद)', 'झींगा',
    'मैकेरल', 'साबुत अंडा', 'दाल (पकी)', 'छोले (पके)', 'काली फलियाँ (पकी)',
    'सोयाबीन (पकी)', 'टोफू (कठोर)', 'पालक (पकी)', 'ब्रोकली', 'केल (पकी)',
    'शकरकंद', 'गाजर', 'लाल शिमला मिर्च', 'एडामेम', 'केला',
    'संतरा', 'एवोकाडो', 'ब्लूबेरी', 'स्ट्रॉबेरी', 'कीवी',
    'जई (सूखी)', 'क्विनोआ (पकी)', 'ब्राउन राइस (पका)', 'साबुत गेहूं की रोटी',
    'बादाम', 'कद्दू के बीज', 'मूंगफली', 'काजू', 'सूरजमुखी के बीज', 'चिया बीज', 'अखरोट',
  ],
  'nl': [
    'Volle melk', 'Griekse yoghurt', 'Cheddar', 'Cottage cheese', 'Mozzarella',
    'Kipfilet', 'Kalkoenfilet', 'Biefstuk (lende)', 'Mager rundergehakt', 'Lamskotelet',
    'Runderlever', 'Zalm', 'Sardines (blik)', 'Tonijn (blik, op water)', 'Garnalen',
    'Makreel', 'Heel ei', 'Linzen (gekookt)', 'Kikkererwten (gekookt)', 'Zwarte bonen (gekookt)',
    'Sojabonen (gekookt)', 'Tofu (stevig)', 'Spinazie (gekookt)', 'Broccoli', 'Boerenkool (gekookt)',
    'Zoete aardappel', 'Wortels', 'Rode paprika', 'Edamame', 'Banaan',
    'Sinaasappel', 'Avocado', 'Blauwe bessen', 'Aardbeien', 'Kiwi',
    'Havermout (droog)', 'Quinoa (gekookt)', 'Zilvervliesrijst (gekookt)', 'Volkorenbrood', 'Amandelen',
    'Pompoenpitten', 'Pinda\'s', 'Cashewnoten', 'Zonnebloempitten', 'Chiazaad',
    'Walnoten',
  ],
  'pl': [
    'Mleko pełnotłuste', 'Jogurt grecki', 'Ser cheddar', 'Serek wiejski', 'Mozzarella',
    'Pierś z kurczaka', 'Pierś z indyka', 'Stek wołowy (rostbef)', 'Chuda mielona wołowina', 'Kotlet jagnięcy',
    'Wątróbka wołowa', 'Łosoś', 'Sardynki (z puszki)', 'Tuńczyk (w wodzie, z puszki)', 'Krewetki',
    'Makrela', 'Całe jajko', 'Soczewica (gotowana)', 'Ciecierzyca (gotowana)', 'Czarna fasola (gotowana)',
    'Soja (gotowana)', 'Tofu (twarde)', 'Szpinak (gotowany)', 'Brokuły', 'Jarmuż (gotowany)',
    'Batat', 'Marchewka', 'Czerwona papryka', 'Edamame', 'Banan',
    'Pomarańcza', 'Awokado', 'Borówki', 'Truskawki', 'Kiwi',
    'Płatki owsiane (suche)', 'Komosa ryżowa (gotowana)', 'Brązowy ryż (gotowany)', 'Chleb pełnoziarnisty', 'Migdały',
    'Pestki dyni', 'Orzeszki ziemne', 'Orzechy nerkowca', 'Pestki słonecznika', 'Nasiona chia',
    'Orzechy włoskie',
  ],
  'sv': [
    'Standardmjölk', 'Grekisk yoghurt', 'Cheddarost', 'Keso', 'Mozzarella',
    'Kycklingbröst', 'Kalkonbröst', 'Nötbiff (ryggbiff)', 'Mager nötfärs', 'Lammkotlett',
    'Oxlever', 'Lax', 'Sardiner (konserv)', 'Tonfisk (i vatten, konserv)', 'Räkor',
    'Makrill', 'Ägg (helt)', 'Linser (kokta)', 'Kikärtor (kokta)', 'Svarta bönor (kokta)',
    'Sojabönor (kokta)', 'Tofu (fast)', 'Spenat (kokt)', 'Broccoli', 'Grönkål (kokt)',
    'Sötpotatis', 'Morötter', 'Röd paprika', 'Edamame', 'Banan',
    'Apelsin', 'Avokado', 'Blåbär', 'Jordgubbar', 'Kiwi',
    'Havregryn (torra)', 'Quinoa (kokt)', 'Fullkornsris (kokt)', 'Fullkornsbröd', 'Mandlar',
    'Pumpafrön', 'Jordnötter', 'Cashewnötter', 'Solrosfrön', 'Chiafrön',
    'Valnötter',
  ],
};

/// Returns the localized display name for a food item by its index in [foodDatabase].
String localizedFoodName(int index, String languageCode) {
  final names = _own(_foodNames, languageCode);
  if (index < 0 || index >= names.length) return foodDatabase[index]['nameKey'] as String;
  return names[index];
}

// ══════════════════════════════════════════════════════════════════════
// C) Weekly Meal Plans
// ══════════════════════════════════════════════════════════════════════

/// Returns 7-day meal plan localized for [languageCode].
/// keyNutrients are always English strings (used for chip color lookup).
List<Map<String, dynamic>> getMealPlanSuggestions(String languageCode) {
  final texts = switch (languageCode) {
    'tr' => _mealTr,
    'de' => _mealDe,
    'fr' => _mealFr,
    'es' => _mealEs,
    'pt' => _mealPt,
    'it' => _mealIt,
    'hi' => _mealHi,
    _   => _mealEn,
  };
  return List.generate(7, (i) {
    final t = texts[i];
    final k = _mealKeys[i];
    final sn = k['sn'] as List;
    return {
      'day': t[0],
      'breakfast': {'name': t[1], 'description': t[2], 'keyNutrients': k['bk']},
      'lunch':     {'name': t[3], 'description': t[4], 'keyNutrients': k['lu']},
      'dinner':    {'name': t[5], 'description': t[6], 'keyNutrients': k['di']},
      'snacks': [
        {'name': t[7],  'description': t[8],  'keyNutrients': sn[0]},
        {'name': t[9],  'description': t[10], 'keyNutrients': sn[1]},
      ],
    };
  });
}

// ── Key nutrients per day (always English for _nutrientChipColors lookup) ──
const _mealKeys = [
  {'bk': ['Calcium','Protein','Magnesium'],  'lu': ['Protein','Zinc','Iron'],         'di': ['Vitamin D','Protein','Calcium'],    'sn': [['Calcium','Protein'],      ['Zinc','Magnesium']]},
  {'bk': ['Protein','Vitamin D','Calcium'],  'lu': ['Protein','L-Arginine','Iron'],   'di': ['Zinc','Protein','Vitamin A'],       'sn': [['Magnesium','Protein'],    ['Calcium','Phosphorus']]},
  {'bk': ['Calcium','Iron','Protein'],       'lu': ['Iron','Protein','Phosphorus'],   'di': ['Protein','Calcium','Zinc'],         'sn': [['Protein','Vitamin D'],    ['Zinc','Magnesium']]},
  {'bk': ['Protein','Calcium','Phosphorus'], 'lu': ['Protein','Vitamin D','Vitamin A'],'di': ['Zinc','Iron','Calcium'],           'sn': [['Protein','L-Arginine'],   ['Calcium','Magnesium']]},
  {'bk': ['Protein','Vitamin D','Magnesium'],'lu': ['Iron','Zinc','Vitamin A'],        'di': ['Vitamin D','Protein','Calcium'],   'sn': [['Calcium','Protein'],      ['Magnesium','Vitamin A']]},
  {'bk': ['Protein','Calcium','Vitamin D'],  'lu': ['Protein','Zinc','Calcium'],      'di': ['Iron','Protein','Phosphorus'],      'sn': [['Calcium','Vitamin D'],    ['Zinc','Magnesium']]},
  {'bk': ['Protein','Calcium','Vitamin A'],  'lu': ['Zinc','Protein','Vitamin A'],    'di': ['Vitamin D','Protein','L-Arginine'], 'sn': [['Protein','Calcium'],      ['Magnesium','L-Arginine']]},
];

// ── Meal text: [day, bk_name, bk_desc, lu_name, lu_desc, di_name, di_desc, sn0_name, sn0_desc, sn1_name, sn1_desc] ──

const _mealEn = [
  ['Monday','Power Oatmeal Bowl','Oats cooked with milk, topped with banana slices, almonds, chia seeds, and a drizzle of honey.','Grilled Chicken & Quinoa Salad','Grilled chicken breast over quinoa with spinach, cherry tomatoes, red bell pepper, and lemon-olive oil dressing.','Salmon with Sweet Potato & Broccoli','Baked salmon fillet served with roasted sweet potato wedges and steamed broccoli.','Greek Yogurt & Berries','Plain Greek yogurt with blueberries and a handful of walnuts.','Pumpkin Seed Mix','A small handful of pumpkin seeds and dark chocolate chips.'],
  ['Tuesday','Scrambled Eggs on Whole Wheat Toast','Three scrambled eggs on two slices of whole wheat toast, served with a glass of fortified orange juice.','Turkey & Black Bean Wrap','Whole wheat wrap filled with sliced turkey breast, black beans, avocado, lettuce, and salsa.','Beef Stir-Fry with Brown Rice','Lean beef strips stir-fried with broccoli, bell peppers, and carrots, served over brown rice.','Banana & Peanut Butter','One banana with two tablespoons of natural peanut butter.','Cheese & Crackers','Cheddar cheese slices with whole grain crackers.'],
  ['Wednesday','Smoothie Bowl','Blended spinach, banana, Greek yogurt, and milk, topped with granola, strawberries, and sunflower seeds.','Lentil Soup with Whole Wheat Bread','Hearty red lentil soup with carrots, celery, and cumin, served with a slice of whole wheat bread.','Grilled Chicken with Kale & Potatoes','Herb-grilled chicken thighs with sauteed kale and roasted baby potatoes.','Hard-Boiled Eggs','Two hard-boiled eggs with a pinch of salt and pepper.','Trail Mix','Almonds, cashews, pumpkin seeds, and dried cranberries.'],
  ['Thursday','Cottage Cheese Pancakes','Pancakes made with cottage cheese, oats, and eggs, topped with fresh berries and a drizzle of maple syrup.','Tuna Salad Sandwich','Canned tuna mixed with Greek yogurt, celery, and mustard on whole wheat bread, with a side of carrot sticks.','Lamb Chops with Quinoa & Spinach','Pan-seared lamb chops served with quinoa pilaf and garlic sauteed spinach.','Edamame','Steamed edamame pods lightly salted.','Milk & Dark Chocolate','A glass of warm milk with a small square of dark chocolate.'],
  ['Friday','Avocado Toast with Eggs','Two slices of whole wheat toast with mashed avocado, a poached egg on each, and a sprinkle of chia seeds.','Chickpea & Vegetable Curry','Chickpeas cooked in a tomato-coconut curry sauce with sweet potato and spinach, served with brown rice.','Baked Mackerel with Roasted Vegetables','Whole baked mackerel seasoned with lemon and herbs, served with roasted broccoli, carrots, and red onion.','Yogurt Parfait','Layered Greek yogurt, granola, and kiwi slices.','Almond Butter on Apple Slices','Sliced apple with a tablespoon of almond butter.'],
  ['Saturday','Protein Omelet','Three-egg omelet filled with mozzarella, spinach, and mushrooms, served with a glass of milk.','Grilled Shrimp Tacos','Corn tortillas with grilled shrimp, avocado, cabbage slaw, and lime-cilantro sauce.','Chicken & Lentil Stew','Slow-cooked chicken thighs with lentils, carrots, celery, and tomatoes, served with whole wheat bread.','Sardines on Toast','Canned sardines on a slice of whole wheat toast with lemon.','Mixed Nuts','A handful of almonds, cashews, and walnuts.'],
  ['Sunday','French Toast with Berries','Whole wheat French toast dipped in egg and milk, topped with strawberries, blueberries, and a dollop of Greek yogurt.','Beef Burger with Sweet Potato Fries','Homemade lean beef patty on a whole wheat bun with lettuce, tomato, and cheese, with baked sweet potato fries on the side.','Baked Salmon with Quinoa & Edamame','Teriyaki-glazed baked salmon over quinoa, with steamed edamame and a side of sauteed spinach.','Cottage Cheese & Pineapple','Cottage cheese with pineapple chunks and a drizzle of honey.','Peanut Butter Banana Bites','Banana slices with peanut butter, topped with chia seeds.'],
];

const _mealTr = [
  ['Pazartesi','Güçlü Yulaf Kasesi','Sütle pişirilmiş yulaf, üzerine muz dilimleri, badem, chia tohumu ve bir damla bal eklenmiş.','Izgaralı Tavuk & Kinoa Salatası','Ispanak, kiraz domates, kırmızı biber ve limon-zeytinyağı sosuyla kinoa üzerinde ızgara tavuk göğsü.','Somon ile Tatlı Patates & Brokoli','Fırınlanmış somon fileto, kızarmış tatlı patates dilimleri ve buharda pişirilmiş brokoli ile servis edilir.','Yunan Yoğurdu & Meyve','Yaban mersini ve bir avuç cevizle sade Yunan yoğurdu.','Kabak Çekirdeği Karışımı','Küçük bir avuç kabak çekirdeği ve bitter çikolata parçaları.'],
  ['Salı','Tam Buğday Tost Üzerine Çırpılmış Yumurta','İki dilim tam buğday tostu üzerine üç çırpılmış yumurta, bir bardak zenginleştirilmiş portakal suyuyla servis edilir.','Hindi & Siyah Fasulye Dürümü','Dilimlenmiş hindi göğsü, siyah fasulye, avokado, marul ve salsa ile dolu tam buğday dürümü.','Esmer Pirinçli Sığır Kavurması','Brokoli, biber ve havuçla birlikte kavrulan sığır eti şeritleri, esmer pirinç üzerinde servis edilir.','Muz & Fıstık Ezmesi','Bir muz ve iki yemek kaşığı doğal fıstık ezmesi.','Peynir & Kraker','Tam tahıllı krakerlerle çedar peyniri dilimleri.'],
  ['Çarşamba','Smoothie Kasesi','Ispanak, muz, Yunan yoğurdu ve süt karışımı, granola, çilek ve ay çiçeği tohumu ile süslenmiş.','Tam Buğday Ekmeğiyle Mercimek Çorbası','Havuç, kereviz ve kimyon ile pişirilmiş kırmızı mercimek çorbası, bir dilim tam buğday ekmeğiyle servis edilir.','Izgaralı Tavuk, Karalahana & Patates','Sote karalahana ve kızarmış bebek patatesle servis edilen otlu ızgara tavuk budu.','Haşlanmış Yumurta','Bir tutam tuz ve karabiberle iki haşlanmış yumurta.','Yol Karışımı','Badem, kaju, kabak çekirdeği ve kurutulmuş kızılcık.'],
  ['Perşembe','Süzme Peynirli Pankek','Süzme peynir, yulaf ve yumurtadan yapılan pankekler, taze meyve ve bir damla akçaağaç şurubuyla servis edilir.','Ton Balıklı Sandviç','Yunan yoğurdu, kereviz ve hardalla hazırlanmış konserve ton balığı, tam buğday ekmeğinde, yanında havuç çubukları.','Kuzu Pirzola, Kinoa & Ispanak','Kinoa pilavı ve sarımsaklı sote ıspanakla servis edilen tavada kızartılmış kuzu pirzola.','Edamame','Hafifçe tuzlanmış buharda pişirilmiş edamame.','Süt & Bitter Çikolata','Bir bardak ılık süt ve küçük bir parça bitter çikolata.'],
  ['Cuma','Yumurtalı Avokado Toast','İki dilim tam buğday tostu üzerine ezilmiş avokado, her birinin üzerinde bir poşe yumurta ve chia tohumu serpilmiş.','Nohut & Sebze Köri','Tatlı patates ve ıspanaklı domates-hindistancevizi köri sosunda pişirilmiş nohut, esmer pirinçle servis edilir.','Fırınlanmış Uskumru ile Kızarmış Sebzeler','Limon ve otlarla baharatlanmış bütün fırınlanmış uskumru, kızarmış brokoli, havuç ve kırmızı soğanla servis edilir.','Yoğurt Parfesi','Katmanlanmış Yunan yoğurdu, granola ve kivi dilimleri.','Elma Dilimli Badem Ezmesi','Dilimlenmiş elma ve bir yemek kaşığı badem ezmesi.'],
  ['Cumartesi','Protein Omlet','Mozarella, ıspanak ve mantarla dolu üç yumurtalı omlet, bir bardak sütle servis edilir.','Izgaralı Karides Taco','Izgara karides, avokado, lahana salatası ve lime-kişniş sosu ile mısır tortillas.','Tavuk & Mercimek Güveci','Mercimek, havuç, kereviz ve domateste yavaş pişirilmiş tavuk budu, tam buğday ekmeğiyle servis edilir.','Tost Üstü Sardalya','Limonla tam buğday tostu üzerinde konserve sardalya.','Karışık Kuruyemiş','Bir avuç badem, kaju ve ceviz.'],
  ['Pazar','Meyveli Fransız Tostu','Yumurta ve süte batırılmış tam buğday Fransız tostu, çilek, yaban mersimi ve bir kaşık Yunan yoğurduyla servis edilir.','Tatlı Patates Kızartmalı Hamburger','Tam buğday ekmeğinde marul, domates ve peynirli ev yapımı sığır köftesi, yanında fırınlanmış tatlı patates kızartması.','Fırınlanmış Somon, Kinoa & Edamame','Kinoasının üzerinde teriyaki soslu fırınlanmış somon, buharda pişirilmiş edamame ve sote ıspanak.','Süzme Peynir & Ananas','Ananas parçaları ve bir damla balla süzme peynir.','Fıstık Ezmalı Muz Atıştırmalıkları','Fıstık ezmeli muz dilimleri, üzerine chia tohumu serpilmiş.'],
];

const _mealDe = [
  ['Montag','Kraftvoller Haferbrei','Hafer mit Milch gekocht, belegt mit Bananenscheiben, Mandeln, Chiasamen und einem Spritzer Honig.','Gegrilltes Hähnchen & Quinoa-Salat','Gegrillte Hähnchenbrust auf Quinoa mit Spinat, Kirschtomaten, rotem Paprika und Zitronen-Olivenöl-Dressing.','Lachs mit Süßkartoffel & Brokkoli','Gebackenes Lachsfilet serviert mit gerösteten Süßkartoffelspalten und gedämpftem Brokkoli.','Griechischer Joghurt & Beeren','Naturjoghurt mit Blaubeeren und einer Handvoll Walnüsse.','Kürbiskern-Mix','Eine kleine Handvoll Kürbiskerne und dunkle Schokoladenstückchen.'],
  ['Dienstag','Rührei auf Vollkorntoast','Drei Rühreier auf zwei Scheiben Vollkorntoast, serviert mit einem Glas angereichertem Orangensaft.','Puten- & Schwarzbohnen-Wrap','Vollkorn-Wrap gefüllt mit geschnittener Putenbrust, schwarzen Bohnen, Avocado, Salat und Salsa.','Rinderstir-Fry mit Braunem Reis','Magere Rindfleischstreifen mit Brokkoli, Paprika und Karotten angebraten, auf braunem Reis serviert.','Banane & Erdnussbutter','Eine Banane mit zwei Esslöffeln natürlicher Erdnussbutter.','Käse & Cracker','Cheddar-Käsescheiben mit Vollkorncrackern.'],
  ['Mittwoch','Smoothie-Bowl','Gemischter Spinat, Banane, griechischer Joghurt und Milch, belegt mit Granola, Erdbeeren und Sonnenblumenkernen.','Linsensuppe mit Vollkornbrot','Herzhafte rote Linsensuppe mit Karotten, Sellerie und Kreuzkümmel, mit einer Scheibe Vollkornbrot.','Gegrilltes Hähnchen mit Grünkohl & Kartoffeln','Kräuter-gegrillte Hähnchenschenkel mit sautiertem Grünkohl und gerösteten Babykartoffeln.','Hartgekochte Eier','Zwei hartgekochte Eier mit einer Prise Salz und Pfeffer.','Trail-Mix','Mandeln, Cashews, Kürbiskerne und getrocknete Cranberries.'],
  ['Donnerstag','Hüttenkäse-Pfannkuchen','Pfannkuchen aus Hüttenkäse, Haferflocken und Eiern, belegt mit frischen Beeren und Ahornsirup.','Thunfisch-Sandwich','Dosenthunfisch mit griechischem Joghurt, Sellerie und Senf auf Vollkornbrot, mit Karottenstäbchen.','Lammkoteletts mit Quinoa & Spinat','In der Pfanne gebratene Lammkoteletts mit Quinoa-Pilaf und Knoblauch-Spinat.','Edamame','Gedämpfte Edamame-Schoten leicht gesalzen.','Milch & Dunkle Schokolade','Ein Glas warme Milch mit einem kleinen Stück dunkler Schokolade.'],
  ['Freitag','Avocado-Toast mit Eiern','Zwei Scheiben Vollkorntoast mit pürierter Avocado, je einem pochierten Ei obenauf und Chiasamen.','Kichererbsen- & Gemüse-Curry','Kichererbsen in Tomaten-Kokosnuss-Currysauce mit Süßkartoffel und Spinat, auf braunem Reis.','Gebackene Makrele mit Röstgemüse','Ganze gebackene Makrele mit Zitrone und Kräutern, mit geröstetem Brokkoli, Karotten und roter Zwiebel.','Joghurt-Parfait','Geschichteter griechischer Joghurt, Granola und Kiwi-Scheiben.','Mandelbutter auf Apfelscheiben','Apfelscheiben mit einem Esslöffel Mandelbutter.'],
  ['Samstag','Protein-Omelett','Drei-Ei-Omelett gefüllt mit Mozzarella, Spinat und Champignons, mit einem Glas Milch.','Gegrillte Garnelen-Tacos','Maistortillas mit gegrillten Garnelen, Avocado, Krautsalat und Limetten-Koriander-Sauce.','Hähnchen- & Linsen-Eintopf','Langsam geschmorte Hähnchenschenkel mit Linsen, Karotten, Sellerie und Tomaten, mit Vollkornbrot.','Sardinen auf Toast','Dosensardinen auf einer Scheibe Vollkorntoast mit Zitrone.','Gemischte Nüsse','Eine Handvoll Mandeln, Cashews und Walnüsse.'],
  ['Sonntag','French Toast mit Beeren','Vollkorn-French-Toast in Ei und Milch getaucht, mit Erdbeeren, Blaubeeren und einem Klecks griechischen Joghurts.','Rinderburger mit Süßkartoffel-Pommes','Selbstgemachtes mageres Rinderpastetchen auf einem Vollkornbrötchen mit Salat, Tomate und Käse, mit Süßkartoffel-Pommes.','Gebackener Lachs mit Quinoa & Edamame','Teriyaki-glasierter Lachs auf Quinoa, mit gedämpftem Edamame und sautiertem Spinat.','Hüttenkäse & Ananas','Hüttenkäse mit Ananassstücken und einem Spritzer Honig.','Erdnussbutter-Bananen-Häppchen','Bananenscheiben mit Erdnussbutter, belegt mit Chiasamen.'],
];

const _mealFr = [
  ['Lundi','Bol de Flocons d\'Avoine Énergisant','Flocons d\'avoine cuits avec du lait, garnis de rondelles de banane, d\'amandes, de graines de chia et d\'un filet de miel.','Salade Poulet Grillé & Quinoa','Blanc de poulet grillé sur quinoa avec épinards, tomates cerises, poivron rouge et vinaigrette citron-huile d\'olive.','Saumon avec Patate Douce & Brocoli','Filet de saumon au four avec des quartiers de patate douce rôtis et du brocoli à la vapeur.','Yaourt Grec & Baies','Yaourt grec nature avec des myrtilles et une poignée de noix.','Mélange de Graines de Courge','Une petite poignée de graines de courge et des pépites de chocolat noir.'],
  ['Mardi','Œufs Brouillés sur Pain Complet','Trois œufs brouillés sur deux tranches de pain complet grillé, servis avec un verre de jus d\'orange enrichi.','Wrap Dinde & Haricots Noirs','Wrap de blé complet garni de tranches de dinde, haricots noirs, avocat, salade et salsa.','Bœuf Sauté au Riz Complet','Lanières de bœuf maigre sautées avec brocoli, poivrons et carottes, servies sur du riz complet.','Banane & Beurre de Cacahuète','Une banane avec deux cuillères à soupe de beurre de cacahuète naturel.','Fromage & Crackers','Tranches de cheddar avec des crackers aux céréales complètes.'],
  ['Mercredi','Bol Smoothie','Mélange d\'épinards, banane, yaourt grec et lait, garni de granola, fraises et graines de tournesol.','Soupe de Lentilles avec Pain Complet','Soupe de lentilles rouges avec carottes, céleri et cumin, servie avec une tranche de pain complet.','Poulet Grillé avec Chou Frisé & Pommes de Terre','Cuisses de poulet grillées aux herbes avec chou frisé sauté et pommes de terre nouvelles rôties.','Œufs Durs','Deux œufs durs avec une pincée de sel et de poivre.','Mix de Randonnée','Amandes, noix de cajou, graines de courge et canneberges séchées.'],
  ['Jeudi','Pancakes au Fromage Blanc','Pancakes préparés avec du fromage blanc, de l\'avoine et des œufs, garnis de baies fraîches et d\'un filet de sirop d\'érable.','Sandwich Salade de Thon','Thon en boîte mélangé avec yaourt grec, céleri et moutarde sur pain complet, avec des bâtonnets de carottes.','Côtelettes d\'Agneau avec Quinoa & Épinards','Côtelettes d\'agneau poêlées servies avec du quinoa pilaf et des épinards sautés à l\'ail.','Edamame','Gousses d\'edamame à la vapeur légèrement salées.','Lait & Chocolat Noir','Un verre de lait chaud avec un petit carré de chocolat noir.'],
  ['Vendredi','Toast Avocat aux Œufs','Deux tranches de pain complet grillé avec de l\'avocat écrasé, un œuf poché sur chacune et des graines de chia.','Curry Pois Chiches & Légumes','Pois chiches dans une sauce curry tomate-coco avec patate douce et épinards, servis avec du riz complet.','Maquereau au Four avec Légumes Rôtis','Maquereau entier au four assaisonné citron-herbes, servi avec brocoli, carottes et oignon rouge rôtis.','Parfait au Yaourt','Yaourt grec, granola et tranches de kiwi en couches.','Beurre d\'Amande sur Tranches de Pomme','Pomme tranchée avec une cuillère à soupe de beurre d\'amande.'],
  ['Samedi','Omelette Protéinée','Omelette de trois œufs garnie de mozzarella, épinards et champignons, servie avec un verre de lait.','Tacos aux Crevettes Grillées','Tortillas de maïs avec crevettes grillées, avocat, salade de chou et sauce citron vert-coriandre.','Ragoût de Poulet & Lentilles','Cuisses de poulet mijotées avec lentilles, carottes, céleri et tomates, servies avec pain complet.','Sardines sur Toast','Sardines en boîte sur une tranche de pain complet avec du citron.','Mélange de Noix','Une poignée d\'amandes, noix de cajou et noix.'],
  ['Dimanche','Pain Perdu aux Baies','Pain complet perdu trempé dans l\'œuf et le lait, garni de fraises, myrtilles et une cuillerée de yaourt grec.','Burger de Bœuf avec Frites de Patate Douce','Steak haché maigre maison sur un pain complet avec salade, tomate et fromage, avec des frites de patate douce au four.','Saumon Glacé au Four avec Quinoa & Edamame','Saumon au four glacé au teriyaki sur quinoa, avec edamame vapeur et épinards sautés.','Fromage Blanc & Ananas','Fromage blanc avec morceaux d\'ananas et un filet de miel.','Bouchées Banane-Beurre de Cacahuète','Rondelles de banane avec beurre de cacahuète, parsemées de graines de chia.'],
];

const _mealEs = [
  ['Lunes','Tazón de Avena Energético','Avena cocida con leche, cubierta con rodajas de plátano, almendras, semillas de chía y un chorrito de miel.','Ensalada de Pollo a la Parrilla & Quinoa','Pechuga de pollo a la parrilla sobre quinoa con espinacas, tomates cherry, pimiento rojo y aliño de limón-aceite de oliva.','Salmón con Batata & Brócoli','Filete de salmón al horno con gajos de batata asada y brócoli al vapor.','Yogur Griego & Frutos Rojos','Yogur griego natural con arándanos y un puñado de nueces.','Mezcla de Semillas de Calabaza','Un pequeño puñado de semillas de calabaza y pepitas de chocolate negro.'],
  ['Martes','Huevos Revueltos en Tostada Integral','Tres huevos revueltos sobre dos tostadas integrales, servidos con un vaso de zumo de naranja enriquecido.','Wrap de Pavo & Frijoles Negros','Wrap integral relleno de pechuga de pavo en lonchas, frijoles negros, aguacate, lechuga y salsa.','Salteado de Ternera con Arroz Integral','Tiras de ternera magra salteada con brócoli, pimientos y zanahorias, servidas sobre arroz integral.','Plátano & Mantequilla de Cacahuete','Un plátano con dos cucharadas de mantequilla de cacahuete natural.','Queso & Galletas','Lonchas de queso cheddar con galletas de cereales integrales.'],
  ['Miércoles','Bol de Smoothie','Mezcla de espinacas, plátano, yogur griego y leche, cubierta con granola, fresas y semillas de girasol.','Sopa de Lentejas con Pan Integral','Contundente sopa de lentejas rojas con zanahorias, apio y comino, servida con una rebanada de pan integral.','Pollo a la Parrilla con Kale & Patatas','Muslos de pollo a la parrilla con hierbas, kale salteado y patatas nuevas asadas.','Huevos Duros','Dos huevos duros con una pizca de sal y pimienta.','Mix de Frutos Secos','Almendras, anacardos, semillas de calabaza y arándanos secos.'],
  ['Jueves','Tortitas de Requesón','Tortitas hechas con requesón, avena y huevos, cubiertas con frutos rojos frescos y sirope de arce.','Sándwich de Ensalada de Atún','Atún en lata mezclado con yogur griego, apio y mostaza en pan integral, con palitos de zanahoria.','Chuletas de Cordero con Quinoa & Espinacas','Chuletas de cordero a la sartén con pilaf de quinoa y espinacas salteadas con ajo.','Edamame','Vainas de edamame al vapor ligeramente saladas.','Leche & Chocolate Negro','Un vaso de leche caliente con un pequeño trozo de chocolate negro.'],
  ['Viernes','Tostada de Aguacate con Huevos','Dos tostadas integrales con aguacate aplastado, un huevo escalfado en cada una y semillas de chía.','Curry de Garbanzos & Verduras','Garbanzos en salsa de curry de tomate y coco con batata y espinacas, servidos con arroz integral.','Caballa al Horno con Verduras Asadas','Caballa entera al horno sazonada con limón y hierbas, con brócoli, zanahorias y cebolla roja asados.','Parfait de Yogur','Capas de yogur griego, granola y rodajas de kiwi.','Mantequilla de Almendras sobre Rodajas de Manzana','Rodajas de manzana con una cucharada de mantequilla de almendras.'],
  ['Sábado','Tortilla Proteica','Tortilla de tres huevos rellena de mozzarella, espinacas y champiñones, servida con un vaso de leche.','Tacos de Gambas a la Parrilla','Tortillas de maíz con gambas a la parrilla, aguacate, ensalada de col y salsa de lima-cilantro.','Estofado de Pollo & Lentejas','Muslos de pollo cocinados a fuego lento con lentejas, zanahorias, apio y tomates, con pan integral.','Sardinas en Tostada','Sardinas en lata sobre una tostada integral con limón.','Frutos Secos Variados','Un puñado de almendras, anacardos y nueces.'],
  ['Domingo','Tostada Francesa con Frutos Rojos','Tostada francesa integral bañada en huevo y leche, cubierta con fresas, arándanos y una cucharada de yogur griego.','Hamburguesa de Ternera con Patatas de Batata','Hamburguesa casera de ternera magra en pan integral con lechuga, tomate y queso, con patatas de batata al horno.','Salmón al Horno con Quinoa & Edamame','Salmón al horno glaseado con teriyaki sobre quinoa, con edamame al vapor y espinacas salteadas.','Requesón & Piña','Requesón con trozos de piña y un chorrito de miel.','Bocados de Plátano con Mantequilla de Cacahuete','Rodajas de plátano con mantequilla de cacahuete, cubiertas con semillas de chía.'],
];

const _mealPt = [
  ['Segunda-feira','Tigela de Aveia Energizante','Aveia cozida com leite, coberta com rodelas de banana, amêndoas, sementes de chia e um fio de mel.','Salada de Frango Grelhado & Quinoa','Peito de frango grelhado sobre quinoa com espinafre, tomates cereja, pimentão vermelho e molho de limão-azeite.','Salmão com Batata Doce & Brócolis','Filé de salmão assado com palitos de batata doce assados e brócolis no vapor.','Iogurte Grego & Frutas Vermelhas','Iogurte grego natural com mirtilos e um punhado de nozes.','Mix de Sementes de Abóbora','Um pequeno punhado de sementes de abóbora e pedaços de chocolate amargo.'],
  ['Terça-feira','Ovos Mexidos em Torrada Integral','Três ovos mexidos em duas fatias de torrada integral, servidos com um copo de suco de laranja enriquecido.','Wrap de Peru & Feijão Preto','Wrap integral recheado com peito de peru fatiado, feijão preto, abacate, alface e molho.','Salteado de Carne com Arroz Integral','Tiras de carne magra salteadas com brócolis, pimentões e cenouras, servidas sobre arroz integral.','Banana & Manteiga de Amendoim','Uma banana com duas colheres de sopa de manteiga de amendoim natural.','Queijo & Biscoitos','Fatias de queijo cheddar com biscoitos de grãos integrais.'],
  ['Quarta-feira','Tigela de Smoothie','Mistura de espinafre, banana, iogurte grego e leite, coberta com granola, morangos e sementes de girassol.','Sopa de Lentilhas com Pão Integral','Sopa de lentilha vermelha com cenouras, aipo e cominho, servida com uma fatia de pão integral.','Frango Grelhado com Couve & Batatas','Coxas de frango grelhadas com ervas, couve refogada e batatas novas assadas.','Ovos Cozidos','Dois ovos cozidos com uma pitada de sal e pimenta.','Mix de Frutas e Sementes','Amêndoas, castanhas de caju, sementes de abóbora e cranberries secos.'],
  ['Quinta-feira','Panquecas de Ricota','Panquecas feitas com ricota, aveia e ovos, cobertas com frutas frescas e um fio de xarope de bordo.','Sanduíche de Salada de Atum','Atum enlatado misturado com iogurte grego, aipo e mostarda no pão integral, com palitos de cenoura.','Costeletas de Cordeiro com Quinoa & Espinafre','Costeletas de cordeiro grelhadas na frigideira com pilaf de quinoa e espinafre refogado com alho.','Edamame','Vagens de edamame cozidas no vapor levemente salgadas.','Leite & Chocolate Amargo','Um copo de leite morno com um pequeno quadrado de chocolate amargo.'],
  ['Sexta-feira','Torrada de Abacate com Ovos','Duas torradas integrais com abacate amassado, um ovo pochê em cada uma e sementes de chia.','Curry de Grão-de-Bico & Legumes','Grão-de-bico em molho de curry de tomate e coco com batata doce e espinafre, servido com arroz integral.','Cavalinha Assada com Legumes Assados','Cavalinha inteira assada temperada com limão e ervas, com brócolis, cenouras e cebola roxa assados.','Parfait de Iogurte','Camadas de iogurte grego, granola e fatias de kiwi.','Manteiga de Amêndoa em Fatias de Maçã','Fatias de maçã com uma colher de sopa de manteiga de amêndoa.'],
  ['Sábado','Omelete Proteica','Omelete de três ovos recheada com mussarela, espinafre e cogumelos, servida com um copo de leite.','Tacos de Camarão Grelhado','Tortilhas de milho com camarão grelhado, abacate, coleslaw e molho de limão-coentro.','Ensopado de Frango & Lentilhas','Coxas de frango cozidas lentamente com lentilhas, cenouras, aipo e tomates, com pão integral.','Sardinhas na Torrada','Sardinhas enlatadas em uma fatia de torrada integral com limão.','Mix de Castanhas','Um punhado de amêndoas, castanhas de caju e nozes.'],
  ['Domingo','Rabanada com Frutas Vermelhas','Rabanada integral mergulhada em ovo e leite, coberta com morangos, mirtilos e uma colherada de iogurte grego.','Hambúrguer de Carne com Batatas Fritas de Batata Doce','Hambúrguer caseiro de carne magra em pão integral com alface, tomate e queijo, com batatas fritas de batata doce assadas.','Salmão Assado com Quinoa & Edamame','Salmão assado com glaze de teriyaki sobre quinoa, com edamame no vapor e espinafre refogado.','Ricota & Abacaxi','Ricota com pedaços de abacaxi e um fio de mel.','Bolinhos de Banana com Manteiga de Amendoim','Fatias de banana com manteiga de amendoim, cobertas com sementes de chia.'],
];

const _mealIt = [
  ['Lunedì','Ciotola di Avena Energetica','Avena cotta con latte, guarnita con rondelle di banana, mandorle, semi di chia e un filo di miele.','Insalata di Pollo Grigliato & Quinoa','Petto di pollo grigliato su quinoa con spinaci, pomodori ciliegini, peperone rosso e condimento limone-olio d\'oliva.','Salmone con Patata Dolce & Broccoli','Filetto di salmone al forno con spicchi di patata dolce arrosto e broccoli al vapore.','Yogurt Greco & Frutti di Bosco','Yogurt greco naturale con mirtilli e una manciata di noci.','Mix di Semi di Zucca','Una piccola manciata di semi di zucca e gocce di cioccolato fondente.'],
  ['Martedì','Uova Strapazzate su Pane Integrale Tostato','Tre uova strapazzate su due fette di pane integrale tostato, servite con un bicchiere di succo d\'arancia arricchito.','Wrap di Tacchino & Fagioli Neri','Wrap integrale ripieno di fettine di tacchino, fagioli neri, avocado, lattuga e salsa.','Manzo Saltato con Riso Integrale','Strisce di manzo magro saltate con broccoli, peperoni e carote, servite su riso integrale.','Banana & Burro di Arachidi','Una banana con due cucchiai di burro di arachidi naturale.','Formaggio & Crackers','Fettine di cheddar con crackers ai cereali integrali.'],
  ['Mercoledì','Ciotola Smoothie','Frullato di spinaci, banana, yogurt greco e latte, guarnito con granola, fragole e semi di girasole.','Zuppa di Lenticchie con Pane Integrale','Ricca zuppa di lenticchie rosse con carote, sedano e cumino, servita con una fetta di pane integrale.','Pollo Grigliato con Cavolo Riccio & Patate','Cosce di pollo grigliate alle erbe con cavolo riccio saltato e patate novelle arrosto.','Uova Sode','Due uova sode con un pizzico di sale e pepe.','Trail Mix','Mandorle, anacardi, semi di zucca e mirtilli rossi essiccati.'],
  ['Giovedì','Pancake alla Ricotta','Pancake preparati con ricotta, avena e uova, guarniti con frutti di bosco freschi e un filo di sciroppo d\'acero.','Sandwich di Insalata di Tonno','Tonno in scatola mescolato con yogurt greco, sedano e senape su pane integrale, con bastoncini di carota.','Costolette d\'Agnello con Quinoa & Spinaci','Costolette d\'agnello in padella servite con pilaf di quinoa e spinaci saltati all\'aglio.','Edamame','Baccelli di edamame al vapore leggermente salati.','Latte & Cioccolato Fondente','Un bicchiere di latte caldo con un piccolo quadratino di cioccolato fondente.'],
  ['Venerdì','Toast all\'Avocado con Uova','Due fette di pane integrale tostato con avocado schiacciato, un uovo in camicia su ciascuna e semi di chia.','Curry di Ceci & Verdure','Ceci in salsa curry pomodoro-cocco con patata dolce e spinaci, serviti con riso integrale.','Sgombro al Forno con Verdure Arrosto','Sgombro intero al forno condito con limone ed erbe, con broccoli, carote e cipolla rossa arrosto.','Parfait allo Yogurt','Yogurt greco, granola e fettine di kiwi a strati.','Burro di Mandorle su Fettine di Mela','Fettine di mela con un cucchiaio di burro di mandorle.'],
  ['Sabato','Frittata Proteica','Frittata di tre uova ripiena di mozzarella, spinaci e funghi, servita con un bicchiere di latte.','Tacos di Gamberi Grigliati','Tortillas di mais con gamberi grigliati, avocado, insalata di cavolo e salsa lime-coriandolo.','Stufato di Pollo & Lenticchie','Cosce di pollo cotte lentamente con lenticchie, carote, sedano e pomodori, con pane integrale.','Sardine su Toast','Sardine in scatola su una fetta di pane integrale tostato con limone.','Frutta Secca Mista','Una manciata di mandorle, anacardi e noci.'],
  ['Domenica','French Toast ai Frutti di Bosco','French toast integrale immerso in uovo e latte, guarnito con fragole, mirtilli e un cucchiaio di yogurt greco.','Burger di Manzo con Patatine di Patata Dolce','Hamburger casalingo di manzo magro su panino integrale con lattuga, pomodoro e formaggio, con patatine di patata dolce al forno.','Salmone al Forno con Quinoa & Edamame','Salmone al forno glassato al teriyaki su quinoa, con edamame al vapore e spinaci saltati.','Ricotta & Ananas','Ricotta con pezzi di ananas e un filo di miele.','Bocconcini Banana & Burro di Arachidi','Fettine di banana con burro di arachidi, cosparse di semi di chia.'],
];

const _mealHi = [
  ['सोमवार','पावर ओटमील बाउल','दूध में पकाए ओट्स, केले के टुकड़े, बादाम, चिया बीज और शहद की बूंद से सजाए गए।','ग्रिल्ड चिकन & क्विनोआ सलाद','पालक, चेरी टोमेटो, लाल शिमला मिर्च और नींबू-जैतून तेल ड्रेसिंग के साथ क्विनोआ पर ग्रिल्ड चिकन ब्रेस्ट।','सामन के साथ शकरकंद & ब्रोकली','बेक्ड सामन फिलेट, भुनी शकरकंद और भाप में पकी ब्रोकली के साथ परोसा गया।','ग्रीक योगर्ट & बेरीज','ब्लूबेरी और मुट्ठी भर अखरोट के साथ सादा ग्रीक योगर्ट।','कद्दू बीज मिक्स','एक छोटी मुट्ठी कद्दू के बीज और डार्क चॉकलेट चिप्स।'],
  ['मंगलवार','होल व्हीट टोस्ट पर स्क्रैम्बल्ड एग्स','दो होल व्हीट टोस्ट पर तीन स्क्रैम्बल्ड अंडे, एक गिलास फोर्टिफाइड ऑरेंज जूस के साथ।','टर्की & ब्लैक बीन रैप','होल व्हीट रैप में टर्की ब्रेस्ट स्लाइस, काले राजमा, एवोकाडो, लेट्यूस और साल्सा भरा हुआ।','बीफ स्टर-फ्राय विद ब्राउन राइस','ब्रोकली, शिमला मिर्च और गाजर के साथ भुनी बीफ स्ट्रिप्स, ब्राउन राइस के साथ परोसी गई।','केला & पीनट बटर','एक केला और दो चम्मच प्राकृतिक पीनट बटर।','चीज़ & क्रैकर्स','होल ग्रेन क्रैकर्स के साथ चेडर चीज़ स्लाइस।'],
  ['बुधवार','स्मूदी बाउल','पालक, केला, ग्रीक योगर्ट और दूध का मिश्रण, ग्रेनोला, स्ट्रॉबेरी और सूरजमुखी के बीज से सजाया गया।','होल व्हीट ब्रेड के साथ मसूर दाल सूप','गाजर, अजवायन और जीरे के साथ हार्दिक लाल मसूर दाल सूप, होल व्हीट ब्रेड के साथ।','केल & आलू के साथ ग्रिल्ड चिकन','हर्ब ग्रिल्ड चिकन थाइज़, सौटे केल और भुने बेबी आलू के साथ।','उबले अंडे','एक चुटकी नमक और काली मिर्च के साथ दो उबले अंडे।','ट्रेल मिक्स','बादाम, काजू, कद्दू के बीज और सूखे क्रैनबेरी।'],
  ['गुरुवार','कॉटेज चीज़ पैनकेक','कॉटेज चीज़, ओट्स और अंडों से बने पैनकेक, ताजे जामुन और मेपल सिरप की बूंद से सजाए गए।','टूना सलाद सैंडविच','होल व्हीट ब्रेड पर ग्रीक योगर्ट, अजवायन और सरसों के साथ मिली डिब्बाबंद टूना, गाजर स्टिक के साथ।','क्विनोआ & पालक के साथ लैम्ब चॉप्स','क्विनोआ पिलाफ और लहसुनी सौटे पालक के साथ परोसे गए पैन-सियर्ड लैम्ब चॉप्स।','एडामेम','हल्के नमक के साथ भाप में पके एडामेम पॉड्स।','दूध & डार्क चॉकलेट','एक गिलास गर्म दूध एक छोटे डार्क चॉकलेट के टुकड़े के साथ।'],
  ['शुक्रवार','अंडों के साथ एवोकाडो टोस्ट','दो होल व्हीट टोस्ट पर मसला हुआ एवोकाडो, हर एक पर एक पोच्ड अंडा और चिया बीज।','छोले & सब्जी करी','शकरकंद और पालक के साथ टमाटर-नारियल करी सॉस में पके छोले, ब्राउन राइस के साथ।','भुनी सब्जियों के साथ बेक्ड मैकेरल','नींबू और जड़ी-बूटियों से सीज़न किया पूरा बेक्ड मैकेरल, भुनी ब्रोकली, गाजर और लाल प्याज़ के साथ।','योगर्ट पारफेट','परतदार ग्रीक योगर्ट, ग्रेनोला और कीवी स्लाइस।','सेब के टुकड़ों पर आलमंड बटर','एक चम्मच आलमंड बटर के साथ सेब के स्लाइस।'],
  ['शनिवार','प्रोटीन ऑमलेट','मोज़रेला, पालक और मशरूम से भरा तीन अंडों का ऑमलेट, एक गिलास दूध के साथ।','ग्रिल्ड श्रिम्प टैकोस','ग्रिल्ड झींगा, एवोकाडो, कोलस्लॉ और नींबू-धनिया सॉस के साथ मकई टोर्टिलास।','चिकन & दाल स्टू','दाल, गाजर, अजवायन और टमाटर के साथ धीमी आंच पर पके चिकन थाइज़, होल व्हीट ब्रेड के साथ।','टोस्ट पर सार्डिन','नींबू के साथ होल व्हीट टोस्ट पर डिब्बाबंद सार्डिन।','मिक्स्ड नट्स','एक मुट्ठी बादाम, काजू और अखरोट।'],
  ['रविवार','बेरीज़ के साथ फ्रेंच टोस्ट','अंडे और दूध में डुबोया होल व्हीट फ्रेंच टोस्ट, स्ट्रॉबेरी, ब्लूबेरी और ग्रीक योगर्ट से सजाया गया।','शकरकंद फ्राइज़ के साथ बीफ बर्गर','होल व्हीट बन पर घर का बना लीन बीफ पैटी, लेट्यूस, टमाटर और चीज़ के साथ, बेक्ड शकरकंद फ्राइज़ के साथ।','क्विनोआ & एडामेम के साथ बेक्ड सामन','क्विनोआ पर टेरियाकी-ग्लेज़्ड बेक्ड सामन, भाप में पके एडामेम और सौटे पालक के साथ।','कॉटेज चीज़ & अनानास','अनानास के टुकड़े और शहद की बूंद के साथ कॉटेज चीज़।','पीनट बटर केला बाइट्स','पीनट बटर के साथ केले के स्लाइस, ऊपर से चिया बीज।'],
];

// English canonical nutrient keys (same order as _nutrientNames lists)
const _nutrientEnKeys = [
  'Calcium', 'Protein', 'Zinc', 'Vitamin D', 'Vitamin A',
  'Iron', 'Phosphorus', 'Magnesium', 'L-Arginine',
];

/// Converts an English canonical nutrient key to the localized display name.
/// Falls back to the English key if language or key not found.
String localizeNutrientKey(String englishKey, String languageCode) {
  final names = _nutrientNames[languageCode] ?? _nutrientNames['en']!;
  final index = _nutrientEnKeys.indexOf(englishKey);
  if (index == -1) return englishKey;
  return names[index];
}
