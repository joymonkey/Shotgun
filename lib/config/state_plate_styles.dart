import 'package:flutter/material.dart';

/// Authentic, high-contrast color scheme for a US state / DC mini license plate.
class StatePlateStyle {
  final Color backgroundColor;
  final Color textColor;
  final Color? topBandColor;
  final Color borderColor;
  final Color stickerColor;
  final Color stickerTextColor;

  const StatePlateStyle({
    required this.backgroundColor,
    required this.textColor,
    this.topBandColor,
    this.borderColor = const Color(0xFF1F2937),
    this.stickerColor = const Color(0xFFF59E0B),
    this.stickerTextColor = Colors.black,
  });
}

/// Iconic license-plate palettes for all 50 US states + Washington, D.C.
const Map<String, StatePlateStyle> statePlateStyles = {
  // Alabama — pale sky/white with deep navy lettering & subtle blue band
  'AL': StatePlateStyle(
    backgroundColor: Color(0xFFEAF2FA),
    topBandColor: Color(0xFF2B6CB0),
    textColor: Color(0xFF102A43),
  ),
  // Alaska — iconic gold plate with deep navy lettering
  'AK': StatePlateStyle(
    backgroundColor: Color(0xFFF4C430),
    textColor: Color(0xFF0A2463),
    stickerColor: Color(0xFF0A2463),
    stickerTextColor: Colors.white,
  ),
  // Arizona — desert sunset sky & copper/purple lettering
  'AZ': StatePlateStyle(
    backgroundColor: Color(0xFFFDF2E9),
    topBandColor: Color(0xFFD97706),
    textColor: Color(0xFF3B1F47),
  ),
  // Arkansas — diamond white/blue fade with navy lettering
  'AR': StatePlateStyle(
    backgroundColor: Color(0xFFF1F5F9),
    topBandColor: Color(0xFF1D4ED8),
    textColor: Color(0xFF1E293B),
  ),
  // California — crisp white with dark navy lettering & classic red header bar
  'CA': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFFDC2626),
    textColor: Color(0xFF1E3A8A),
  ),
  // Colorado — classic crisp white with forest green mountain band & green text
  'CO': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF166534),
    textColor: Color(0xFF14532D),
  ),
  // Connecticut — classic pale blue gradient with dark navy lettering
  'CT': StatePlateStyle(
    backgroundColor: Color(0xFFDCEAFB),
    topBandColor: Color(0xFF3B82F6),
    textColor: Color(0xFF0F294A),
  ),
  // Delaware — iconic deep navy plate with bold gold lettering
  'DE': StatePlateStyle(
    backgroundColor: Color(0xFF0F2547),
    textColor: Color(0xFFF4C430),
    borderColor: Color(0xFFF4C430),
    stickerColor: Color(0xFFF4C430),
    stickerTextColor: Color(0xFF0F2547),
  ),
  // District of Columbia — crisp white with navy text & red stars/stripe bar
  'DC': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFFDC2626),
    textColor: Color(0xFF1E3A8A),
  ),
  // Florida — bright white with sunshine green text & citrus orange accent
  'FL': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF15803D),
    textColor: Color(0xFF14532D),
    stickerColor: Color(0xFFF97316),
    stickerTextColor: Colors.black,
  ),
  // Georgia — peach white with charcoal/black lettering & peach band
  'GA': StatePlateStyle(
    backgroundColor: Color(0xFFFFF7ED),
    topBandColor: Color(0xFFEA580C),
    textColor: Color(0xFF111827),
  ),
  // Hawaii — crisp white with black lettering & rainbow-inspired teal top bar
  'HI': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF0EA5E9),
    textColor: Color(0xFF111827),
  ),
  // Idaho — classic red-white-blue scenic band with dark navy lettering
  'ID': StatePlateStyle(
    backgroundColor: Color(0xFFF1F5F9),
    topBandColor: Color(0xFFB91C1C),
    textColor: Color(0xFF1E3A8A),
  ),
  // Illinois — white/sky fade with bold crimson-red lettering
  'IL': StatePlateStyle(
    backgroundColor: Color(0xFFF1F5F9),
    topBandColor: Color(0xFF2563EB),
    textColor: Color(0xFFB91C1C),
  ),
  // Indiana — classic blue sky & gold wheat tones with navy lettering
  'IN': StatePlateStyle(
    backgroundColor: Color(0xFFEFF6FF),
    topBandColor: Color(0xFF1D4ED8),
    textColor: Color(0xFF111827),
  ),
  // Iowa — crisp sky blue top band, white center, dark navy lettering
  'IA': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF0284C7),
    textColor: Color(0xFF0F172A),
  ),
  // Kansas — soft sky/wheat white with deep blue lettering
  'KS': StatePlateStyle(
    backgroundColor: Color(0xFFF0F9FF),
    topBandColor: Color(0xFF0369A1),
    textColor: Color(0xFF0C4A6E),
  ),
  // Kentucky — clean white with royal blue header & dark navy lettering
  'KY': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1D4ED8),
    textColor: Color(0xFF111827),
  ),
  // Louisiana — crisp white with navy lettering & gold pelican accent
  'LA': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1E3A8A),
    textColor: Color(0xFF1E3A8A),
  ),
  // Maine — classic pine white with black lettering & pine green band
  'ME': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF15803D),
    textColor: Color(0xFF111827),
  ),
  // Maryland — bold black lettering on white with iconic MD red/gold accent
  'MD': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFFDC2626),
    textColor: Color(0xFF111827),
  ),
  // Massachusetts — iconic Spirit of America white plate with red lettering
  'MA': StatePlateStyle(
    backgroundColor: Color(0xFFF1F3F5),
    textColor: Color(0xFFE03131),
    stickerColor: Color(0xFFF59E0B),
    stickerTextColor: Colors.black,
  ),
  // Michigan — crisp white with dark blue lettering & Great Lakes blue band
  'MI': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1E40AF),
    textColor: Color(0xFF1E3A8A),
  ),
  // Minnesota — pale glacial blue/white with royal blue lettering
  'MN': StatePlateStyle(
    backgroundColor: Color(0xFFEFF6FF),
    topBandColor: Color(0xFF2563EB),
    textColor: Color(0xFF1D4ED8),
  ),
  // Mississippi — classic dark magnolia navy/blue with crisp gold lettering
  'MS': StatePlateStyle(
    backgroundColor: Color(0xFF1E3A5F),
    textColor: Color(0xFFFDE68A),
    borderColor: Color(0xFFFDE68A),
  ),
  // Missouri — bicentennial white with navy lettering & red/blue stripe
  'MO': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1D4ED8),
    textColor: Color(0xFF0F294A),
  ),
  // Montana — iconic Big Sky deep blue plate with crisp white/gold lettering
  'MT': StatePlateStyle(
    backgroundColor: Color(0xFF1D4ED8),
    textColor: Colors.white,
    borderColor: Color(0xFF93C5FD),
  ),
  // Nebraska — clean white/cream with bold dark navy lettering
  'NE': StatePlateStyle(
    backgroundColor: Color(0xFFFFFBEB),
    topBandColor: Color(0xFF1E3A8A),
    textColor: Color(0xFF111827),
  ),
  // Nevada — Silver State pale silver/sky with dark navy lettering
  'NV': StatePlateStyle(
    backgroundColor: Color(0xFFE2E8F0),
    topBandColor: Color(0xFF2563EB),
    textColor: Color(0xFF0F172A),
  ),
  // New Hampshire — classic Live Free or Die white/mint with forest green text
  'NH': StatePlateStyle(
    backgroundColor: Color(0xFFF0FDF4),
    topBandColor: Color(0xFF15803D),
    textColor: Color(0xFF14532D),
  ),
  // New Jersey — iconic pale yellow-gold Garden State plate with black lettering
  'NJ': StatePlateStyle(
    backgroundColor: Color(0xFFFDE68A),
    textColor: Color(0xFF111827),
    stickerColor: Color(0xFF111827),
    stickerTextColor: Color(0xFFFDE68A),
  ),
  // New Mexico — iconic bright turquoise plate with vibrant yellow/white text
  'NM': StatePlateStyle(
    backgroundColor: Color(0xFF0D9488),
    textColor: Color(0xFFFEF08A),
    borderColor: Color(0xFFFEF08A),
    stickerColor: Color(0xFFDC2626),
    stickerTextColor: Colors.white,
  ),
  // New York — iconic Empire gold/yellow plate with bold black/navy lettering
  'NY': StatePlateStyle(
    backgroundColor: Color(0xFFF5B700),
    topBandColor: Color(0xFF102A43),
    textColor: Color(0xFF111827),
    stickerColor: Color(0xFF102A43),
    stickerTextColor: Colors.white,
  ),
  // North Carolina — First in Flight white with deep blue lettering
  'NC': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1E40AF),
    textColor: Color(0xFF1E3A8A),
  ),
  // North Dakota — soft golden prairie sky with dark brown/black lettering
  'ND': StatePlateStyle(
    backgroundColor: Color(0xFFFEF3C7),
    topBandColor: Color(0xFF0284C7),
    textColor: Color(0xFF1C1917),
  ),
  // Ohio — Sunrise white/sky with crisp navy lettering & red accent
  'OH': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFFB91C1C),
    textColor: Color(0xFF0F294A),
  ),
  // Oklahoma — sky blue scenic plate with dark navy lettering
  'OK': StatePlateStyle(
    backgroundColor: Color(0xFFBAE6FD),
    topBandColor: Color(0xFF0369A1),
    textColor: Color(0xFF0C4A6E),
  ),
  // Oregon — pale mist/white with Pacific forest green lettering
  'OR': StatePlateStyle(
    backgroundColor: Color(0xFFECFDF5),
    topBandColor: Color(0xFF047857),
    textColor: Color(0xFF064E3B),
  ),
  // Pennsylvania — classic white with navy blue & gold stripes and navy text
  'PA': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1E3A8A),
    textColor: Color(0xFF0F294A),
    stickerColor: Color(0xFFF59E0B),
    stickerTextColor: Colors.black,
  ),
  // Rhode Island — Ocean State white with classic wave-blue lettering
  'RI': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF0284C7),
    textColor: Color(0xFF1E3A8A),
  ),
  // South Carolina — pale coastal sky & white with deep blue lettering
  'SC': StatePlateStyle(
    backgroundColor: Color(0xFFE0F2FE),
    topBandColor: Color(0xFF0369A1),
    textColor: Color(0xFF0F294A),
  ),
  // South Dakota — Mount Rushmore white/sky with dark navy lettering
  'SD': StatePlateStyle(
    backgroundColor: Color(0xFFF1F5F9),
    topBandColor: Color(0xFF1D4ED8),
    textColor: Color(0xFF1E293B),
  ),
  // Tennessee — iconic dark navy blue plate with crisp white lettering
  'TN': StatePlateStyle(
    backgroundColor: Color(0xFF1B365D),
    textColor: Colors.white,
    borderColor: Color(0xFF93C5FD),
  ),
  // Texas — iconic Lone Star clean white plate with bold black lettering
  'TX': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    textColor: Color(0xFF111827),
  ),
  // Utah — warm red-rock / cream plate with deep navy lettering
  'UT': StatePlateStyle(
    backgroundColor: Color(0xFFFFF1E6),
    topBandColor: Color(0xFFC2410C),
    textColor: Color(0xFF1E3A8A),
  ),
  // Vermont — iconic Green Mountain forest green plate with crisp white lettering
  'VT': StatePlateStyle(
    backgroundColor: Color(0xFF166534),
    textColor: Colors.white,
    borderColor: Color(0xFF86EFAC),
    stickerColor: Color(0xFFF59E0B),
    stickerTextColor: Colors.black,
  ),
  // Virginia — crisp white with classic deep navy lettering
  'VA': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1E3A8A),
    textColor: Color(0xFF1E3A8A),
  ),
  // Washington — Evergreen white with dark navy lettering & mountain sky bar
  'WA': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF0284C7),
    textColor: Color(0xFF0F294A),
  ),
  // West Virginia — crisp white with bold blue & gold accent and navy lettering
  'WV': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFF1D4ED8),
    textColor: Color(0xFF1E3A8A),
  ),
  // Wisconsin — America's Dairyland white with bold black lettering & red bar
  'WI': StatePlateStyle(
    backgroundColor: Color(0xFFF8FAFC),
    topBandColor: Color(0xFFDC2626),
    textColor: Color(0xFF111827),
  ),
  // Wyoming — Western sky blue/white with bold black bucking-horse lettering
  'WY': StatePlateStyle(
    backgroundColor: Color(0xFFE0F2FE),
    topBandColor: Color(0xFF1E40AF),
    textColor: Color(0xFF111827),
  ),
};

StatePlateStyle getStatePlateStyle(String stateCode) {
  return statePlateStyles[stateCode.toUpperCase()] ??
      statePlateStyles['MA']!;
}
