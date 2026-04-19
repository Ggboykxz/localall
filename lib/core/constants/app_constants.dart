class AppConstants {
  static const String appName = 'LocAll';
  static const String appVersion = '1.0.0';
  
  static const String firebaseApiKey = 'YOUR_API_KEY';
  static const String firebaseAppId = 'YOUR_APP_ID';
  static const String firebaseMessagingSenderId = 'YOUR_SENDER_ID';
  static const String firebaseProjectId = 'locall-gabon';
  static const String firebaseStorageBucket = 'locall-gabon.appspot.com';
  
  static const String cinetPayApiKey = 'YOUR_CINETPAY_KEY';
  static const String cinetPaySiteId = 'YOUR_SITE_ID';
  
  static const double commissionRate = 0.10;
  static const double defaultCautionMultiplier = 2.0;
  
  static const List<String> categories = [
    'Logement',
    'Véhicule',
    'Matériel',
    'Équipement événementiel',
    'Électroménager',
    'Meubles',
    'Outils',
    'Sports',
    'Loisirs',
    'Autre',
  ];
  
  static const Map<String, List<String>> subCategories = {
    'Logement': ['Appartement', 'Villa', 'Studio', 'Maison', 'Chambre', 'Bungalow'],
    'Véhicule': ['Voiture', 'Moto', 'Camion', 'Utilitaire', 'Bus', 'SUV'],
    'Matériel': ['Construction', 'Jardinage', 'Nettoyage', 'Autre'],
    'Équipement événementiel': ['Tente', 'Chaise', 'Table', 'Sonorisation', 'Décoration', 'Vaisselle'],
    'Électroménager': ['Réfrigérateur', 'Lave-linge', 'Climatisation', 'Cuisinière', 'Autre'],
    'Meubles': ['Canapé', 'Lit', 'Table', 'Armoire', 'Bureau'],
    'Outils': ['Perceuse', 'Scie', 'Marteau', 'Autre'],
    'Sports': ['Vélo', 'Trottinette', 'Équipement gym', 'Autre'],
    'Loisirs': ['Jeux vidéo', 'Instruments', 'Livres', 'Autre'],
    'Autre': [],
  };
  
  static const Map<String, String> paymentMethods = {
    'mobile_money': 'Mobile Money',
    'card': 'Carte bancaire',
    'cash': 'Espèces',
    'transfer': 'Virement bancaire',
  };
  
  static const List<String> gabonCities = [
    'Libreville',
    'Port-Gentil',
    'Franceville',
    'Oyem',
    'Mouanda',
    'Lambaréné',
    'Tchibanga',
    'Koulamoutou',
    'Makokou',
    'Bitam',
    'Moanda',
    'Mbandaka',
    'Other',
  ];
}