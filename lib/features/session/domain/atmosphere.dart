enum Atmosphere {
  rain('Rain', 'soft rainfall'),
  ocean('Ocean', 'gentle waves'),
  forest('Forest', 'birds and breeze'),
  night('Night', 'quiet crickets');

  const Atmosphere(this.title, this.caption);
  final String title;
  final String caption;
  String get asset => 'audio/$name.mp3';
}
