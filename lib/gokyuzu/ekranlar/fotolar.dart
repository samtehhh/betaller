import 'package:flutter/widgets.dart';

// Videosu ve kare çifti olmayan hareketlerle tariflerin tek fotoğrafı.
// Kaynaklar: tool/gokyuzu_deneme/foto-kaynak.json. Dosyası olmayan kimlik
// buraya yazılmaz; ekranlar o zaman gök zeminine döner.

/// Hareket: kişinin ortası, soldan oran (kadraj buna göre kırpılır).
const kHareketFoto = <String, double>{
  'bird_dog': 0.47,
  'bow_pose': 0.52,
  'burpees': 0.49,
  'high_knees': 0.51,
  'low_lunge_arch': 0.58,
  'masai_jumps': 0.52,
  'puppy_pose': 0.55,
  'thoracic_extension': 0.63,
  'wall_stand': 0.5,
};

/// Tarif: tabağın ortası, soldan oran.
const kYemekFoto = <String, double>{
  'baked_mackerel': 0.5,
  'beef_soba': 0.5,
  'beef_stir_fry': 0.45,
  'boiled_eggs_salt': 0.67,
  'cheese_omelette_mushroom': 0.5,
  'cheese_walnut_plate': 0.48,
  'chicken_bulgur_pilaf': 0.48,
  'cottage_cheese_fruit': 0.52,
  'dal_tadka': 0.54,
  'dark_choc_almonds': 0.5,
  'egg_avocado_toast': 0.47,
  'falafel_bowl': 0.48,
  'huevos_rancheros': 0.42,
  'hummus_veggies': 0.58,
  'kefir_oat_cup': 0.52,
  'lentil_soup': 0.55,
  'menemen': 0.55,
  'milk_banana_smoothie': 0.68,
  'paneer_spinach': 0.55,
  'protein_oatmeal': 0.48,
  'salmon_quinoa_bowl': 0.36,
  'salmon_teriyaki': 0.52,
  'shrimp_broccoli': 0.55,
  'stuffed_peppers': 0.48,
  'tofu_scramble': 0.68,
  'turkey_meatballs': 0.48,
  'yogurt_parfait': 0.55,
};

String hareketFoto(String id) => 'assets/gokyuzu/hareket/$id.webp';
String yemekFoto(String id) => 'assets/gokyuzu/yemek/$id.webp';

/// Tarifin fotoğrafı; yoksa boş tabak.
String tarifGorsel(String id) => kYemekFoto.containsKey(id)
    ? yemekFoto(id)
    : 'assets/gokyuzu/ufuk-tabak.webp';

/// [oran] enli kutuya kırpılan [resim] oranlı fotoğrafın, [odak] noktasını
/// ortada tutan hizası.
Alignment fotoHiza(double odak, double oran, double resim, {double y = 0}) {
  final gorunen = oran / resim;
  if (gorunen >= .999) return Alignment(0, y);
  final bas = (odak - gorunen / 2).clamp(0.0, 1 - gorunen);
  return Alignment(2 * bas / (1 - gorunen) - 1, y);
}
