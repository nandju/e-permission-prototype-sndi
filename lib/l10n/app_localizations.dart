import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static const Map<String, Map<String, String>> _localizedValues = {
    'fr': {
      'contactInfo': 'Informations de contact',
      'mobile': 'Mobile',
      'direction': 'Direction',
      'location': 'Localisation',
      'website': 'Site Web',
      'directorGeneral': 'Directeur Général',
      'theme': 'Thème',
      'language': 'Langue',
      'darkMode': 'Mode Sombre',
      'lightMode': 'Mode Clair',
    },
    'en': {
      'contactInfo': 'Contact Information',
      'mobile': 'Mobile',
      'direction': 'Direction',
      'location': 'Location',
      'website': 'Website',
      'directorGeneral': 'Director General',
      'theme': 'Theme',
      'language': 'Language',
      'darkMode': 'Dark Mode',
      'lightMode': 'Light Mode',
    },
  };

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('fr', 'FR'),
    Locale('en', 'US'),
  ];

  // Common
  String get appName => locale.languageCode == 'fr' ? 'E-Permission' : 'E-Permission';
  String get welcome => locale.languageCode == 'fr' ? 'Bienvenue' : 'Welcome';
  String get login => locale.languageCode == 'fr' ? 'Connexion' : 'Login';
  String get signup => locale.languageCode == 'fr' ? 'Inscription' : 'Sign Up';
  String get email => locale.languageCode == 'fr' ? 'Email' : 'Email';
  String get password => locale.languageCode == 'fr' ? 'Mot de passe' : 'Password';
  String get confirmPassword => locale.languageCode == 'fr' ? 'Confirmation Mot de Passe' : 'Confirm Password';
  String get forgotPassword => locale.languageCode == 'fr' ? 'Mot de passe oublié ?' : 'Forgot Password?';
  String get home => locale.languageCode == 'fr' ? 'Accueil' : 'Home';
  String get statistics => locale.languageCode == 'fr' ? 'Statistiques' : 'Statistics';
  String get profile => locale.languageCode == 'fr' ? 'Profil' : 'Profile';
  String get settings => locale.languageCode == 'fr' ? 'Paramètres' : 'Settings';
  String get help => locale.languageCode == 'fr' ? 'Aide' : 'Help';
  String get about => locale.languageCode == 'fr' ? 'À propos' : 'About';
  String get logout => locale.languageCode == 'fr' ? 'Déconnexion' : 'Logout';
  String get cancel => locale.languageCode == 'fr' ? 'Annuler' : 'Cancel';
  String get save => locale.languageCode == 'fr' ? 'Enregistrer' : 'Save';
  String get delete => locale.languageCode == 'fr' ? 'Supprimer' : 'Delete';
  String get edit => locale.languageCode == 'fr' ? 'Modifier' : 'Edit';
  String get search => locale.languageCode == 'fr' ? 'Rechercher' : 'Search';
  String get loading => locale.languageCode == 'fr' ? 'Chargement...' : 'Loading...';
  String get error => locale.languageCode == 'fr' ? 'Erreur' : 'Error';
  String get success => locale.languageCode == 'fr' ? 'Succès' : 'Success';

  // Welcome Page
  String get welcomeTitle => locale.languageCode == 'fr' 
    ? 'Bienvenue chez e-permission : Simplifiez vos demandes, oubliez les formalités administratives !'
    : 'Welcome to e-permission: Simplify your requests, forget administrative formalities!';
  String get getStarted => locale.languageCode == 'fr' ? 'COMMENCER MAINTENANT!' : 'GET STARTED NOW!';
  String get discoverApp => locale.languageCode == 'fr' ? 'Découvrez e-permission' : 'Discover e-permission';
  String get simplifyRequests => locale.languageCode == 'fr' 
    ? 'Simplifiez vos demandes de permission'
    : 'Simplify your permission requests';
  String get appDescription => locale.languageCode == 'fr'
    ? 'Oubliez les formalités administratives complexes. Notre application vous permet de gérer vos permissions facilement et efficacement.'
    : 'Forget complex administrative formalities. Our application allows you to manage your permissions easily and efficiently.';

  // Login Page
  String get loginTitle => locale.languageCode == 'fr' ? 'Se connecter' : 'Sign In';
  String get accessAccount => locale.languageCode == 'fr' ? 'Accédez à votre compte' : 'Access your account';
  String get signInButton => locale.languageCode == 'fr' ? 'Se connecter' : 'Sign In';
  String get needAssistance => locale.languageCode == 'fr' ? 'Besoin d\'assistance?' : 'Need assistance?';
  String get learnMore => locale.languageCode == 'fr' ? 'En savoir plus' : 'Learn more';

  // Sign Up Page
  String get createAccount => locale.languageCode == 'fr' ? 'Créer un compte' : 'Create Account';
  String get firstName => locale.languageCode == 'fr' ? 'Prénom' : 'First Name';
  String get lastName => locale.languageCode == 'fr' ? 'Nom' : 'Last Name';
  String get department => locale.languageCode == 'fr' ? 'Département' : 'Department';
  String get role => locale.languageCode == 'fr' ? 'Rôle' : 'Role';
  String get signUpButton => locale.languageCode == 'fr' ? 'S\'INSCRIRE' : 'SIGN UP';
  String get alreadyHaveAccount => locale.languageCode == 'fr' ? 'Déjà un compte?' : 'Already have an account?';
  String get fillPersonalInfo => locale.languageCode == 'fr'
    ? 'Remplissez vos informations personnelles pour créer votre compte e-Permission'
    : 'Fill in your personal information to create your e-Permission account';

  // Forgot Password Page
  String get resetPassword => locale.languageCode == 'fr' ? 'Réinitialisation' : 'Reset Password';
  String get recoverAccess => locale.languageCode == 'fr' ? 'Récupérez votre accès' : 'Recover your access';
  String get resetPasswordTitle => locale.languageCode == 'fr' 
    ? 'Réinitialisez votre mot de passe'
    : 'Reset your password';
  String get resetPasswordDescription => locale.languageCode == 'fr'
    ? 'Saisissez votre adresse e-mail et nous vous enverrons un lien pour réinitialiser votre mot de passe.'
    : 'Enter your email address and we will send you a link to reset your password.';
  String get sendLink => locale.languageCode == 'fr' ? 'Envoyer le lien' : 'Send Link';
  String get contactSupport => locale.languageCode == 'fr' ? 'Contactez l\'assistance' : 'Contact Support';
  String get backToLogin => locale.languageCode == 'fr' ? 'Page de connexion' : 'Back to Login';

  // Home Page
  String get welcomeBack => locale.languageCode == 'fr' ? 'Bon retour!' : 'Welcome back!';
  String get requestPermission => locale.languageCode == 'fr' ? 'Demander votre permission' : 'Request Permission';
  String get requestPermissionDesc => locale.languageCode == 'fr' 
    ? 'Vous pouvez demander une ou plusieurs permissions'
    : 'You can request one or more permissions';
  String get additionalOptions => locale.languageCode == 'fr' ? 'Options supplementaires' : 'Additional Options';
  String get absencePolicies => locale.languageCode == 'fr' ? 'Politiques d\'Abscences' : 'Absence Policies';
  String get notifications => locale.languageCode == 'fr' ? 'Notifications' : 'Notifications';
  String get stayInformed => locale.languageCode == 'fr' 
    ? 'Rester informer des différents statuts de votre demande'
    : 'Stay informed about the different statuses of your request';
  String get pdf => locale.languageCode == 'fr' ? 'PDF' : 'PDF';
  String get extractPdf => locale.languageCode == 'fr' 
    ? 'Extrait la version papier de votre permission'
    : 'Extract the paper version of your permission';
  String get detailedGraphics => locale.languageCode == 'fr' 
    ? 'graphisme détaille des statuts de vos permissions'
    : 'detailed graphics of your permission statuses';

  // Statistics Page
  String get dashboard => locale.languageCode == 'fr' ? 'Tableau de Bord' : 'Dashboard';
  String get analyzePermissions => locale.languageCode == 'fr' ? 'Analysez vos permissions' : 'Analyze your permissions';
  String get analysisFilters => locale.languageCode == 'fr' ? 'Filtres d\'analyse' : 'Analysis Filters';
  String get period => locale.languageCode == 'fr' ? 'Période' : 'Period';
  String get type => locale.languageCode == 'fr' ? 'Type' : 'Type';
  String get all => locale.languageCode == 'fr' ? 'Toutes' : 'All';
  String get leave => locale.languageCode == 'fr' ? 'Congés' : 'Leave';
  String get sick => locale.languageCode == 'fr' ? 'Maladie' : 'Sick';
  String get personal => locale.languageCode == 'fr' ? 'Personnel' : 'Personal';
  String get totalPermissions => locale.languageCode == 'fr' ? 'Total Permissions' : 'Total Permissions';
  String get thisYear => locale.languageCode == 'fr' ? 'Cette année' : 'This year';
  String get pending => locale.languageCode == 'fr' ? 'En Attente' : 'Pending';
  String get toProcess => locale.languageCode == 'fr' ? 'À traiter' : 'To process';
  String get approved => locale.languageCode == 'fr' ? 'Approuvées' : 'Approved';
  String get validated => locale.languageCode == 'fr' ? 'Validées' : 'Validated';
  String get rejected => locale.languageCode == 'fr' ? 'Rejetées' : 'Rejected';
  String get notApproved => locale.languageCode == 'fr' ? 'Non approuvées' : 'Not approved';
  String get monthlyEvolution => locale.languageCode == 'fr' ? 'Évolution mensuelle' : 'Monthly Evolution';
  String get export => locale.languageCode == 'fr' ? 'Exporter' : 'Export';
  String get downloadData => locale.languageCode == 'fr' ? 'Télécharger les données' : 'Download data';
  String get refresh => locale.languageCode == 'fr' ? 'Actualiser' : 'Refresh';
  String get update => locale.languageCode == 'fr' ? 'Mettre à jour' : 'Update';

  // Account Page - Additional properties
  String get contactInfo => _localizedValues[locale.languageCode]?['contactInfo'] ?? 'Contact Information';
  String get mobile => _localizedValues[locale.languageCode]?['mobile'] ?? 'Mobile';
  String get direction => _localizedValues[locale.languageCode]?['direction'] ?? 'Direction';
  String get location => _localizedValues[locale.languageCode]?['location'] ?? 'Location';
  String get website => _localizedValues[locale.languageCode]?['website'] ?? 'Website';
  String get directorGeneral => _localizedValues[locale.languageCode]?['directorGeneral'] ?? 'Director General';

  // Settings - Additional properties
  String get theme => _localizedValues[locale.languageCode]?['theme'] ?? 'Theme';
  String get language => _localizedValues[locale.languageCode]?['language'] ?? 'Language';
  String get darkMode => _localizedValues[locale.languageCode]?['darkMode'] ?? 'Dark Mode';
  String get lightMode => _localizedValues[locale.languageCode]?['lightMode'] ?? 'Light Mode';

  // Validation Messages
  String get fieldRequired => locale.languageCode == 'fr' ? 'Ce champ est requis' : 'This field is required';
  String get invalidEmail => locale.languageCode == 'fr' ? 'Email invalide' : 'Invalid email';
  String get passwordTooShort => locale.languageCode == 'fr' 
    ? 'Le mot de passe doit comporter au moins 6 caractères'
    : 'Password must be at least 6 characters';
  String get passwordsDoNotMatch => locale.languageCode == 'fr' 
    ? 'Les mots de passe ne correspondent pas'
    : 'Passwords do not match';
  String get loginSuccessful => locale.languageCode == 'fr' ? 'Connexion réussie !' : 'Login successful!';
  String get signupSuccessful => locale.languageCode == 'fr' ? 'Inscription réussie !' : 'Sign up successful!';
  String get resetLinkSent => locale.languageCode == 'fr' 
    ? 'Lien de réinitialisation envoyé!'
    : 'Reset link sent!';
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['fr', 'en'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
