// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Ribat';

  @override
  String get appTagline => 'Rester ancré entre les prières';

  @override
  String get navProjects => 'Projets';

  @override
  String get navFocus => 'Focus';

  @override
  String get navToday => 'Aujourd\'hui';

  @override
  String get navReflections => 'Journal';

  @override
  String get navSettings => 'Réglages';

  @override
  String get navAddActivity => 'Ajouter';

  @override
  String get actionSave => 'Enregistrer';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get actionDelete => 'Supprimer';

  @override
  String get actionUndo => 'Annuler';

  @override
  String get actionSelectAll => 'Tout sélectionner';

  @override
  String get actionClearAll => 'Tout effacer';

  @override
  String get actionSearch => 'Rechercher...';

  @override
  String get actionDone => 'Terminé';

  @override
  String get actionClose => 'Fermer';

  @override
  String get homeYesterday => 'Hier';

  @override
  String get homeTomorrow => 'Demain';

  @override
  String get homeReturnToToday => 'Retour à aujourd\'hui';

  @override
  String get homePreviousDay => 'Jour précédent';

  @override
  String get homeNextDay => 'Jour suivant';

  @override
  String homePastArchiveDays(int days) {
    return 'Archive · il y a $days j';
  }

  @override
  String homeFuturePlanDays(int days) {
    return 'À venir · dans $days j';
  }

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get brainDumpTitle => 'Libérer l\'esprit';

  @override
  String get brainDumpInbox => 'Boîte de réception';

  @override
  String get brainDumpQuickCapture => 'Capture rapide';

  @override
  String get brainDumpAction => 'Noter';

  @override
  String get projectsTitle => 'Projets';

  @override
  String get projectsEmptyTitle => 'Aucun projet pour le moment';

  @override
  String get projectsEmptySubtitle =>
      'Découpez vos grands objectifs en étapes simples\nà suivre chaque jour avec sérénité.';

  @override
  String get projectsTemplatesButton => 'Modèles';

  @override
  String get projectsNewButton => 'Nouveau projet';

  @override
  String get projectsGeneralTasks => 'Tâches générales';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsAppearanceSection => 'Apparence';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsThemeSystem => 'Auto';

  @override
  String get settingsTypographyTitle => 'Langue, polices et affichage';

  @override
  String get settingsLanguageLabel => 'Langue de l\'app';

  @override
  String get settingsLanguageSystem => 'Suivre l\'appareil';

  @override
  String get settingsFontLabel => 'Police';

  @override
  String get settingsTextSizeLabel => 'Taille du texte';

  @override
  String get settingsNumeralsLabel => 'Chiffres';

  @override
  String get settingsNumeralsHint =>
      'S\'applique aux heures, dates et compteurs';

  @override
  String get settingsShowHijri => 'Afficher la date hégirienne';

  @override
  String get settingsShowHijriHint => 'Affichée discrètement sous la date';

  @override
  String get settingsLivePreview => 'Aperçu en direct';

  @override
  String settingsPreviewSample(String time) {
    return 'Ribat — gardez le rythme de votre wird $time';
  }

  @override
  String get fontTajawal => 'Tajawal';

  @override
  String get fontCairo => 'Cairo';

  @override
  String get fontIbmPlex => 'IBM Plex Arabic';

  @override
  String get fontThmanyah => 'Thmanyah';

  @override
  String get fontRubik => 'Rubik';

  @override
  String get fontCustom => 'Police personnalisée';

  @override
  String get scaleCompact => 'Petit';

  @override
  String get scaleNormal => 'Normal';

  @override
  String get scaleComfortable => 'Confort';

  @override
  String get scaleLarge => 'Grand';

  @override
  String get settingsSectionPersonalization => 'Personnalisation';

  @override
  String get settingsSectionPrayer => 'Prière et alertes';

  @override
  String get settingsHubPersonalizationSub =>
      'Langue, police, citations et visibilité des projets';

  @override
  String get settingsHubPrayerAlertsSub => 'Lieu, méthode de calcul et alertes';

  @override
  String get settingsSectionAi => 'Assistant IA';

  @override
  String get settingsSectionDataSecurity => 'Données et sécurité';

  @override
  String get settingsSectionAbout => 'À propos';

  @override
  String get settingsAppearanceTitle => 'Apparence et polices';

  @override
  String get settingsQuotesTitle => 'Citations du jour';

  @override
  String get settingsQuotesSubtitle => 'Rappels prêts et personnalisés';

  @override
  String get settingsPrayerLocationTitle => 'Prière et position';

  @override
  String get settingsNotificationsTitle => 'Notifications et focus';

  @override
  String get settingsNotificationsSubtitle => 'Alertes adhan et mode calme';

  @override
  String get settingsAiTitle => 'Ribat AI';

  @override
  String get settingsAiSubtitle => 'Fournisseur et confidentialité';

  @override
  String get settingsSyncTitle => 'Synchro et sauvegarde';

  @override
  String get settingsSyncSubtitle => 'Google Cloud et fichiers JSON';

  @override
  String get settingsAppLockTitle => 'Verrouillage';

  @override
  String get settingsAppLockSubtitle => 'Protégez vos données par code PIN';

  @override
  String get settingsAboutTitle => 'À propos de Ribat';

  @override
  String get settingsAboutSubtitle => 'Version, contact et confidentialité';

  @override
  String get settingsLocalBackupLabel => 'Ribat — Stockage local';

  @override
  String get settingsLocalBackupHint => 'Sauvegarde JSON locale disponible';

  @override
  String get statusEnabled => 'Activé';

  @override
  String get statusDisabled => 'Désactivé';

  @override
  String get statusActive => 'Activé';

  @override
  String get statusInactive => 'Désactivé';

  @override
  String get settingsLanguageSubtitleSystem => 'Suit la langue de l\'appareil';

  @override
  String get settingsLanguageSubtitleRtl => 'Lecture de droite à gauche';

  @override
  String get settingsLanguageSubtitleLtr => 'Lecture de gauche à droite';

  @override
  String get settingsFontPickFromDevice => 'Importer une police (TTF / OTF)';

  @override
  String get settingsFontPickHint => 'Appliquez votre police à toute l\'app';

  @override
  String get settingsFontCustomSaved => 'Police personnalisée enregistrée';

  @override
  String get settingsFontRemoved => 'Police personnalisée retirée';

  @override
  String get settingsFontError => 'Impossible de charger la police (TTF/OTF).';

  @override
  String get homeNoPhaseTasksTitle => 'Aucune tâche pour cette prière';

  @override
  String get homeNoPhaseTasksSubtitle =>
      'Ajoutez un wird ou une tâche en douceur.';

  @override
  String get homeAddActivityNow => 'Ajouter';

  @override
  String get homeIndependentTasks => 'Tâches libres';

  @override
  String get homeAllDone => 'Terminé';

  @override
  String get homeAdd => 'Ajouter';

  @override
  String get brainDumpSubtitle => 'Notez toute idée sans ordre';

  @override
  String homeRibatAfterPrayer(String prayer) {
    return 'Après $prayer';
  }

  @override
  String homeRemainingToPrayer(String remaining, String prayer) {
    return '$remaining avant $prayer';
  }

  @override
  String homeUntilAdhanLabel(String prayer) {
    return 'avant $prayer';
  }

  @override
  String homeFromToPrayer(String from, String to) {
    return '$from à $to : ';
  }

  @override
  String homeRemainingShort(String remaining) {
    return '$remaining restant';
  }

  @override
  String homePrayerWindowTasks(String prayer) {
    return 'Tâches de $prayer';
  }

  @override
  String homeAddToPrayer(String prayer) {
    return 'Ajouter à $prayer';
  }

  @override
  String get statsTitle => 'Statistiques';

  @override
  String get focusFullScreen => 'Plein écran';

  @override
  String get focusHistory => 'Historique des sessions';

  @override
  String get reflectionsNew => 'Nouvelle note';

  @override
  String get locationManual => 'Manuel';

  @override
  String get locationAutoGps => 'GPS auto';

  @override
  String get accountGoogle => 'Compte Google';

  @override
  String get accountCloudConnected => 'Synchronisation active';

  @override
  String get accountTapToConnect => 'Touchez pour connecter Google';

  @override
  String get homeActivityAdded => 'Activité ajoutée';

  @override
  String homeActivityAddedForDay(String date) {
    return 'Ajoutée pour le $date';
  }

  @override
  String get homeNoPrayerData =>
      'Horaires de prière indisponibles aujourd\'hui.';

  @override
  String get commonRefresh => 'Actualiser';

  @override
  String get projectsBulkAssignTooltip => 'Classer les tâches dans des projets';

  @override
  String get projectsTemplatesTooltip => 'Modèles prêts';

  @override
  String projectsCreatedMessage(String name) {
    return 'Projet « $name » créé.';
  }

  @override
  String deleteActivityTitle(String title) {
    return 'Supprimer « $title »';
  }

  @override
  String get deleteActivitySubtitle =>
      'Choisissez comment gérer cette activité :';

  @override
  String get deleteSkipTodayTitle => 'Passer aujourd\'hui';

  @override
  String get deleteSkipTodaySubtitle => 'Masquée aujourd\'hui, revient demain';

  @override
  String get deleteEndFutureTitle => 'Arrêter dès aujourd\'hui';

  @override
  String get deleteEndFutureSubtitle => 'Conserve l\'historique passé';

  @override
  String get deleteForeverTitle => 'Supprimer définitivement';

  @override
  String get deleteForeverSubtitle => 'Efface l\'activité et son historique';

  @override
  String get statsGuideTitle => 'Comprendre vos stats';

  @override
  String get statsGuideRingTitle => 'Anneau d\'engagement';

  @override
  String get statsGuideRingDesc =>
      'Mesure vos tâches accomplies sur la semaine.';

  @override
  String get statsGuideStreakTitle => 'Série';

  @override
  String get statsGuideStreakDesc => 'Jours consécutifs de régularité.';

  @override
  String get statsGuideMapTitle => 'Rythme et carte des prières';

  @override
  String get statsGuideMapDesc =>
      'Révèle vos jours forts et vos meilleurs créneaux.';

  @override
  String get statsGuideSkipTitle => 'Plus souvent passée';

  @override
  String get statsGuideSkipDesc =>
      'Un indice pour simplifier ou déplacer cette tâche.';

  @override
  String get focusMiniPaused => 'En pause · Touchez pour ouvrir';

  @override
  String get focusMiniActive => 'Session focus en cours';

  @override
  String get focusZenNoSession => 'Aucune session active';

  @override
  String get focusZenBack => 'Retour';

  @override
  String get focusZenPaused => 'En pause';

  @override
  String get focusZenActive => 'Mode Focus';

  @override
  String focusZenLinked(String title) {
    return 'Liée à : $title';
  }

  @override
  String get focusModeUntilPrayer => 'Jusqu\'à l\'adhan';

  @override
  String get focusModeTimer => 'Minuteur';

  @override
  String get focusModeOpen => 'Focus libre';

  @override
  String focusModeUntilDesc(String prayer, String time, String remaining) {
    return 'Ancré jusqu\'à $prayer ($time) · $remaining restant';
  }

  @override
  String get focusModeUntilFallback =>
      'Compte à rebours automatique jusqu\'à la prochaine prière';

  @override
  String get focusModeTimerDesc => 'Choisissez une durée ou personnalisez-la';

  @override
  String get focusModeOpenDesc => 'Chronomètre libre sans limite';

  @override
  String get focusEndTitle => 'Terminer la session';

  @override
  String get focusEndMessage =>
      'Enregistrer les minutes accomplies ou annuler cette session ?';

  @override
  String get focusEndSave => 'Enregistrer et terminer';

  @override
  String get focusEndSaveSubtitle => 'Ajouter ce temps à votre historique';

  @override
  String get focusEndDiscard => 'Annuler sans enregistrer';

  @override
  String get focusEndKeepGoing => 'Continuer';

  @override
  String get focusResume => 'Reprendre';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusFinish => 'Terminer';

  @override
  String get focusHistoryTitle => 'Historique Focus';

  @override
  String focusHistoryToday(String duration) {
    return 'Aujourd\'hui : $duration';
  }

  @override
  String get focusHistoryEmptyTitle => 'Aucune session enregistrée';

  @override
  String get focusHistoryEmptySubtitle =>
      'Lancez votre première session pour la voir ici.';

  @override
  String focusHistoryDeleted(String name) {
    return 'Session « $name » supprimée.';
  }

  @override
  String focusTileActualPlanned(String actual, String planned) {
    return 'Fait : $actual · Prévu : $planned';
  }

  @override
  String focusTileDuration(String actual) {
    return 'Durée : $actual';
  }

  @override
  String get focusTileDeleteTooltip => 'Supprimer la session';

  @override
  String get focusCompleteAutoNote => 'Session focus terminée sereinement';

  @override
  String focusCompleteContextPrefix(String name) {
    return 'Focus : $name';
  }

  @override
  String get focusCompleteTitleTarget => 'Bravo ! Session terminée';

  @override
  String get focusCompleteTitleSaved => 'Session enregistrée';

  @override
  String focusCompleteSummary(String duration, String name) {
    return '$duration de focus sur « $name »';
  }

  @override
  String focusCompleteLinkedBadge(String title) {
    return '✓ Liée à : $title';
  }

  @override
  String get focusCompleteLinkButton => 'Lier à une tâche du jour';

  @override
  String focusCompleteMeasurableNote(String unit) {
    return 'Note : cette tâche mesure des $unit ; la session est enregistrée sans modifier le compteur.';
  }

  @override
  String get focusCompleteMoodPrompt =>
      'Comment s\'est passée cette session ? (optionnel)';

  @override
  String get focusCompleteNoteHint => 'Notez une réflexion ou une idée...';

  @override
  String get focusCompleteAddReflection =>
      'Ajouter une humeur ou une note (facultatif)';

  @override
  String get reflectionEditHistoryTitle => 'Historique des modifications';

  @override
  String get reflectionEditHistoryEmpty => 'Aucune modification précédente.';

  @override
  String get reflectionFullViewTitle => 'Note complète';

  @override
  String get reflectionHistoryButton => 'Historique';

  @override
  String get reflectionDeleteTitle => 'Supprimer cette note ?';

  @override
  String get reflectionDeleteMessage =>
      'Cette note sera retirée de votre journal. Vous pourrez annuler juste après.';

  @override
  String get reflectionQuickHint => 'Écrivez une pensée ou réflexion…';

  @override
  String get reflectionCardTodayTitle => 'Votre réflexion du jour';

  @override
  String get reflectionCardNoNotes => 'Aucune note ajoutée.';

  @override
  String get reflectionCardEdit => 'Modifier';

  @override
  String get reflectionCardEndOfDayTitle => 'Bilan de fin de journée';

  @override
  String reflectionCardStreak(int count) {
    return 'Série : $count';
  }

  @override
  String get reflectionCardMoodPrompt =>
      'Comment vous sentez-vous aujourd\'hui ?';

  @override
  String get reflectionCardNotesPrompt =>
      'Qu\'avez-vous accompli ou retenu aujourd\'hui ?';

  @override
  String get reflectionCardNotesHint =>
      'Écrivez vos réussites, gratitudes ou leçons...';

  @override
  String get reflectionCardSave => 'Enregistrer';

  @override
  String get reflectionMoodPickerTitle => 'Choisir vos humeurs';

  @override
  String get reflectionMoodPickerHint => 'Sélectionnez une ou plusieurs';

  @override
  String reflectionMoodPickerCount(int selected, int total) {
    return '$selected sur $total sélectionnées';
  }

  @override
  String get reflectionMoodPickerClear => 'Effacer';

  @override
  String get reflectionProjectLinkTitle => 'Lier au projet';

  @override
  String get reflectionProjectUnlink => 'Retirer le projet';

  @override
  String get reflectionProjectLinkedBadge => 'Actuellement lié ✓';

  @override
  String get projectCreateAction => 'Créer';

  @override
  String get projectNameHint => 'Nom du projet (ex. Coran)…';

  @override
  String get projectDescHint => 'Description ou objectif (optionnel)';

  @override
  String get projectIconColorLabel => 'Icône et couleur';

  @override
  String get moodHappy => 'Heureux';

  @override
  String get moodCalm => 'Calme';

  @override
  String get moodGrateful => 'Reconnaissant';

  @override
  String get moodExcited => 'Enthousiaste';

  @override
  String get moodTired => 'Fatigué';

  @override
  String get moodStressed => 'Tendu';

  @override
  String get moodSad => 'Triste';

  @override
  String get moodPeaceful => 'Apaisé';

  @override
  String get moodReverent => 'Recueilli';

  @override
  String get moodOptimistic => 'Optimiste';

  @override
  String get moodDistracted => 'Dispersé';

  @override
  String get moodRegretful => 'Regrettant';

  @override
  String get reflectionPrompt1 =>
      'Pour quel bienfait remercies-tu le plus Allah aujourd\'hui ?';

  @override
  String get reflectionPrompt2 =>
      'À quel moment as-tu ressenti le plus de sérénité entre les prières ?';

  @override
  String get reflectionPrompt3 =>
      'Qu\'as-tu appris aujourd\'hui que tu veux garder en mémoire ?';

  @override
  String get reflectionPrompt4 =>
      'Quelle invocation habite ton cœur ces jours-ci ?';

  @override
  String get reflectionPrompt5 =>
      'Comment rendre demain plus proche de la satisfaction d\'Allah ?';

  @override
  String get reflectionEntryOptionsTitle => 'Options de réflexion';

  @override
  String get reflectionEntryPin => 'Épingler';

  @override
  String get reflectionEntryUnpin => 'Désépingler';

  @override
  String get reflectionEntryCopy => 'Copier le texte';

  @override
  String get reflectionEntryShare => 'Partager';

  @override
  String get reflectionEntryCopied => 'Réflexion copiée.';

  @override
  String get reflectionEntryCopiedForShare =>
      'Réflexion copiée pour le partage.';

  @override
  String get reflectionEntryMoodLogOnly => 'Note d\'humeur';

  @override
  String get reflectionEditorNewAutosave =>
      'Nouvelle réflexion · Sauvegarde auto';

  @override
  String reflectionEditorPrayerPrefix(Object phase) {
    return 'Temps de $phase';
  }

  @override
  String get reflectionEditorBackTooltip => 'Retour et enregistrer';

  @override
  String get reflectionEditorPinTooltip => 'Épingler en haut';

  @override
  String get reflectionEditorHistorySubtitle => 'Voir les versions précédentes';

  @override
  String get reflectionEditorDeleteTitle => 'Supprimer la réflexion';

  @override
  String get reflectionEditorDeleteSubtitle => 'Supprimer définitivement';

  @override
  String get reflectionEditorDeleted => 'Réflexion supprimée.';

  @override
  String get reflectionEditorTitleHint => 'Titre (facultatif)';

  @override
  String get reflectionEditorBodyHint => 'Écris ta réflexion paisiblement…';

  @override
  String reflectionEditorMoodsCount(Object count) {
    return 'Humeurs ($count)';
  }

  @override
  String get reflectionEditorAddMood => 'Ajouter une humeur';

  @override
  String get reflectionEditorProjectSelected => 'Projet ✓';

  @override
  String get reflectionEditorLinkProject => 'Lier un projet';

  @override
  String get reflectionEditorSaving => 'Enregistrement…';

  @override
  String get reflectionEditorEditing => 'Modification…';

  @override
  String get reflectionEditorSaved => 'Enregistré';

  @override
  String reflectionEditorWordCount(int count) {
    return '$count mots';
  }

  @override
  String get reflectionStarterPrompt1 =>
      'Pour quel bienfait êtes-vous reconnaissant aujourd\'hui ?';

  @override
  String get reflectionStarterPrompt2 =>
      'Une leçon ou une pensée marquante d\'aujourd\'hui';

  @override
  String get reflectionStarterPrompt3 =>
      'Une invocation ou une intention dans votre cœur';

  @override
  String get reflectionShareTitle => 'Partager la réflexion';

  @override
  String get reflectionShareSubtitle =>
      'Créez une carte élégante ou copiez en texte mis en forme';

  @override
  String get reflectionShareStyleCream => 'Papier chaud';

  @override
  String get reflectionShareStyleEmerald => 'Émeraude Ribat';

  @override
  String get reflectionShareStyleMidnight => 'Nuit calme';

  @override
  String get reflectionShareStyleMood => 'Teinte d\'humeur';

  @override
  String get reflectionShareStyleMinimal => 'Minimal pur';

  @override
  String get reflectionShareRatioAuto => 'Auto';

  @override
  String get reflectionShareRatioSquare => 'Carré 1:1';

  @override
  String get reflectionShareRatioStory => 'Story 9:16';

  @override
  String get reflectionShareShowTitle => 'Titre';

  @override
  String get reflectionShareShowDate => 'Date';

  @override
  String get reflectionShareShowPrayer => 'Prière';

  @override
  String get reflectionShareShowMood => 'Humeur';

  @override
  String get reflectionShareShowProject => 'Projet';

  @override
  String get reflectionShareShowBrand => 'Signature Ribat';

  @override
  String get reflectionShareAsImageBtn => 'Partager en image PNG';

  @override
  String get reflectionShareAsTextBtn => 'Partager le texte';

  @override
  String get reflectionShareCopyTextBtn => 'Copier le texte';

  @override
  String get reflectionShareImageErr =>
      'Impossible de générer l\'image sur cet appareil.';

  @override
  String get reflectionSharePreviewSection => 'Aperçu en direct';

  @override
  String get reflectionShareTemplateSection => 'Modèle et format';

  @override
  String get reflectionSharePrivacySection => 'Afficher dans le partage';

  @override
  String get reflectionHistoryViewModeTitle => 'Mode d\'affichage';

  @override
  String get reflectionHistorySearchHint =>
      'Rechercher notes, titres, projets ou prière…';

  @override
  String reflectionHistorySearchCount(Object count) {
    return 'Résultats : $count';
  }

  @override
  String get reflectionHistoryFilterAll => 'Tout';

  @override
  String get reflectionHistoryFilterPinned => 'Épinglées';

  @override
  String get reflectionHistorySectionOther => 'Autres';

  @override
  String get reflectionHistoryNoResults => 'Aucun résultat correspondant.';

  @override
  String get reflectionHistoryClearSearch => 'Effacer la recherche';

  @override
  String get reflectionHistoryEmptyTitle =>
      'Appuie sur « Écrire une réflexion » pour commencer';

  @override
  String get reflectionHistoryEmptySubtitle =>
      'Un espace calme pour tes réflexions quotidiennes autour des prières.';

  @override
  String get reflectionViewGrid => 'Grille';

  @override
  String get reflectionViewGridSub => 'Cartes côte à côte sur deux colonnes';

  @override
  String get reflectionViewList => 'Liste';

  @override
  String get reflectionViewListSub => 'Cartes pleine largeur faciles à lire';

  @override
  String get reflectionViewTimeline => 'Chronologie';

  @override
  String get reflectionViewTimelineSub =>
      'Classées par jours et horaires de prière';

  @override
  String get reflectionViewCompact => 'Compact';

  @override
  String get reflectionViewCompactSub => 'Titres rapides en liste groupée';

  @override
  String get reflectionDefaultLabel => 'Réflexion';

  @override
  String get dayToday => 'Aujourd\'hui';

  @override
  String get dayYesterday => 'Hier';

  @override
  String get brainDumpCloseTooltip => 'Fermer';

  @override
  String get brainDumpTabCapture => 'Capture rapide';

  @override
  String get brainDumpTabInbox => 'Boîte de réception';

  @override
  String brainDumpTabInboxCount(Object count) {
    return 'Boîte ($count)';
  }

  @override
  String get brainDumpHint =>
      'Écris tout ce qui te passe par la tête sans ordre…\nEx. : Appeler Ahmad après l\'Asr, acheter un chargeur demain, idée vidéo';

  @override
  String get brainDumpEmptyWarning => 'Écris d\'abord ce que tu as en tête.';

  @override
  String get brainDumpSavedInbox => 'Enregistré dans la boîte.';

  @override
  String get brainDumpTriageEmptyWarning => 'Écris au moins un mot à trier.';

  @override
  String get brainDumpTriageUnclearWarning =>
      'Écris un texte plus clair à trier.';

  @override
  String brainDumpAppliedAll(Object count) {
    return '$count éléments triés et ajoutés ✨';
  }

  @override
  String brainDumpApprovedSingle(Object title) {
    return '« $title » ajouté ✓';
  }

  @override
  String brainDumpApprovedCount(Object count) {
    return '$count éléments ajoutés ✓';
  }

  @override
  String get brainDumpTimeNow => 'À l\'instant';

  @override
  String brainDumpTimeMinsAgo(Object count) {
    return 'Il y a $count min';
  }

  @override
  String brainDumpTimeHoursAgo(Object count) {
    return 'Il y a $count h';
  }

  @override
  String get brainDumpBtnSave => 'Enregistrer';

  @override
  String get brainDumpBtnAnalyzing => 'Tri en cours…';

  @override
  String get brainDumpBtnSmartTriageAi => 'Tri intelligent (IA)';

  @override
  String get brainDumpBtnSmartTriage => 'Tri intelligent';

  @override
  String brainDumpSuggestionsTitle(Object count) {
    return 'Plan suggéré ($count)';
  }

  @override
  String get brainDumpSourceAi => 'IA';

  @override
  String get brainDumpSourceFallback => 'Local (IA indisponible)';

  @override
  String get brainDumpSourceLocal => 'Tri local instantané';

  @override
  String get brainDumpBtnApplying => 'Ajout en cours…';

  @override
  String brainDumpBtnApplyAll(Object count) {
    return 'Tout approuver ($count)';
  }

  @override
  String get brainDumpInboxEmptyTitle => 'Boîte de réception vide';

  @override
  String get brainDumpInboxEmptySubtitle =>
      'Tout ce que tu enregistres dans Capture rapide apparaîtra ici.';

  @override
  String brainDumpInboxTriageAll(Object count) {
    return 'Tout trier ensemble ($count)';
  }

  @override
  String get brainDumpInboxDeleted => 'Élément supprimé.';

  @override
  String get brainDumpInboxApprove => 'Approuver';

  @override
  String get brainDumpInboxTriage => 'Trier';

  @override
  String get brainDumpEditSavedTitle => 'Modifier le texte';

  @override
  String get triageNoPrayer => 'Sans prière';

  @override
  String get triageNoPrayerLong => 'Non lié à une prière';

  @override
  String triageBeforePrayer(Object phase) {
    return 'Avant $phase';
  }

  @override
  String triageAfterPrayer(Object phase) {
    return 'Après $phase';
  }

  @override
  String get triageScheduleDaily => 'Quotidien';

  @override
  String get triageScheduleWeekly => 'Hebdomadaire';

  @override
  String triageScheduleWeeklyCount(Object count) {
    return 'Hebdo ($count)';
  }

  @override
  String get triageScheduleWeeklyPick => 'Hebdomadaire (jours)';

  @override
  String get triageScheduleMonthly => 'Mensuel';

  @override
  String get triageScheduleOpen => 'Ouvert';

  @override
  String get triageScheduleOpenLong => 'Ouvert (sans date)';

  @override
  String get triageScheduleTomorrow => 'Demain';

  @override
  String get triageScheduleTodayOnce => 'Aujourd\'hui (une fois)';

  @override
  String get triageScheduleTomorrowOnce => 'Demain (une fois)';

  @override
  String get triageProjectLabel => 'Projet';

  @override
  String get triageNoProject => 'Sans projet';

  @override
  String get triageCreateProject => 'Créer un projet';

  @override
  String get triageProjectNameHint => 'Nom du projet…';

  @override
  String get triageEditTextTitle => 'Modifier le texte';

  @override
  String get triageEditTextHint => 'Écrire le texte…';

  @override
  String get weekdaySatShort => 'S';

  @override
  String get weekdaySunShort => 'D';

  @override
  String get weekdayMonShort => 'L';

  @override
  String get weekdayTueShort => 'M';

  @override
  String get weekdayWedShort => 'M';

  @override
  String get weekdayThuShort => 'J';

  @override
  String get weekdayFriShort => 'V';

  @override
  String focusStartRibatTitle(Object context) {
    return 'Ribat : $context';
  }

  @override
  String focusStartUntilPrayerTitle(Object prayer) {
    return 'Focus jusqu\'à $prayer';
  }

  @override
  String get focusStartSessionDefault => 'Session de focus';

  @override
  String focusStartPomodoroPrefix(Object context) {
    return 'Pomodoro : $context';
  }

  @override
  String get focusStartPomodoroDefault => 'Focus Pomodoro';

  @override
  String get focusStartOpenDefault => 'Focus libre';

  @override
  String get focusStartButton => 'Commencer maintenant';

  @override
  String get focusTodaySummaryEmpty => 'Aucune session de focus aujourd\'hui';

  @override
  String focusTodaySummaryCount(Object count, Object minutes) {
    return 'Aujourd\'hui : $count sessions · $minutes min';
  }

  @override
  String get focusLinkButtonDefault => 'Lier à une tâche ou un projet';

  @override
  String focusLinkTasksTab(Object count) {
    return 'Aujourd\'hui ($count)';
  }

  @override
  String focusLinkProjectsTab(Object count) {
    return 'Projets ($count)';
  }

  @override
  String get focusLinkNoTasks => 'Aucune tâche prévue aujourd\'hui';

  @override
  String get focusLinkNoProjects => 'Aucun projet ajouté';

  @override
  String focusLinkGoalPrefix(Object target, Object unit) {
    return 'Objectif : $target $unit';
  }

  @override
  String get focusLinkGoalTimeHint => ' (suivi auto du temps)';

  @override
  String get focusLinkGoalLogHint => ' (noté dans l\'historique)';

  @override
  String get focusLinkDailyTaskFallback => 'Tâche du jour';

  @override
  String focusLinkProjectCountOne(Object count) {
    return '$count tâche liée';
  }

  @override
  String focusLinkProjectCountMany(Object count) {
    return '$count tâches liées';
  }

  @override
  String get focusLinkedProjectLabel => 'Projet lié';

  @override
  String get focusLinkedTaskLabel => 'Tâche liée';

  @override
  String get focusUnlinkTooltip => 'Dissocier';

  @override
  String get focusPreset15m => '15m';

  @override
  String get focusPreset25mPomo => '25m Pomodoro';

  @override
  String get focusPreset45m => '45m';

  @override
  String get focusPreset1h => '1h';

  @override
  String get focusPreset1h30m => '1h 30m';

  @override
  String get focusPreset2h => '2h';

  @override
  String get focusCustomDurationTitle => 'Régler la durée';

  @override
  String get focusUnitHours => 'Heures';

  @override
  String get focusUnitMinutes => 'Minutes';

  @override
  String get focusUnitSeconds => 'Secondes';

  @override
  String get focusApplyDuration => 'Appliquer';

  @override
  String get focusCustomizeDurationBtn =>
      'Personnaliser heures, minutes et secondes';

  @override
  String get focusHeaderActiveDefault => 'Session en cours';

  @override
  String focusHeaderUntilPrayer(Object prayer) {
    return 'Focus jusqu\'à $prayer';
  }

  @override
  String get focusHeaderUntilAdhan => 'Focus jusqu\'à l\'Adhan';

  @override
  String get focusHeaderOpenStopwatch => 'Chronomètre libre';

  @override
  String get focusHeaderPomodoroSmart => 'Pomodoro (25m focus + 5m pause)';

  @override
  String get focusHeaderCustomTimer => 'Minuteur personnalisé';

  @override
  String get focusSubOpenActive =>
      'Temps libre — reste concentré jusqu\'à la fin';

  @override
  String get focusSubPausedHint => 'Appuie sur Reprendre pour continuer';

  @override
  String get focusSubActiveNow => 'Session active';

  @override
  String focusSubAdhanDuration(Object duration, Object time) {
    return 'Adhan $time · Durée : $duration';
  }

  @override
  String get focusSubOpenIdle => 'Compte le temps écoulé sans limite';

  @override
  String focusSubSelectedDuration(Object duration) {
    return 'Durée choisie : $duration';
  }

  @override
  String focusShortHour(Object n) {
    return '${n}h';
  }

  @override
  String focusShortMinute(Object n) {
    return '${n}m';
  }

  @override
  String focusShortSecond(Object n) {
    return '${n}s';
  }

  @override
  String get statsYourConsistency => 'Constance';

  @override
  String get statsWeeklyConsistencyTitle => 'Constance hebdomadaire';

  @override
  String get statsNoDueThisWeek => 'Aucune tâche prévue cette semaine';

  @override
  String statsDoneOfDue(Object done, Object due) {
    return '$done sur $due tâches accomplies';
  }

  @override
  String statsStreakDays(Object count) {
    return 'Série : $count jours';
  }

  @override
  String get statsSmartInsightsTitle => 'Aperçu intelligent';

  @override
  String statsMostProductiveTime(Object phase) {
    return 'Moment le plus béni et productif : $phase';
  }

  @override
  String statsMostSkippedHint(Object title) {
    return 'Plus souvent passée : « $title » — essaie de réduire l\'objectif ou changer l\'horaire';
  }

  @override
  String get statsWeeklyPulseTitle => 'Rythme de la semaine';

  @override
  String get statsWeeklyActivitiesTitle => 'Activités de la semaine';

  @override
  String statsMonthPrefix(Object count) {
    return 'Mois : $count';
  }

  @override
  String get statsFocusMinutesTitle => 'Minutes de focus';

  @override
  String statsSessionsCompleted(Object count) {
    return '$count sessions terminées';
  }

  @override
  String get statsMonthlyReflectionsTitle => 'Réflexions du mois';

  @override
  String get statsMonthlyReflectionsSub => 'Écriture et bilan';

  @override
  String get statsIndependentTitle => 'Tâches libres';

  @override
  String get statsIndependentSub => 'Hors des prières';

  @override
  String get statsPrayerDistributionTitle => 'Répartition par prière';

  @override
  String get statsScopeProjects => 'Projets';

  @override
  String get statsScopeActivities => 'Activités';

  @override
  String get statsNoProjectsTitle => 'Aucun projet pour l\'instant';

  @override
  String get statsNoProjectsSub =>
      'Crée un projet ou lie des activités pour voir les statistiques.';

  @override
  String statsProjectWeeklySummary(Object done, Object due, Object total) {
    return '$total tâches • $done sur $due cette semaine';
  }

  @override
  String statsProjectMonthlyTotal(Object count) {
    return 'Total du mois : $count';
  }

  @override
  String get statsProjectGroupsDistribution => 'Répartition par groupe';

  @override
  String get statsNoActivitiesTitle => 'Aucune activité pour l\'instant';

  @override
  String get statsNoActivitiesSub =>
      'Ajoute une activité ou habitude pour suivre ses statistiques.';

  @override
  String get statsSearchActivityHint => 'Rechercher par nom...';

  @override
  String get statsSearchActivityShortHint => 'Rechercher…';

  @override
  String get statsNoMatchingActivitiesTitle => 'Aucune activité trouvée';

  @override
  String get statsNoMatchingActivitiesSub =>
      'Essaie d\'autres mots ou efface la recherche.';

  @override
  String statsActivityWeeklyDone(Object done, Object due) {
    return '$done sur $due cette semaine';
  }

  @override
  String statsTotalCompletedAllTime(Object count) {
    return 'Total accompli : $count';
  }

  @override
  String statsTotalSkippedAllTime(Object count) {
    return 'Passées : $count';
  }

  @override
  String get statsWeeklyNumericProgress => 'Progrès chiffré cette semaine';

  @override
  String get projectGroupAddTitle => 'Ajouter un groupe ou domaine';

  @override
  String get projectGroupNameLabel => 'Nom du groupe *';

  @override
  String get projectGroupNameHint => 'Ex. : Technique, Marketing...';

  @override
  String get projectGroupDescLabel => 'Description (facultatif)';

  @override
  String get projectGroupDescHint =>
      'Ex. : Tout ce qui touche au développement...';

  @override
  String get projectGroupAdding => 'Ajout…';

  @override
  String get projectGroupAddBtn => 'Ajouter';

  @override
  String get projectRenameEmptyErr => 'Saisis le nouveau nom du projet.';

  @override
  String get projectRenameDuplicateErr => 'Un autre projet porte déjà ce nom.';

  @override
  String get projectRenameFailedErr =>
      'Impossible de renommer le projet. Réessaie.';

  @override
  String get projectRenameTitle => 'Renommer le projet';

  @override
  String get projectRenameNewLabel => 'Nouveau nom';

  @override
  String get projectRenameSaving => 'Enregistrement…';

  @override
  String get projectDeleteWithTasksDone =>
      'Projet et toutes ses tâches supprimés.';

  @override
  String get projectDeleteKeepTasksDone =>
      'Projet supprimé ; tâches conservées.';

  @override
  String projectDeleteTitle(Object name) {
    return 'Supprimer « $name »';
  }

  @override
  String get projectDeleteChooseMsg =>
      'Choisis quoi faire des tâches de ce projet :';

  @override
  String get projectDeleteKeepTasksBtn =>
      'Supprimer le projet et délier les tâches';

  @override
  String get projectDeleteDeleting => 'Suppression…';

  @override
  String get projectDeleteAllTasksBtn =>
      'Supprimer le projet et toutes ses tâches';

  @override
  String get activityRepOnce => 'Une fois';

  @override
  String get activityRepOpenLong => 'Ouverte (jusqu\'à achèvement)';

  @override
  String get activityUndoDone => 'Annuler';

  @override
  String get activityMarkDone => 'Terminer';

  @override
  String get activityAddProgress => 'Ajouter progrès';

  @override
  String get activityUnskip => 'Ne plus passer';

  @override
  String get activitySkipToday => 'Passer aujourd\'hui';

  @override
  String get activityEdit => 'Modifier';

  @override
  String get activityDelete => 'Supprimer';

  @override
  String activityDoneSnack(Object title) {
    return '« $title » terminé ✓';
  }

  @override
  String activityUndoneSnack(Object title) {
    return '« $title » annulé';
  }

  @override
  String activityProgressAddedSnack(Object title, Object unit, Object value) {
    return '$value $unit ajoutés à « $title »';
  }

  @override
  String activitySkippedTodaySnack(Object title) {
    return '« $title » passé pour aujourd\'hui.';
  }

  @override
  String activityStoppedFutureSnack(Object title) {
    return '« $title » arrêté pour la suite.';
  }

  @override
  String activityDeletedSnack(Object title) {
    return '« $title » supprimé.';
  }

  @override
  String get activityFreeTask => 'Activité libre';

  @override
  String get activityNewTitle => 'Nouvelle activité';

  @override
  String get activityTemplatesBtn => 'Modèles';

  @override
  String activityAddPastNotice(Object date) {
    return 'Sera ajoutée au journal du $date';
  }

  @override
  String activityAddFutureNotice(Object date) {
    return 'Débutera le $date';
  }

  @override
  String get activityTitleHint => 'Nom de l\'activité ou tâche…';

  @override
  String get activityNotesHint => 'Notes ou intention (facultatif)';

  @override
  String get activitySectionPrayerTime => 'Prière et horaire';

  @override
  String get activityAfterPrayer => 'Après la prière';

  @override
  String get activityBeforePrayer => 'Avant la prière';

  @override
  String get activityFreeTimeTitle => 'Horaire de l\'activité';

  @override
  String get activitySectionRepeat => 'Répétition';

  @override
  String get activitySectionExtra => 'Options supplémentaires';

  @override
  String get activityMeasurableTitle => 'Objectif chiffré';

  @override
  String get activityMeasurableSub => 'Ex. : 20 pages, 15 minutes';

  @override
  String get activityCustomReminderTitle => 'Rappel personnalisé';

  @override
  String get activityCustomReminderTimeTitle => 'Heure du rappel';

  @override
  String activityCustomReminderValue(Object time) {
    return 'À $time  (modifier)';
  }

  @override
  String get activityLinkProjectTitle => 'Lier à un projet';

  @override
  String get activityAppearanceTitle => 'Icône et couleur';

  @override
  String get activityOpenRepeatDesc =>
      'Tâche ouverte — visible chaque jour jusqu\'à la fin';

  @override
  String activityOnceRepeatDate(Object date) {
    return 'Prévue le : $date';
  }

  @override
  String get wordBefore => 'Avant';

  @override
  String get wordAfter => 'Après';

  @override
  String projectRenamedSnack(Object name) {
    return 'Projet renommé en « $name ».';
  }

  @override
  String get projectNotFound => 'Projet introuvable ou supprimé.';

  @override
  String get projectAddExistingTasks => 'Ajouter des tâches existantes';

  @override
  String get projectDeleteMenuLabel => 'Supprimer le projet';

  @override
  String get projectEmptyGroupsTitle => 'Aucun groupe dans ce projet';

  @override
  String get projectEmptyGroupsSub =>
      'Ajoute un premier groupe pour organiser tes tâches';

  @override
  String get projectGeneralTasks => 'Tâches générales';

  @override
  String get projectGeneralTasksSub => 'Tâches non liées à un groupe';

  @override
  String projectTaskAddedTo(Object target) {
    return 'Tâche ajoutée à $target.';
  }

  @override
  String projectGroupRenamedSnack(Object name) {
    return 'Groupe renommé en « $name »';
  }

  @override
  String get projectGroupDeletedSnack =>
      'Groupe supprimé ; tâches déplacées vers Général.';

  @override
  String get projectGroupEditTitle => 'Renommer le groupe';

  @override
  String get projectGroupNewNameHint => 'Nouveau nom du groupe…';

  @override
  String get projectGroupDeleteTooltip =>
      'Supprimer le groupe (garder les tâches)';

  @override
  String get projectAddNewGroupCard => 'Ajouter un nouveau groupe';

  @override
  String get bulkAssignPickProjectErr =>
      'Sélectionne un projet ou saisis un nom.';

  @override
  String get bulkAssignPickTaskErr =>
      'Sélectionne au moins une tâche à déplacer.';

  @override
  String bulkAssignDoneSnack(Object count, Object project) {
    return '$count tâches déplacées vers « $project ».';
  }

  @override
  String get bulkAssignTitle => 'Assigner des tâches';

  @override
  String get bulkAssignSubtitle =>
      'Déplace plusieurs tâches en gardant leur historique';

  @override
  String get bulkAssignTargetProject => 'Projet cible';

  @override
  String get bulkAssignNewProject => 'Nouveau projet';

  @override
  String get bulkAssignNewProjectHint =>
      'Nom du projet (ex. : Mémorisation Coran)';

  @override
  String get bulkAssignGroupLabel => 'Groupe dans le projet';

  @override
  String get bulkAssignSearchHint => 'Rechercher une tâche ou un projet...';

  @override
  String get bulkAssignClearUnassigned => 'Retirer sans projet';

  @override
  String bulkAssignUnassignedCount(Object count) {
    return 'Sans projet ($count)';
  }

  @override
  String get bulkAssignClearAll => 'Tout désélectionner';

  @override
  String get bulkAssignSelectAll => 'Tout sélectionner';

  @override
  String bulkAssignSelectedCount(Object count) {
    return '$count sélectionnées';
  }

  @override
  String get bulkAssignEmpty => 'Aucune tâche disponible à déplacer';

  @override
  String get bulkAssignMoving => 'Déplacement...';

  @override
  String get bulkAssignChooseTasks => 'Choisir les tâches';

  @override
  String bulkAssignMoveCount(Object count) {
    return 'Déplacer ($count) vers le projet';
  }

  @override
  String get tplFilterLinkedPrayer => 'Lié à la prière';

  @override
  String get tplFilterMeasurable => 'Quantifiable';

  @override
  String get tplFilterPeriodic => 'Hebdo & Mensuel';

  @override
  String get tplTitle => 'Modèles d\'activités';

  @override
  String get tplSubtitle => 'Choisis un modèle prêt ou adapte-le à ton rythme';

  @override
  String get tplSearchHint =>
      'Rechercher wird, sunna, focus, aumône, sommeil...';

  @override
  String get tplNoResults => 'Aucun modèle trouvé';

  @override
  String get tplFreeTaskBadge => 'Tâche libre';

  @override
  String get tplCatWorship => 'Adoration & Dhikr';

  @override
  String get tplCatSelfDev => 'Développement personnel';

  @override
  String get tplCatDigitalCalm => 'Calme numérique & sommeil';

  @override
  String get tplCatHealth => 'Santé & sport';

  @override
  String get tplCatFinance => 'Finances & aumône';

  @override
  String get tplCatDiet => 'Alimentation';

  @override
  String get tplCatRelations => 'Relations';

  @override
  String get tplCatBodyCare => 'Soin de soi';

  @override
  String get tplCatQuitHabits => 'Arrêter les mauvaises habitudes';

  @override
  String get tplCatHome => 'Maison';

  @override
  String get tplCatLifestyle => 'Mode de vie';

  @override
  String get prayerMethodMwl => 'Ligue Islamique Mondiale';

  @override
  String get prayerMethodEgyptian => 'Autorité Générale Égyptienne';

  @override
  String get prayerMethodEgyptianShort => 'Égyptienne';

  @override
  String get prayerMethodKarachi => 'Univ. de Karachi';

  @override
  String get prayerMethodKarachiShort => 'Karachi';

  @override
  String get prayerMethodUmmAlQura => 'Umm Al-Qura';

  @override
  String get prayerMethodDubai => 'Dubaï';

  @override
  String get locGpsDisabled =>
      'Le GPS est désactivé. Active-le ou passe en mode manuel.';

  @override
  String get locDesktopApprox =>
      'Position automatique approximative activée sur ordinateur.';

  @override
  String get locUnavailableUseManual =>
      'Service de localisation indisponible ; utilise le mode manuel.';

  @override
  String get locPermissionDeniedForever =>
      'Permission refusée définitivement. Active-la dans les réglages.';

  @override
  String get locPermissionDenied => 'Permission de localisation refusée.';

  @override
  String locUpdatedCoords(Object lat, Object lon) {
    return 'Position mise à jour ($lat, $lon) ; méthode et école conservées.';
  }

  @override
  String get locUpdatedSchedule => 'Horaires de prière actualisés.';

  @override
  String get locSearchNotFound =>
      'Lieu introuvable. Essaie une ville, un quartier ou un pays.';

  @override
  String get locSearchFailed => 'Recherche impossible. Réessaie.';

  @override
  String locSetSnack(Object label, Object method) {
    return 'Lieu défini : $label • $method';
  }

  @override
  String get locSourceHeader => 'Source de localisation';

  @override
  String get locModeAuto => 'Automatique (GPS)';

  @override
  String get locModeManual => 'Manuel';

  @override
  String get locAsrMadhabHeader => 'École juridique pour l\'Asr';

  @override
  String get locMadhabShafi => 'Chafiite / Standard';

  @override
  String get locMadhabHanafi => 'Hanafite';

  @override
  String get locMadhabFooter =>
      'Affecte uniquement l\'heure de l\'Asr (légèrement plus tardive chez les Hanafites).';

  @override
  String get locMethodHeader => 'Méthode de calcul';

  @override
  String get locMethodFooter =>
      'Les méthodes varient selon les angles du Fajr et de l\'Isha par région.';

  @override
  String locCurrentCoords(Object lat, Object lon) {
    return 'Coordonnées : $lat, $lon';
  }

  @override
  String get locAutoHint =>
      'Les horaires s\'actualisent automatiquement dès que possible.';

  @override
  String get locRefreshBtn => 'Actualiser';

  @override
  String get locNoCityWarning =>
      'Aucune ville choisie — horaire par défaut temporaire. Recherche ta ville.';

  @override
  String get locSearchHint => 'Rechercher une ville (ex. : Paris, France)';

  @override
  String get locSearching => 'Recherche…';

  @override
  String get locSearchBtn => 'Rechercher';

  @override
  String get locPopularCitiesBtn => 'Villes populaires';

  @override
  String get locPickResultLabel => 'Choisis le bon résultat :';

  @override
  String get notifPlatformUnsupported =>
      'Les notifications locales sont disponibles sur Android, iOS et macOS.';

  @override
  String get notifPermissionNeeded =>
      'Autorise les notifications dans les réglages système.';

  @override
  String get notifSectionTitle => 'Alertes';

  @override
  String get notifEnableTitle => 'Activer les notifications';

  @override
  String get notifEnableSubSupported =>
      'Rappels d\'Adhan et d\'activités liées à la prière';

  @override
  String get notifEnableSubUnsupported =>
      'Disponible sur Android, iOS et macOS';

  @override
  String get notifPhasePromptsTitle => 'Rappels après la prière';

  @override
  String get notifPhasePromptsSub =>
      'Invite douce à choisir ton activité après la prière';

  @override
  String get notifExactAlarmTitle => 'Alarme exacte';

  @override
  String get notifExactAlarmSub =>
      'Garantit des alertes d\'Adhan précises sur Android';

  @override
  String get notifGranted => 'Accordé';

  @override
  String get notifNeedsEnable => 'À activer';

  @override
  String get notifBatteryTitle => 'Exemption batterie';

  @override
  String get notifBatterySub =>
      'Empêche le système de bloquer les alertes en arrière-plan';

  @override
  String get notifEnabled => 'Activé';

  @override
  String get notifDisabled => 'Désactivé';

  @override
  String get notifPrepHeader => 'Préparation avant la prière';

  @override
  String get notifQuietModeTitle => 'Mode calme avant la prière';

  @override
  String get notifQuietModeSub =>
      'Envoie un rappel serein avant l\'entrée de l\'heure';

  @override
  String get notifLeadLabel => 'Rappeler avant la prière';

  @override
  String notifMinutesValue(Object n) {
    return '$n min';
  }

  @override
  String notifMinShort(Object n) {
    return '${n}m';
  }

  @override
  String get notifWindowHeader => 'Fenêtre de prière';

  @override
  String get notifSlotDurationTitle => 'Durée par défaut';

  @override
  String get notifSlotDurationFooter =>
      'Sert à calculer les rappels « après la prière » (20 min par défaut).';

  @override
  String get notifReliabilityHeader => 'Fiabilité en arrière-plan';

  @override
  String get notifBatteryExemptTitle => 'Exclure de l\'économie d\'énergie';

  @override
  String get notifBatteryExemptSub =>
      'Important sur Xiaomi, Huawei & Oppo pour recevoir les alertes à l\'heure';

  @override
  String get notifBatteryMobileOnly =>
      'Réglage disponible sur mobile (Android / iOS).';

  @override
  String get notifOpenSettingsFailed =>
      'Impossible d\'ouvrir les réglages. Ouvre-les manuellement.';

  @override
  String get notifOpenSettingsUnavailable =>
      'Impossible d\'ouvrir les réglages sur cet appareil.';

  @override
  String get lockTimeoutImmediate => 'Immédiat';

  @override
  String lockTimeoutSec(Object n) {
    return '${n}s';
  }

  @override
  String lockTimeoutMin(Object n) {
    return '${n}m';
  }

  @override
  String lockTooManyAttempts(Object sec) {
    return 'Trop de tentatives erronées. Patiente $sec secondes.';
  }

  @override
  String get lockWrongCurrentPin => 'Code actuel incorrect.';

  @override
  String get lockEmptyNewPin =>
      'Saisis un nouveau code ou désactive le verrouillage.';

  @override
  String get lockPinMustBe4Digits => 'Le code doit comporter 4 chiffres.';

  @override
  String get lockPinMismatch => 'Les codes ne correspondent pas.';

  @override
  String get lockPinSaved => 'Code enregistré.';

  @override
  String get lockPinRemoved => 'Verrouillage supprimé.';

  @override
  String get lockCurrentPinLabel => 'Code actuel';

  @override
  String get lockNewPinLabel => 'Nouveau code';

  @override
  String get lockNewPasscodeLabel => 'Nouveau code secret';

  @override
  String get lockConfirmPinLabel => 'Confirmer le code';

  @override
  String get lockBiometricTitle => 'Déverrouillage biométrique';

  @override
  String get lockBiometricSub => 'Vérification rapide à l\'ouverture';

  @override
  String get lockAutoTimeoutLabel => 'Délai de verrouillage auto';

  @override
  String get lockUpdatePinBtn => 'Mettre à jour';

  @override
  String get lockEnablePinBtn => 'Activer le verrouillage';

  @override
  String get lockRemovePinBtn => 'Supprimer le verrouillage';

  @override
  String get lockManageTitle => 'Gérer le verrouillage';

  @override
  String get lockSetTitle => 'Définir un code';

  @override
  String get lockHeaderSub => 'Code à 4 chiffres pour ta confidentialité';

  @override
  String get lockShowDigits => 'Afficher';

  @override
  String get lockHideDigits => 'Masquer';

  @override
  String get quotesDuplicateSnack => 'Cette phrase est déjà dans ta liste.';

  @override
  String get quotesAddedSnack => 'Phrase ajoutée à ta liste.';

  @override
  String get quotesPinnedSnack => 'Phrase sélectionnée épinglée.';

  @override
  String get quotesTitle => 'Phrases inspirantes';

  @override
  String get quotesDisplayHeader => 'Affichage et rotation';

  @override
  String get quotesShowBannerTitle => 'Afficher une phrase sur l\'Accueil';

  @override
  String get quotesShowBannerSub =>
      'Une carte discrète en haut pour te rappeler ton intention';

  @override
  String get quotesModeRotating => 'Rotation auto';

  @override
  String get quotesModePinned => 'Épingler';

  @override
  String get quotesAddOwnHeader => 'Ajoute ta propre phrase';

  @override
  String get quotesInputHint => 'Écris une phrase ou adapte une suggestion…';

  @override
  String get quotesCustomListHeader => 'Ta liste personnalisée';

  @override
  String get quotesPinTooltip => 'Épingler cette phrase';

  @override
  String get quotesSuggestionsHeader =>
      'Suggestions (appuie pour modifier ou épingler)';

  @override
  String get quotesCopyEditTooltip => 'Copier pour modifier';

  @override
  String get quotesPinShortTooltip => 'Épingler';

  @override
  String get aboutAppName => 'Al-Ribat';

  @override
  String get aboutTagline =>
      'Ton compagnon pour organiser ta vie autour des prières';

  @override
  String aboutVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get aboutConceptHeader => 'L\'idée de l\'application';

  @override
  String get aboutConceptBody =>
      'Al-Ribat aide les musulmans à organiser leur journée autour des cinq prières quotidiennes plutôt que selon l\'horloge classique, pour plus de sérénité et de baraka dans le temps.';

  @override
  String get aboutFeaturesList =>
      '• Activités liées aux fenêtres de prière\n• Horaires précis et rappels personnalisés\n• Sessions de focus et statistiques intelligentes\n• Suivi des humeurs et réflexions';

  @override
  String get aboutSupportHeader => 'Support et politiques';

  @override
  String get aboutFeedbackTitle => 'Avis et suggestions';

  @override
  String get aboutFeedbackSub => 'Ouvre la page de retours et suggestions';

  @override
  String get aboutFeedbackOpenErr =>
      'Impossible d\'ouvrir le formulaire sur cet appareil.';

  @override
  String get aboutLinkOpenErr =>
      'Impossible d\'ouvrir le lien. Réessaie plus tard.';

  @override
  String get aboutPrivacyTitle => 'Politique de confidentialité';

  @override
  String get aboutTermsTitle => 'Conditions d\'utilisation';

  @override
  String get aboutLastUpdated => 'Dernière mise à jour : décembre 2026';

  @override
  String get aboutFeatPrayer =>
      'Organisez vos activités et habitudes autour des cinq prières';

  @override
  String get aboutFeatProjects =>
      'Projets et partage de modèles (.ribat, QR et Communauté)';

  @override
  String get aboutFeatFocus =>
      'Sessions de concentration, statistiques et rapports intelligents';

  @override
  String get aboutFeatAi =>
      'Assistant RibatAI (local hors ligne ou cloud avec votre clé API)';

  @override
  String get aboutFeatReflections =>
      'Réflexions quotidiennes et suivi d\'humeur';

  @override
  String get aboutFeatCustomize =>
      '6 langues et polices arabes personnalisées (dont Thmanyah)';

  @override
  String get aboutPrivacyHeading => 'Politique de confidentialité d\'Al-Ribat';

  @override
  String get aboutPrivacyBody =>
      '1. Protection locale des données (hors ligne d\'abord)\nNous croyons que vos données personnelles vous appartiennent exclusivement. Toutes vos données (activités, projets, humeurs, réflexions et préférences de style IA) sont stockées localement sur votre appareil par défaut.\n\n2. Synchronisation cloud facultative (Google Drive)\nVous pouvez choisir de vous connecter avec Google pour sauvegarder vos données dans le dossier caché de l\'application sur Google Drive (appDataFolder). Cette option est entièrement facultative et inaccessible aux développeurs.\n\n3. Partage de projets et communauté (.ribat et Cloud Firestore)\nL\'exportation et l\'importation de fichiers .ribat fonctionnent entièrement hors ligne avec une validation de sécurité stricte (limite de 512 Ko et filtrage des caractères dangereux). Lorsque vous choisissez explicitement de publier un projet via un code court (RBT-XXXXXX) ou dans le centre de modèles communautaires, seule la structure du projet (titre, icône, groupes, titres et horaires des tâches) est envoyée — jamais votre historique, vos réflexions, votre localisation ou vos rappels. L\'authentification anonyme Firebase sert uniquement à protéger la publication et le signalement.\n\n4. Assistant intelligent (RibatAI)\nRibatAI fonctionne localement hors ligne (modèles GGUF), ou en option via Groq Cloud avec votre propre clé API stockée localement dans un coffre chiffré.\n\n5. Autorisations requises\n• Localisation : uniquement pour calculer les horaires de prière avec précision.\n• Notifications et alarmes : pour les rappels de prières et d\'activités.\n• Service de premier plan (specialUse) : pour maintenir le minuteur de concentration précis.\n\n6. Sans publicité ni suivi\nL\'application ne contient aucune publicité ni suivi publicitaire (sans firebase-analytics ni AD_ID).\n\n7. Mises à jour de la politique\nCette politique peut être mise à jour. La version publiée est disponible sur al-ribat.pages.dev/privacy.';

  @override
  String get aboutTermsBody =>
      '1. Acceptation des conditions\nEn utilisant l\'application « Al-Ribat », vous acceptez ces conditions.\n\n2. Usage personnel équitable\nL\'application est destinée à un usage personnel et non commercial. Veuillez ne pas procéder à de l\'ingénierie inverse ni perturber les services.\n\n3. Exactitude des horaires et responsabilité\nL\'application est fournie « en l\'état ». Les développeurs ne peuvent être tenus responsables des légères variations liées aux méthodes de calcul astronomique.\n\n4. Projets partagés et modèles communautaires\nEn publiant un projet, vous confirmez qu\'il ne contient aucun contenu abusif, trompeur ou illégal. Les modèles signalés peuvent être retirés.\n\n5. Assistant intelligent (RibatAI)\nRibatAI est un outil de productivité uniquement. Ses suggestions ne constituent pas une fatwa religieuse ni un avis médical ou juridique.\n\n6. Propriété intellectuelle\nTous les droits relatifs au nom, au design et à l\'identité appartiennent aux développeurs d\'Al-Ribat.\n\n7. Contact et support\nPour toute question, plainte ou suggestion : mostafayasser.online/feedback.';

  @override
  String get syncRestoreModeSub =>
      'Choisis comment traiter tes données actuelles :';

  @override
  String get syncMergeTitle => 'Fusionner avec les données actuelles';

  @override
  String get syncMergeSub =>
      'Conserve tes données et ajoute le contenu du fichier';

  @override
  String get syncReplaceTitle => 'Remplacer les données actuelles';

  @override
  String get syncReplaceSub =>
      'Efface tes données et restaure uniquement le fichier';

  @override
  String get syncSignInOk => 'Connexion réussie.';

  @override
  String get syncCloudRestoreTitle => 'Restaurer depuis Google Drive';

  @override
  String get syncCloudMergedOk => 'Sauvegarde cloud fusionnée.';

  @override
  String get syncCloudRestoredOk => 'Sauvegarde cloud restaurée.';

  @override
  String syncGcalOk(Object count) {
    return '$count événements synchronisés avec Google Agenda.';
  }

  @override
  String get syncGcalErr => 'Impossible de synchroniser avec Google Agenda.';

  @override
  String get syncIcsOk => 'Fichier calendrier (.ics) prêt.';

  @override
  String get syncIcsErr => 'Impossible d\'exporter le calendrier.';

  @override
  String get syncImportTitle => 'Importer une sauvegarde';

  @override
  String get syncImportMergedOk => 'Données importées fusionnées.';

  @override
  String get syncImportReplacedOk => 'Données remplacées par la sauvegarde.';

  @override
  String get syncImportErr => 'Impossible d\'importer la sauvegarde.';

  @override
  String get syncShareMobileOk => 'Fichier prêt à partager.';

  @override
  String get syncShareDesktopOk => 'Copie du fichier enregistrée.';

  @override
  String get syncShareErr => 'Impossible de partager le fichier.';

  @override
  String get syncLocationMenuTitle => 'Emplacement de sauvegarde auto';

  @override
  String get syncLocationChangeTitle => 'Changer l\'emplacement';

  @override
  String get syncLocationChangeSub => 'Choisir un nouveau dossier ou chemin';

  @override
  String get syncLocationOpenTitle => 'Ouvrir le dossier actuel';

  @override
  String get syncLocationOpenSub => 'Afficher dans le gestionnaire de fichiers';

  @override
  String get syncLocationResetTitle => 'Chemin par défaut';

  @override
  String get syncLocationResetSub => 'Utiliser le dossier par défaut de l\'app';

  @override
  String get syncFolderOpenedOk => 'Dossier ouvert.';

  @override
  String get syncPathResetOk => 'Chemin par défaut restauré.';

  @override
  String get syncPickFileTitle => 'Choisir le chemin du fichier auto';

  @override
  String get syncPickFolderTitle => 'Choisir le dossier auto';

  @override
  String get syncPathChangedOk => 'Emplacement mis à jour.';

  @override
  String get syncPathChangeErr =>
      'Impossible de modifier l\'emplacement sur cet appareil.';

  @override
  String get syncResetMenuTitle => 'Réinitialisation et suppression';

  @override
  String get syncResetMenuSub => 'Choisis précisément la portée :';

  @override
  String get syncResetSettingsOnlyTitle =>
      'Réinitialiser les réglages uniquement';

  @override
  String get syncResetSettingsOnlySub =>
      'Thème, prière et alertes sans supprimer tes données';

  @override
  String get syncResetDataOnlyTitle => 'Supprimer les données uniquement';

  @override
  String get syncResetDataOnlySub =>
      'Activités, projets, réflexions, focus et chats IA';

  @override
  String get syncResetFactoryTitle => 'Tout effacer et réinitialiser';

  @override
  String get syncResetFactorySub =>
      'Réinitialisation usine complète (inclut le code PIN)';

  @override
  String get syncResetSettingsDone => 'Réglages réinitialisés.';

  @override
  String get syncResetFactoryConfirmTitle => 'Réinitialisation d\'usine ?';

  @override
  String get syncResetDataConfirmTitle => 'Supprimer toutes les données ?';

  @override
  String get syncResetFactoryConfirmMsg =>
      'Toutes tes données, clés API, code PIN et réglages seront effacés définitivement.';

  @override
  String get syncResetDataConfirmMsg =>
      'Toutes tes données seront effacées mais tes réglages et ton code PIN seront conservés.';

  @override
  String get syncResetFactoryConfirmBtn => 'Confirmer la réinitialisation';

  @override
  String get syncResetDataConfirmBtn => 'Confirmer la suppression';

  @override
  String get syncResetFactoryDone => 'Application entièrement réinitialisée.';

  @override
  String get syncResetDataDone => 'Données supprimées ; réglages conservés.';

  @override
  String get syncCloudHeader => 'Synchronisation cloud (Google)';

  @override
  String get syncGoogleAccountFallback => 'Compte Google';

  @override
  String get syncNotConnected => 'Non connecté au cloud';

  @override
  String get syncAvailable => 'Synchronisation prête';

  @override
  String get syncSignInPrompt =>
      'Connecte-toi pour une sauvegarde cloud privée';

  @override
  String get syncUnavailableDevice =>
      'Synchronisation cloud indisponible ici. Données stockées localement.';

  @override
  String get syncSignInBtn => 'Se connecter avec Google';

  @override
  String get syncUploadedOk => 'Sauvegarde envoyée sur Google Drive.';

  @override
  String get syncUploadDriveBtn => 'Envoyer';

  @override
  String get syncRestoreBtn => 'Restaurer';

  @override
  String get syncSignedOutOk => 'Déconnecté.';

  @override
  String get syncSignOutBtn => 'Se déconnecter';

  @override
  String get syncCalendarHeader => 'Intégration calendrier';

  @override
  String get syncGcalTileTitle => 'Synchroniser avec Google Agenda';

  @override
  String get syncGcalTileSubSignedIn =>
      'Crée un calendrier séparé « Al-Ribat — Prières »';

  @override
  String get syncGcalTileSubSignedOut =>
      'Connexion Google requise au préalable';

  @override
  String get syncGcalSignInFirst =>
      'Connecte-toi d\'abord avec Google pour synchroniser.';

  @override
  String get syncIcsTileTitle => 'Exporter le planning du jour (.ics)';

  @override
  String get syncIcsTileSub =>
      'Compatible Apple, Outlook & Google Agenda sans connexion';

  @override
  String get syncLocalHeader => 'Sauvegarde locale (JSON)';

  @override
  String get syncExportTitle => 'Exporter une sauvegarde';

  @override
  String get syncExportSub =>
      'Enregistrer activités, réflexions, sessions et réglages';

  @override
  String get syncExportOk => 'Sauvegarde enregistrée.';

  @override
  String get syncExportErr => 'Impossible de préparer la sauvegarde.';

  @override
  String get syncImportSub => 'Fusionner ou remplacer depuis un fichier JSON';

  @override
  String get syncAutoHeader => 'Sauvegarde locale automatique';

  @override
  String get syncAutoFooter =>
      'Met à jour le fichier à chaque modification pour protéger tes données.';

  @override
  String get syncManageHeader => 'Gestion des réglages';

  @override
  String get syncResetTileTitle => 'Réinitialiser par défaut';

  @override
  String get syncResetTileSub =>
      'Restaurer les réglages sans supprimer tes données';

  @override
  String get syncNeverSaved => 'Pas encore enregistré';

  @override
  String get syncAutoSwitchTitle => 'Activer la sauvegarde auto';

  @override
  String get syncAutoSwitchSub =>
      'Mettre à jour immédiatement à chaque modification';

  @override
  String syncLastUpdated(Object time) {
    return 'Dernière mise à jour : $time';
  }

  @override
  String get syncStatusActive => 'Actif';

  @override
  String get syncStatusStopped => 'Arrêté';

  @override
  String syncSaveErrorPrefix(Object err) {
    return 'Impossible d\'enregistrer ici : $err';
  }

  @override
  String get syncSaveNowBtn => 'Enregistrer';

  @override
  String get syncSavedNowOk => 'Fichier local mis à jour.';

  @override
  String get syncShareBtn => 'Partager';

  @override
  String get syncFileLocationBtn => 'Emplacement';

  @override
  String get aiStarterPrompt1 =>
      'Évalue la répartition de mes tâches entre les prières d\'aujourd\'hui';

  @override
  String get aiStarterPrompt2 =>
      'Ai-je un chevauchement ou une surcharge entre le Maghreb et l\'Isha ?';

  @override
  String get aiStarterPrompt3 =>
      'Propose un plan simple pour renforcer ma régularité cette semaine';

  @override
  String aiModelCloudPrefix(String name) {
    return 'Cloud · $name';
  }

  @override
  String aiModelLocalPrefix(String name) {
    return 'Local · $name';
  }

  @override
  String get aiModelLocalUnset => 'Local · Non défini';

  @override
  String get aiManageModelsAndSettings => 'Gérer les modèles et réglages';

  @override
  String get aiMenuNewChat => 'Nouvelle conversation';

  @override
  String aiMenuPreviousChatsCount(int count) {
    return 'Conversations précédentes ($count)';
  }

  @override
  String get aiMenuSettingsAndPermissions => 'Réglages et autorisations';

  @override
  String get aiMenuPreviewReflectionSummary => 'Aperçu du résumé de réflexion';

  @override
  String get aiMenuDeleteCurrentChat => 'Supprimer cette conversation';

  @override
  String get aiPreviousChatsTitle => 'Conversations précédentes';

  @override
  String aiMessagesCount(int count) {
    return '$count messages';
  }

  @override
  String get aiOptionsTooltip => 'Options';

  @override
  String get aiLoadHistoryError =>
      'Impossible de charger les conversations précédentes.';

  @override
  String get aiEmptyStateGreeting =>
      'Comment puis-je t\'aider à organiser ta journée ?';

  @override
  String get aiInputHint => 'Écris un message à ton assistant…';

  @override
  String get aiSettingsTitle => 'Assistant IA';

  @override
  String get aiProviderSectionTitle => 'Fournisseur IA';

  @override
  String get aiProviderCloudLabel => 'Cloud (Groq)';

  @override
  String get aiProviderLocalLabel => 'Local (Sur l\'appareil)';

  @override
  String get aiPermissionsSectionTitle => 'Autorisations d\'accès aux données';

  @override
  String get aiPermissionsCloudTab => 'Droits Cloud';

  @override
  String get aiPermissionsLocalTab => 'Droits Locaux';

  @override
  String get aiPermProactiveAlertsTitle => 'Alertes proactives intelligentes';

  @override
  String get aiPermProactiveAlertsSubtitle =>
      'Analyse locale pour t\'alerter en cas de surcharge ou de baisse de régularité';

  @override
  String get aiPermActivitiesTitle => 'Tâches et activités';

  @override
  String get aiPermActivitiesSubtitle =>
      'Accéder à tes tâches et à leur état d\'avancement quotidien';

  @override
  String get aiPermPrayerTitle => 'Horaires de prière';

  @override
  String get aiPermPrayerSubtitle =>
      'Équilibrer les tâches autour des prières et repérer les créneaux serrés';

  @override
  String get aiPermProjectsTitle => 'Projets';

  @override
  String get aiPermProjectsSubtitle =>
      'Partager les noms de projets et leur avancement';

  @override
  String get aiPermFocusTitle => 'Sessions de concentration';

  @override
  String get aiPermFocusSubtitle =>
      'Partager la durée hebdomadaire des sessions de concentration';

  @override
  String get aiPermReflectionsFullTitle => 'Réflexions complètes (texte brut)';

  @override
  String get aiPermReflectionsFullSubtitle =>
      'Sensible — partage directement le texte de tes réflexions';

  @override
  String get aiPermReflectionSummaryTitle => 'Résumé local de réflexion';

  @override
  String get aiPermReflectionSummarySubtitle =>
      'Résumées localement sans texte brut ; tu valides avant partage';

  @override
  String get aiPermissionsFooter =>
      'Toute catégorie désactivée ci-dessus n\'est jamais envoyée à l\'assistant.';

  @override
  String get aiGroqSectionTitle => 'Configuration de la clé Groq gratuite';

  @override
  String get aiGroqApiKeyLabel => 'Clé API Groq';

  @override
  String get aiGetFreeKey => 'Obtenir une clé gratuite';

  @override
  String get aiKeySaved => 'Enregistrée';

  @override
  String get aiSaveKey => 'Enregistrer la clé';

  @override
  String get aiGroqStepsGuide =>
      '1. Ouvre console.groq.com et connecte-toi par e-mail.\n2. Choisis API Keys puis Create API Key (gratuit, sans carte).\n3. Copie la clé commençant par gsk_ et colle-la ici.';

  @override
  String get aiGroqModelLabel => 'Modèle Groq utilisé';

  @override
  String get aiGroqModelBest => 'Qwen 3.8 27B (Optimal)';

  @override
  String get aiGroqModelFast => 'GPT-OSS 20B (Plus rapide)';

  @override
  String get aiLocalModelsSectionTitle => 'Modèles locaux sur l\'appareil';

  @override
  String aiLocalModelSpecsLine(
      int sizeMb, String ramGb, String quality, String speed) {
    return 'Taille : $sizeMb Mo · RAM : $ramGb Go · Arabe : $quality · $speed';
  }

  @override
  String get aiLocalModelActive => 'Actif ✓';

  @override
  String aiLocalModelDownloadingPct(int pct) {
    return 'Téléchargement ($pct %)…';
  }

  @override
  String get aiLocalModelActivate => 'Activer ce modèle';

  @override
  String aiLocalModelDownloadSize(int sizeMb) {
    return 'Télécharger · $sizeMb Mo';
  }

  @override
  String get aiCloudBullet1 =>
      '• Gratuit avec ta clé personnelle, sans carte bancaire';

  @override
  String get aiCloudBullet2 =>
      '• Tes données ne servent pas à entraîner les modèles cloud';

  @override
  String get aiCloudBullet3 =>
      '• Ultra rapide avec une très haute qualité linguistique';

  @override
  String get aiCloudBullet4 => '• Nécessite une connexion Internet';

  @override
  String get aiLocalBullet1 =>
      '• Confidentialité totale : rien ne quitte ton appareil';

  @override
  String get aiLocalBullet2 =>
      '• Fonctionne hors ligne après téléchargement du modèle';

  @override
  String get aiLocalBullet3 =>
      '• Utilise plus de stockage et de RAM en cours d\'exécution';

  @override
  String get aiLocalBullet4 =>
      '• Le modèle s\'exécute entièrement localement dans l\'app';

  @override
  String get aiWelcomeTitle => 'Bienvenue dans RibatAI';

  @override
  String get aiWelcomeBody =>
      'Ton compagnon pour organiser tes tâches autour des prières, repérer les conflits et proposer des projets en un geste — avec contrôle total de ta vie privée.';

  @override
  String get aiStartSetupCta => 'Commencer (4 étapes rapides)';

  @override
  String get aiChooseProviderTitle => 'Choisis le mode de fonctionnement';

  @override
  String get aiProviderCloudRecommended => 'Cloud (Groq) — recommandé';

  @override
  String get aiProviderLocalOffline => 'Local sur l\'appareil (hors ligne)';

  @override
  String get aiSetupCloudBullet1 =>
      'Gratuit avec une clé personnelle (sans carte)';

  @override
  String get aiSetupCloudBullet2 =>
      'Groq n\'entraîne pas ses modèles sur tes données';

  @override
  String get aiSetupCloudBullet3 => 'Très rapide sur tout appareil connecté';

  @override
  String get aiSetupLocalBullet1 =>
      '100 % privé — rien ne quitte ton téléphone';

  @override
  String get aiSetupLocalBullet2 =>
      'Fonctionne hors ligne après téléchargement';

  @override
  String get aiSetupLocalBullet3 => 'Nécessite assez d\'espace et de RAM';

  @override
  String get aiLocalModelsIntro =>
      'Modèles locaux disponibles (vérifie le stockage et la RAM avant de télécharger) :';

  @override
  String aiSetupLocalSpecLine(int sizeMb, String ramGb, String quality) {
    return 'Taille : $sizeMb Mo · RAM : $ramGb Go · Arabe : $quality';
  }

  @override
  String get aiDownloadBtn => 'Télécharger';

  @override
  String get aiUseGroqForNow => 'Utiliser Groq pour l\'instant';

  @override
  String get aiEnterGroqKeyTitle => 'Saisis ta clé Groq gratuite';

  @override
  String get aiEnterGroqKeySteps =>
      '1. Ouvre console.groq.com et connecte-toi par e-mail.\n2. Crée une clé API gratuite et colle-la ici.';

  @override
  String get aiOpenGroqConsole => 'Ouvrir console.groq.com';

  @override
  String get aiSetLocalPermissionsTitle => 'Définis les droits du modèle local';

  @override
  String get aiSetCloudPermissionsTitle => 'Définis les droits du modèle cloud';

  @override
  String get aiPermReflectionSummaryShort =>
      'Résumé local de réflexion (validé par toi)';

  @override
  String get aiAllPermissionsAndSettings => 'Tous les droits et réglages';

  @override
  String get aiSaveKeyAndStart => 'Enregistrer et commencer';

  @override
  String get aiStepNext => 'Suivant';

  @override
  String get aiStepBack => 'Retour';

  @override
  String get aiReflectionReviewTitle => 'Vérifier le résumé avant partage';

  @override
  String get aiReflectionReviewBody =>
      'Tes réflexions ont été résumées localement sans texte brut. Voici ce que recevra l\'assistant :';

  @override
  String get aiDoNotShare => 'Ne pas partager';

  @override
  String get aiApproveAndShare => 'Approuver et partager';

  @override
  String get aiTyping => 'Écrit…';

  @override
  String get aiReplyCopied => 'Réponse copiée';

  @override
  String get aiCopyBtn => 'Copier';

  @override
  String aiToolAddActivity(String title) {
    return 'Ajouter l\'activité : $title';
  }

  @override
  String aiToolInProject(String name) {
    return 'Dans le projet : $name';
  }

  @override
  String get aiToolSuggestedByAi => 'Suggéré par l\'assistant';

  @override
  String aiToolEditActivity(String title) {
    return 'Modifier l\'activité : $title';
  }

  @override
  String aiToolNewName(String name) {
    return 'Nouveau nom : $name';
  }

  @override
  String get aiToolUpdateSchedule =>
      'Mettre à jour l\'horaire ou la récurrence';

  @override
  String aiToolDeleteActivity(String title) {
    return 'Supprimer l\'activité : $title';
  }

  @override
  String get aiToolDeleteRequiresConfirm =>
      'Confirmation requise avant suppression définitive';

  @override
  String aiToolCreateProject(String name) {
    return 'Créer le projet : $name';
  }

  @override
  String get aiToolNewProject => 'Nouveau projet';

  @override
  String aiToolIncludesTasks(int count) {
    return 'Inclut $count tâches';
  }

  @override
  String get aiToolIgnore => 'Ignorer';

  @override
  String get aiToolConfirmAndAdd => 'Confirmer et ajouter';

  @override
  String get aiToolExecuted => 'Appliqué avec succès';

  @override
  String get aiToolDismissed => 'Suggestion ignorée';

  @override
  String aiDlResourceWarning(int sizeMb, String ramGb) {
    return '⚠️ Ressources requises avant téléchargement :\n• Stockage nécessaire : $sizeMb Mo\n• RAM recommandée : $ramGb Go\n• Wi-Fi recommandé';
  }

  @override
  String aiDlProgressMb(String received, String total) {
    return '$received / $total Mo';
  }

  @override
  String aiDlSpeedMb(String speed) {
    return '$speed Mo/s';
  }

  @override
  String get aiDlResumeLater => 'Reprendre plus tard';

  @override
  String get aiDlContinueBg => 'Continuer en arrière-plan';

  @override
  String get aiDlStartBtn => 'Lancer le téléchargement';

  @override
  String get aiDlCompletedReady => 'Téléchargement terminé et prêt';

  @override
  String aiDlPausedAtPct(int pct) {
    return 'En pause à $pct % · Appuie pour reprendre';
  }

  @override
  String aiDlSpeedWithPct(int pct, String speed) {
    return '$pct % · $speed Mo/s';
  }

  @override
  String get aiDlResumeBtn => 'Reprendre';

  @override
  String get aiDlPauseBtn => 'Pause';

  @override
  String get aiProactiveDismissToday => 'Masquer aujourd\'hui';

  @override
  String get aiProactiveDiscussCta => 'En discuter avec l\'assistant';

  @override
  String get actDetailsRepeat => 'Récurrence';

  @override
  String get actDetailsLinkedPrayer => 'Prière associée';

  @override
  String get actDetailsProject => 'Projet';

  @override
  String get actDetailsEdit => 'Modifier';

  @override
  String get actDetailsUndoDone => 'Annuler';

  @override
  String get actDetailsMarkDone => 'Marquer fait';

  @override
  String get actDetailsUndoSkip => 'Annuler le saut';

  @override
  String get actDetailsSkipToday => 'Passer aujourd\'hui';

  @override
  String actDetailsDailyGoal(int target, String unit) {
    return 'Objectif quotidien : $target $unit';
  }

  @override
  String actDetailsAchieved(int current, String unit) {
    return 'Réalisé : $current $unit';
  }

  @override
  String get actDetailsLogProgress => 'Noter un progrès';

  @override
  String get actRepeatOnce => 'Une fois';

  @override
  String get actRepeatDaily => 'Quotidien';

  @override
  String get actRepeatWeekly => 'Hebdomadaire';

  @override
  String get actRepeatMonthly => 'Mensuel';

  @override
  String get actRepeatOpenUntilDone => 'Ouverte (jusqu\'à réalisation)';

  @override
  String actProgressTitle(String title) {
    return 'Ajouter un progrès : $title';
  }

  @override
  String actProgressCurrent(int current, int target, String unit) {
    return 'Actuel : $current sur $target $unit';
  }

  @override
  String actProgressAmountLabel(String unit) {
    return 'Quantité à ajouter ($unit)';
  }

  @override
  String get actProgressHintExample => 'ex. 10';

  @override
  String get actProgressSubmit => 'Enregistrer';

  @override
  String get addActCreateNewProject => 'Créer un projet';

  @override
  String get addActGeneralGroup => 'Général (sans section)';

  @override
  String get addActAddGroupHint => 'Ajouter une section…';

  @override
  String get addActGroupLabel => 'Section';

  @override
  String get addActGeneralShort => 'Général';

  @override
  String get addActFreeLabel => 'Libre';

  @override
  String get addActRepeatOnceShort => '1 fois';

  @override
  String get addActSetExactTime => 'Définir une heure';

  @override
  String addActTimeAtChange(String time) {
    return '$time  (modifier)';
  }

  @override
  String get addActUnitPage => 'page';

  @override
  String get addActUnitMinute => 'min';

  @override
  String get addActUnitTime => 'fois';

  @override
  String get addActCustomUnitTitle => 'Unité personnalisée';

  @override
  String get addActCustomUnitHint => 'ex. rak\'a, verset, verre, heure…';

  @override
  String get addActCustomShort => 'Autre';

  @override
  String get addActGoalLabel => 'Objectif :';

  @override
  String get actFreeTasksTitle => 'Tâches libres (sans prière)';

  @override
  String actFreeTasksCount(int count) {
    return '$count activités';
  }

  @override
  String get actFreeTasksEmpty => 'Aucune tâche libre pour l\'instant';

  @override
  String get projTaskActionsTitle => 'Options de tâche';

  @override
  String get projTaskScheduleToday => 'Planifier aujourd\'hui';

  @override
  String get projTaskDetails => 'Détails de la tâche';

  @override
  String get projTaskEdit => 'Modifier la tâche';

  @override
  String get projTaskDelete => 'Supprimer la tâche';

  @override
  String get projTaskMoveGroup => 'Déplacer vers une section';

  @override
  String get projTaskDone => 'Terminée';

  @override
  String get projTaskDeletedSnack => 'Tâche supprimée';

  @override
  String get projTaskScheduledSnack => 'Tâche planifiée pour aujourd\'hui';

  @override
  String get projTaskEmptyGroup => 'Vide';

  @override
  String get projTaskAddTooltip => 'Ajouter une tâche';

  @override
  String get projTaskAddFirst => 'Ajoute la première tâche ici';

  @override
  String get projTaskAddNewTitle => 'Nouvelle tâche';

  @override
  String projGroupsCount(int count) {
    return '$count sections';
  }

  @override
  String get projOverviewTitle => 'Aperçu des projets';

  @override
  String projCountPill(int count) {
    return '$count projets';
  }

  @override
  String projDonePill(int count) {
    return '$count faites';
  }

  @override
  String projRemainingPill(int count) {
    return '$count restantes';
  }

  @override
  String get projAddFromTemplates => 'Ajouter depuis les modèles';

  @override
  String projHeaderStats(int groups, int done, int total) {
    return '$groups sections • $done sur $total tâches faites';
  }

  @override
  String get locManualTitle => 'Définir le lieu manuellement';

  @override
  String get locNoResults => 'Aucun résultat. Essaie une ville ou un pays.';

  @override
  String get locPopularCities => 'Villes populaires :';

  @override
  String get locOrSearchHint => 'Ou recherche une ville ou un quartier :';

  @override
  String get locSearchExample => 'ex. Le Caire ou Paris';

  @override
  String prayerRemainingUntilAdhan(String remaining) {
    return '$remaining avant l\'adhan';
  }

  @override
  String prayerTimeNowEndsAt(String endTime) {
    return 'Heure de prière — fin à $endTime';
  }

  @override
  String get prayerTimePassed => 'Ce créneau de prière est passé';

  @override
  String get welcomeTitle => 'Bienvenue dans Al-Ribat';

  @override
  String get welcomeLocBody =>
      'Pour calculer précisément les prières selon ta ville, choisis comment définir ta position :';

  @override
  String get welcomeLocAuto => 'Détecter automatiquement';

  @override
  String get welcomeLocManual => 'Choisir la ville manuellement';

  @override
  String get welcomeGpsDisabled =>
      'La localisation (GPS) est désactivée. Active-la ou choisis une ville.';

  @override
  String get welcomeGpsUnavailable =>
      'Service de localisation indisponible ici. Choisis une ville.';

  @override
  String get welcomeGpsPermission =>
      'L\'autorisation de localisation est requise.';

  @override
  String welcomeLocSetSnack(String place) {
    return 'Lieu défini : $place';
  }

  @override
  String get appLockReason => 'Vérifie pour déverrouiller Al-Ribat';

  @override
  String get appLockWrongPin => 'Code incorrect';

  @override
  String appLockTooMany(int seconds) {
    return 'Trop d\'essais. Attends $seconds s';
  }

  @override
  String get appLockAppName => 'Al-Ribat';

  @override
  String get appLockEnterPin => 'Saisis le code pour continuer';

  @override
  String get iconCatWorship => 'Culte';

  @override
  String get iconCatWork => 'Étude & Travail';

  @override
  String get iconCatHealth => 'Santé & Sport';

  @override
  String get iconCatLife => 'Vie & Habitudes';

  @override
  String iconSearchCurrent(String name) {
    return 'Rechercher (actuelle : $name)…';
  }

  @override
  String get iconSearchHint => 'Rechercher une icône…';

  @override
  String get iconNoMatch => 'Aucune icône correspondante';

  @override
  String get timeAmFull => 'AM';

  @override
  String get timePmFull => 'PM';

  @override
  String get timePickerTitle => 'Choisir l\'heure';

  @override
  String get timeAmBtn => 'AM';

  @override
  String get timePmBtn => 'PM';

  @override
  String get timeConfirmBtn => 'Confirmer';

  @override
  String get dayTomorrow => 'Demain';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get failGoogleSha1 =>
      'Connexion Google impossible (vérifie l\'empreinte SHA-1 et les réglages Google Play/Firebase).';

  @override
  String get failNoInternet =>
      'Aucune connexion Internet. Vérifie ton réseau et réessaie.';

  @override
  String get failInvalidData =>
      'Données invalides. Vérifie le fichier et réessaie.';

  @override
  String get failStorage => 'Impossible d\'enregistrer les données. Réessaie.';

  @override
  String get failLocation =>
      'Localisation impossible. Tu peux saisir ta ville dans les Réglages.';

  @override
  String get failPermission =>
      'Autorisation refusée. Active-la dans les réglages et réessaie.';

  @override
  String get failNotification =>
      'Impossible de régler les notifications. Vérifie qu\'elles sont activées.';

  @override
  String get failSync =>
      'Synchronisation impossible pour le moment. Tes données sont sûres en local.';

  @override
  String get failUnknown => 'Une erreur inattendue s\'est produite. Réessaie.';

  @override
  String projTaskDoneSnack(String title) {
    return '\"$title\" terminée ✓';
  }

  @override
  String projTaskUndoDoneSnack(String title) {
    return '\"$title\" décochée';
  }

  @override
  String projTaskDeletedTitleSnack(String title) {
    return '\"$title\" supprimée.';
  }

  @override
  String projTaskSkippedTitleSnack(String title) {
    return '\"$title\" passée aujourd\'hui.';
  }

  @override
  String projTaskEndedTitleSnack(String title) {
    return '\"$title\" arrêtée pour la suite.';
  }

  @override
  String projTaskAddedProgressSnack(String value, String unit, String title) {
    return '$value $unit ajouté à \"$title\"';
  }

  @override
  String get syncFirebaseNotConfigured =>
      'Firebase n\'est pas configuré sur cet appareil.';

  @override
  String get syncSignInRequired => 'Connecte-toi d\'abord pour synchroniser.';

  @override
  String get syncNoCloudBackup => 'Aucune sauvegarde cloud pour ce compte.';

  @override
  String get googleSignInCancelled => 'Connexion Google annulée.';

  @override
  String get googleAccountMismatch =>
      'Le compte Google choisi ne correspond pas à ton compte connecté.';

  @override
  String get googleScopeDenied =>
      'L\'autorisation Google requise n\'a pas été accordée.';

  @override
  String driveAccessFailed(int code) {
    return 'Accès à Google Drive impossible ($code).';
  }

  @override
  String driveUpdateFailed(int code) {
    return 'Mise à jour sur Google Drive échouée ($code).';
  }

  @override
  String driveUploadFailed(int code) {
    return 'Envoi vers Google Drive échoué ($code).';
  }

  @override
  String driveDownloadFailed(int code) {
    return 'Téléchargement depuis Google Drive échoué ($code).';
  }

  @override
  String get gcalTitle => 'Al-Ribat — Horaires de prière';

  @override
  String get gcalDesc => 'Horaires de prière et activités depuis Al-Ribat';

  @override
  String gcalCreateFailed(int code) {
    return 'Impossible de créer le calendrier Al-Ribat dans Google ($code).';
  }

  @override
  String get gcalMissingId => 'Google n\'a pas renvoyé l\'ID du calendrier.';

  @override
  String get gcalSyncFailed =>
      'Synchronisation Google Agenda impossible. Vérifie la connexion et les droits.';

  @override
  String icsPrayerSummary(String prayer) {
    return 'Prière de $prayer';
  }

  @override
  String icsPrayerDesc(String prayer) {
    return 'Heure de la prière de $prayer — Al-Ribat';
  }

  @override
  String get icsActivityDesc => 'Activité planifiée — Al-Ribat';

  @override
  String get icsShareSubject => 'Planning Al-Ribat (.ics)';

  @override
  String get icsSaveTitle => 'Exporter le planning du jour (.ics)';

  @override
  String get backupSaveDialog => 'Enregistrer la sauvegarde';

  @override
  String get backupPickDialog => 'Choisir le fichier de sauvegarde';

  @override
  String get backupEmptyFile => 'Fichier vide ou illisible.';

  @override
  String get backupInvalidSchema => 'Structure de fichier invalide.';

  @override
  String get backupUnsupportedVersion =>
      'Version de sauvegarde non prise en charge.';

  @override
  String get autoBackupSaveDialog => 'Enregistrer une copie auto';

  @override
  String get autoBackupMissing => 'Aucune sauvegarde auto disponible.';

  @override
  String get autoBackupEmpty => 'La sauvegarde auto est vide.';

  @override
  String get statsFeedbackGreat =>
      'Semaine équilibrée entre tâches et concentration — continue.';

  @override
  String get statsFeedbackGood =>
      'Bon rythme. Essaie d\'ajouter une courte session de focus.';

  @override
  String get statsFeedbackStart =>
      'Commence par un petit pas après chaque prière ; la régularité fait la différence.';

  @override
  String get statsGeneralNoGroup => 'Tâches générales (sans section)';

  @override
  String get fgPause => 'Pause';

  @override
  String get fgResume => 'Reprendre';

  @override
  String get fgChannelName => 'Sessions de focus — Al-Ribat';

  @override
  String get fgChannelDesc =>
      'Affiche le temps restant avec les boutons pause, reprendre, annuler et enregistrer.';

  @override
  String get fgDefaultTitle => 'Session de focus';

  @override
  String get fgPausedText =>
      'En pause · Appuie sur Reprendre ou Enregistrer (après 10 min)';

  @override
  String get fgActiveText =>
      'Session active · Mets en pause ou enregistre à tout moment';

  @override
  String notifAiDlTitle(String model, int pct) {
    return 'Téléchargement de $model ($pct %)';
  }

  @override
  String notifAiDlBody(String rec, String tot, String speed) {
    return '$rec / $tot Mo · $speed Mo/s';
  }

  @override
  String get notifAiDlChannel => 'Téléchargements RibatAI';

  @override
  String get notifAiDlChannelDesc =>
      'Suivre le téléchargement des modèles IA locaux.';

  @override
  String notifAiDlPausedTitle(String model, int pct) {
    return 'Téléchargement de $model en pause ($pct %)';
  }

  @override
  String notifAiDlPausedBody(String rec) {
    return '$rec Mo enregistrés · Ouvre l\'app pour reprendre';
  }

  @override
  String notifAiDlDoneTitle(String model) {
    return '$model téléchargé';
  }

  @override
  String get notifAiDlDoneBody => 'Le modèle est prêt hors ligne.';

  @override
  String get notifAiAlertsChannel => 'Alertes intelligentes RibatAI';

  @override
  String get notifActsChannel => 'Rappels d\'activités et habitudes';

  @override
  String get notifActsChannelDesc =>
      'Rappels pour tes tâches, habitudes et activités.';

  @override
  String get notifPrePrayerChannel => 'Rappels avant la prière';

  @override
  String get notifPrePrayerChannelDesc =>
      'Rappels calmes avant l\'heure de la prière.';

  @override
  String get notifPostPrayerChannel => 'Créneaux de prière et phases';

  @override
  String get notifPostPrayerChannelDesc =>
      'Messages après la prière pour planifier la suite.';

  @override
  String notifPrePrayerTitle(String prayer) {
    return '$prayer approche';
  }

  @override
  String get notifPrePrayerQuietBody =>
      'Mode calme actif. Termine et prépare-toi pour la prière.';

  @override
  String get notifPrePrayerReadyBody =>
      'Prépare-toi calmement pour la prochaine prière';

  @override
  String notifPostPrayerTitle(String prayer) {
    return 'Le créneau de $prayer commence';
  }

  @override
  String get notifPostPrayerBody =>
      'Quelle tâche veux-tu accomplir maintenant ?';

  @override
  String notifActivityDueTitle(String title) {
    return 'C\'est l\'heure de : $title';
  }

  @override
  String get notifFocusEndedTitle => 'Session de focus terminée';

  @override
  String get notifFocusEndedChannel => 'Fin de session de focus';

  @override
  String get hijriMonth1 => 'Mouharram';

  @override
  String get hijriMonth2 => 'Safar';

  @override
  String get hijriMonth3 => 'Rabia al-Awal';

  @override
  String get hijriMonth4 => 'Rabia al-Thani';

  @override
  String get hijriMonth5 => 'Joumada al-Oula';

  @override
  String get hijriMonth6 => 'Joumada al-Akhira';

  @override
  String get hijriMonth7 => 'Rajab';

  @override
  String get hijriMonth8 => 'Chaabane';

  @override
  String get hijriMonth9 => 'Ramadan';

  @override
  String get hijriMonth10 => 'Chawwal';

  @override
  String get hijriMonth11 => 'Dhou al-Qi\'da';

  @override
  String get hijriMonth12 => 'Dhou al-Hijja';

  @override
  String get hijriYearSuffix => 'H';

  @override
  String get quoteActive01 =>
      'Un petit pas aujourd\'hui construit l\'habitude de demain.';

  @override
  String get quoteActive02 =>
      'La constance vaut mieux que la hâte ; continue sereinement.';

  @override
  String get quoteActive03 => 'Une intention sincère allège chaque effort.';

  @override
  String get quoteActive04 =>
      'Ne remets pas à plus tard ce qui nourrit ton cœur.';

  @override
  String get quoteActive05 => 'Qui sème avec patience finit par récolter.';

  @override
  String get quoteActive06 =>
      'Qu\'Allah bénisse ton temps ; commence maintenant.';

  @override
  String get quoteActive07 =>
      'Une bonne habitude est un bienfait quotidien pour toi.';

  @override
  String get quoteActive08 =>
      'Celui qui s\'en remet à Allah et agit ne perd jamais.';

  @override
  String get quoteActive09 =>
      'Un peu mais régulier vaut mieux que beaucoup mais sporadique.';

  @override
  String get quoteActive10 => 'La régularité accomplit des merveilles.';

  @override
  String get quoteActive11 => 'Agis tant que l\'instant est entre tes mains.';

  @override
  String get quoteIdle01 =>
      'Cet instant est précieux — investis-le dans une action utile.';

  @override
  String get quoteIdle02 =>
      'Un moment libre est idéal pour semer une nouvelle habitude.';

  @override
  String get quoteIdle03 =>
      'Ne laisse pas ta journée filer — ajoute une action maintenant.';

  @override
  String get quoteIdle04 =>
      'Et si tu ajoutais une petite habitude qui éclaire ta journée ?';

  @override
  String get quoteIdle05 =>
      'Profite de ce calme pour fixer un objectif simple.';

  @override
  String get quoteIdle06 =>
      'La page est blanche — à toi d\'écrire cette journée.';

  @override
  String get quoteIdle07 =>
      'La pause fait du bien — fais en sorte que la suite compte.';

  @override
  String get aiQualityAcceptable => 'Correcte';

  @override
  String get aiQualityGood => 'Bonne';

  @override
  String get aiQualityExcellent => 'Excellente';

  @override
  String get aiModelBadgeLight => 'Léger';

  @override
  String get aiModelDescLight =>
      'Niveau minimal pour un arabe cohérent et une bonne vitesse sur les téléphones de milieu de gamme.';

  @override
  String get aiModelBadgeBalanced => 'Équilibré';

  @override
  String get aiModelDescBalanced =>
      'Stable et performant en arabe standard, en dialectes et pour suivre les consignes sans longue réflexion.';

  @override
  String get aiModelBadgeSmart => 'Avancé';

  @override
  String get aiModelDescSmart =>
      'Le seul modèle local retenu pour une excellente maîtrise de l’arabe, une compréhension fine et les actions de l’application ; nécessite un appareil puissant avec 8 Go de RAM ou plus.';

  @override
  String get aiLocalLowRamTip =>
      'Les modèles locaux fiables nécessitent un appareil puissant. Si votre appareil est modeste, utilisez temporairement le fournisseur cloud gratuit et rapide (Groq) pendant que nous préparons un modèle léger et performant.';

  @override
  String get aiModelSpeedFast => 'Rapide';

  @override
  String get aiModelSpeedMedium => 'Moyen';

  @override
  String aiAlertBusyTitle(String label) {
    return 'Créneau chargé $label';
  }

  @override
  String aiAlertBusyBody(int count, int minutes) {
    return 'Tu as $count tâches en ~$minutes min. On les répartit ?';
  }

  @override
  String aiAlertBusyPrompt(
      int count, String label, int minutes, String titles) {
    return 'J\'ai $count tâches $label ($minutes min) : $titles. Propose une meilleure répartition.';
  }

  @override
  String aiAlertFullDayTitle(int count) {
    return 'Journée chargée ($count tâches)';
  }

  @override
  String get aiAlertFullDayBody =>
      'Aucune tâche faite alors que le soir approche. On priorise l\'essentiel ?';

  @override
  String aiAlertFullDayPrompt(int count) {
    return 'Il me reste $count tâches aujourd\'hui. Aide-moi à fixer un plan réaliste avant de dormir.';
  }

  @override
  String get aiErrMissingGroqKey => 'Saisis d\'abord ta clé API Groq.';

  @override
  String get aiErrInvalidGroqKey =>
      'Clé Groq invalide ou expirée. Vérifie-la dans les Réglages.';

  @override
  String get aiErrGroqRateLimit =>
      'Limite Groq atteinte. Patiente un instant puis réessaie.';

  @override
  String get aiErrGroqModelUnavailable =>
      'Modèle Groq indisponible (404). Essaie un autre modèle dans les Réglages.';

  @override
  String aiErrGroqStatus(int code) {
    return 'Connexion Groq impossible (code $code).';
  }

  @override
  String get aiErrNoInternetRetry =>
      'Pas de connexion Internet. Vérifie ton réseau et réessaie.';

  @override
  String get aiErrGroqTimeout => 'Délai dépassé avec Groq. Réessaie.';

  @override
  String get aiErrLocalModelMissing =>
      'Fichier du modèle local manquant. Retélécharge-le dans les Réglages.';

  @override
  String get aiErrLocalModelRun =>
      'Impossible de lancer le modèle local. Essaie un modèle léger ou le Cloud.';

  @override
  String get aiErrLocalModelUnexpected =>
      'Erreur lors de l\'exécution du modèle local.';

  @override
  String aiErrDlStatus(int code) {
    return 'Téléchargement du modèle échoué (code $code).';
  }

  @override
  String get aiErrDlInterrupted =>
      'Téléchargement interrompu. Tu peux reprendre plus tard.';

  @override
  String get aiErrDlCorrupt =>
      'Fichier téléchargé incomplet ou corrompu (GGUF invalide).';

  @override
  String get aiErrDlNoInternet =>
      'Aucune connexion Internet pour terminer le téléchargement.';

  @override
  String get unitHourShort => 'h';

  @override
  String get unitMinShort => 'min';

  @override
  String get unitSecShort => 's';

  @override
  String get focusModeRibat => 'Jusqu\'à la prière';

  @override
  String get focusModePomodoro => 'Pomodoro intelligent';

  @override
  String get focusModeCustom => 'Minuteur perso';

  @override
  String get focusBreakOverTitle => 'Pause terminée ☕';

  @override
  String get focusBreakOverBody => 'Prêt pour une nouvelle session ?';

  @override
  String get focusShortBreakTitle => 'Courte pause ☕';

  @override
  String get focusShortBreakBody =>
      'Session terminée ! Prends 5 minutes de pause.';

  @override
  String get projTplCatAll => 'Tout';

  @override
  String get projTplCatFaith => 'Foi & Savoir';

  @override
  String get projTplCatTech => 'Tech & Travail';

  @override
  String get projTplCatLife => 'Vie & Bien-être';

  @override
  String get projTplSheetTitle => 'Modèles de projets';

  @override
  String get projTplSheetSubtitle =>
      'Choisis un modèle, explore ses étapes ou personnalise-le';

  @override
  String get projTplSearchHint => 'Rechercher : Coran, app, langue, finance...';

  @override
  String get projTplEmpty => 'Aucun modèle correspondant';

  @override
  String projTplGroupsBadge(int count) {
    return '$count sections';
  }

  @override
  String projTplTasksBadge(int count) {
    return '$count tâches';
  }

  @override
  String get projTplNameLabel => 'Nom du projet';

  @override
  String get projTplNameHint => 'Saisis le nom du projet...';

  @override
  String get projTplIncludeGroups => 'Inclure les sections et tâches';

  @override
  String get projTplPickBelow => 'Sélectionne les tâches souhaitées ci-dessous';

  @override
  String get projTplEmptyNotice => 'Crée un projet vide avec nom et icône';

  @override
  String get projTplDeselectAll => 'Tout décocher';

  @override
  String get projTplSelectAll => 'Tout sélectionner';

  @override
  String projTplCreateSelected(int count) {
    return 'Créer avec la sélection ($count)';
  }

  @override
  String get projTplCreateEmpty => 'Créer un projet vide';

  @override
  String get pt1Title => 'Mémorisation & méditation du Coran';

  @override
  String get pt1Desc => 'Étapes pour mémoriser, réviser et méditer le Coran';

  @override
  String get pt1G1 => 'Mémorisation & révision';

  @override
  String get pt1G1T1 => 'Mémoriser solidement les 5 premiers juz';

  @override
  String get pt1G1T2 => 'Réviser quotidiennement les passages appris';

  @override
  String get pt1G1T3 => 'Réciter un quart de hizb par cœur chaque jour';

  @override
  String get pt1G2 => 'Tafsir & réflexion';

  @override
  String get pt1G2T1 => 'Lire le tafsir des sourates prévues';

  @override
  String get pt1G2T2 => 'Noter des réflexions chaque semaine';

  @override
  String get pt1G3 => 'Lecture quotidienne';

  @override
  String get pt1G3T1 => 'Réciter 1 juz par jour posément';

  @override
  String get pt1G3T2 => 'Écouter un récitateur pour perfectionner le tajwid';

  @override
  String get pt2Title => 'Créer et lancer une app';

  @override
  String get pt2Desc => 'De la planification et du design jusqu\'au lancement';

  @override
  String get pt2G1 => 'Planification & architecture';

  @override
  String get pt2G1T1 => 'Définir les besoins et le schéma de données';

  @override
  String get pt2G1T2 => 'Découper les tâches en jalons';

  @override
  String get pt2G2 => 'Design & UX';

  @override
  String get pt2G2T1 => 'Créer l\'identité visuelle et l\'icône';

  @override
  String get pt2G2T2 => 'Esquisser les écrans principaux';

  @override
  String get pt2G3 => 'Développement & tests';

  @override
  String get pt2G3T1 => 'Développer les écrans';

  @override
  String get pt2G3T2 => 'Connecter la logique et la base de données';

  @override
  String get pt2G3T3 => 'Écrire les tests et corriger les bugs';

  @override
  String get pt2G4 => 'Lancement & marketing';

  @override
  String get pt2G4T1 => 'Préparer les captures et la fiche store';

  @override
  String get pt2G4T2 => 'Publier la v1 et recueillir les retours';

  @override
  String get pt3Title => 'Projet lecture & culture';

  @override
  String get pt3Desc =>
      'Plan pratique pour lire, résumer et appliquer des livres';

  @override
  String get pt3G1 => 'Liste de lecture';

  @override
  String get pt3G1T1 => 'Choisir 3 livres (Sîra, pensée, gestion)';

  @override
  String get pt3G1T2 => 'Lire 15 pages par jour';

  @override
  String get pt3G2 => 'Lecture & résumé';

  @override
  String get pt3G2T1 => 'Résumer les 10 idées clés de chaque livre';

  @override
  String get pt3G2T2 => 'Garder les citations dans Réflexions';

  @override
  String get pt3G3 => 'Mise en pratique';

  @override
  String get pt3G3T1 => 'Appliquer une habitude retenue chaque semaine';

  @override
  String get pt4Title => 'Maîtriser une nouvelle langue';

  @override
  String get pt4Desc =>
      'Parcours équilibré : vocabulaire, écoute, grammaire, oral';

  @override
  String get pt4G1 => 'Vocabulaire & écoute';

  @override
  String get pt4G1T1 => 'Apprendre 15 mots par jour en contexte';

  @override
  String get pt4G1T2 => 'Écouter un podcast éducatif 20 min';

  @override
  String get pt4G2 => 'Grammaire & pratique';

  @override
  String get pt4G2T1 => 'Terminer une leçon de grammaire';

  @override
  String get pt4G2T2 => 'Écrire un court paragraphe chaque jour';

  @override
  String get pt4G3 => 'Oral & lecture';

  @override
  String get pt4G3T1 => 'Lire un article simple par semaine';

  @override
  String get pt4G3T2 => 'Parler à voix haute 10 minutes';

  @override
  String get pt5Title => 'Lancer une boutique';

  @override
  String get pt5Desc => 'De l\'étude de marché jusqu\'aux premières ventes';

  @override
  String get pt5G1 => 'Étude de marché & produit';

  @override
  String get pt5G1T1 => 'Définir la cible et le besoin';

  @override
  String get pt5G1T2 => 'Choisir les fournisseurs et les prix';

  @override
  String get pt5G2 => 'Identité & mise en place';

  @override
  String get pt5G2T1 => 'Créer le logo et la boutique en ligne';

  @override
  String get pt5G2T2 => 'Configurer paiement et livraison';

  @override
  String get pt5G3 => 'Marketing & ventes';

  @override
  String get pt5G3T1 => 'Planifier le contenu de lancement';

  @override
  String get pt5G3T2 => 'Suivre les 10 premiers clients';

  @override
  String get pt6Title => 'Préparation au Ramadan';

  @override
  String get pt6Desc => 'Plan complet : cœur, Coran, prière de nuit et aumône';

  @override
  String get pt6G1 => 'Cœur & wird quotidien';

  @override
  String get pt6G1T1 => 'Fixer le nombre de lectures complètes';

  @override
  String get pt6G1T2 => 'Ancrer les invocations et sunnahs';

  @override
  String get pt6G2 => 'Jeûne & prière nocturne';

  @override
  String get pt6G2T1 => 'Jeûner lundis et jeudis';

  @override
  String get pt6G2T2 => 'Réserver un moment fixe pour qiyam';

  @override
  String get pt6G3 => 'Aumône & famille';

  @override
  String get pt6G3T1 => 'Prévoir un budget d\'aumône et d\'iftar';

  @override
  String get pt6G3T2 => 'Cercle familial de réflexion hebdomadaire';

  @override
  String get pt7Title => 'Parcours forme & santé';

  @override
  String get pt7Desc => 'Programme complet : sport, nutrition et sommeil';

  @override
  String get pt7G1 => 'Programme sportif';

  @override
  String get pt7G1T1 => 'Faire 4 séances de sport par semaine';

  @override
  String get pt7G1T2 => 'Atteindre 8 000 pas par jour';

  @override
  String get pt7G2 => 'Nutrition & hydratation';

  @override
  String get pt7G2T1 => 'Boire 8 verres d\'eau par jour';

  @override
  String get pt7G2T2 => 'Préparer des repas équilibrés';

  @override
  String get pt7G3 => 'Sommeil & récupération';

  @override
  String get pt7G3T1 => 'Dormir 7 heures tôt chaque nuit';

  @override
  String get pt7G3T2 => '10 min d\'étirements après séance';

  @override
  String get pt8Title => 'Réussite scolaire & examen';

  @override
  String get pt8Desc => 'Organiser les cours, le planning et les annales';

  @override
  String get pt8G1 => 'Rassembler les cours';

  @override
  String get pt8G1T1 => 'Lister le programme et les fiches';

  @override
  String get pt8G1T2 => 'Repérer les points forts et faibles';

  @override
  String get pt8G2 => 'Planning de révision';

  @override
  String get pt8G2T1 => 'Sessions focus de 45 min par jour';

  @override
  String get pt8G2T2 => 'Résumer chaque chapitre en carte mentale';

  @override
  String get pt8G3 => 'Révision & examens blancs';

  @override
  String get pt8G3T1 => 'Faire 3 annales d\'examen';

  @override
  String get pt8G3T2 => 'Revoir les erreurs fréquentes';

  @override
  String get pt9Title => 'Finances personnelles & épargne';

  @override
  String get pt9Desc => 'Budget, engagements et fonds d\'urgence';

  @override
  String get pt9G1 => 'Bilan des dépenses';

  @override
  String get pt9G1T1 => 'Noter revenus et charges fixes';

  @override
  String get pt9G1T2 => 'Résilier les abonnements inutiles';

  @override
  String get pt9G2 => 'Budget & épargne';

  @override
  String get pt9G2T1 => 'Fixer une épargne mensuelle';

  @override
  String get pt9G2T2 => 'Créer un fonds d\'urgence de 3 mois';

  @override
  String get pt9G3 => 'Aumône & revenus';

  @override
  String get pt9G3T1 => 'Prévoir une aumône mensuelle régulière';

  @override
  String get pt9G3T2 => 'Développer une compétence ou un revenu';

  @override
  String get pt10Title => 'Ranger et rafraîchir la maison';

  @override
  String get pt10Desc => 'Plan pratique pour trier et organiser chaque pièce';

  @override
  String get pt10G1 => 'Trier & désencombrer';

  @override
  String get pt10G1T1 => 'Trier les vêtements et donner le surplus';

  @override
  String get pt10G1T2 => 'Écarter papiers et objets abîmés';

  @override
  String get pt10G2 => 'Organiser & ranger';

  @override
  String get pt10G2T1 => 'Ranger le bureau';

  @override
  String get pt10G2T2 => 'Organiser placards et cuisine';

  @override
  String get pt10G3 => 'Entretien & touches';

  @override
  String get pt10G3T1 => 'Réparer les petits défauts';

  @override
  String get pt10G3T2 => 'Ajouter une lumière apaisante';

  @override
  String get at001 => 'Invocations du matin';

  @override
  String get at002 => 'Invocations protectrices de l\'aube au lever du soleil';

  @override
  String get at003 => 'Invocations du soir';

  @override
  String get at004 => 'Invocations protectrices de l\'Asr au Maghreb';

  @override
  String get at005 => 'Invocations du coucher & Sourate Al-Mulk';

  @override
  String get at006 => 'Ablutions, sourate Al-Mulk et invocations du soir';

  @override
  String get at007 => 'Prière de Douha';

  @override
  String get at008 => 'Prière surérogatoire du matin avant le Dhuhr';

  @override
  String get at009 => 'rak\'a';

  @override
  String get at010 => 'Prières sunnah Rawatib (12 rak\'a)';

  @override
  String get at011 => 'Régularité dans les prières sunnah quotidiennes';

  @override
  String get at012 => 'Prière du Witr';

  @override
  String get at013 => 'Clôturer la prière de nuit, même par une rak\'a';

  @override
  String get at015 => 'Sourate Al-Kahf';

  @override
  String get at016 => 'Une lumière entre deux vendredis';

  @override
  String get at017 => 'sourate';

  @override
  String get at018 => 'Lecture quotidienne du Coran';

  @override
  String get at019 => 'Lire des pages régulières avec méditation';

  @override
  String get at020 => 'page';

  @override
  String get at021 => 'Mémoriser une nouvelle page du Coran';

  @override
  String get at022 => 'Apprendre et fixer une page après l\'aube';

  @override
  String get at023 => 'Révision du Coran mémorisé';

  @override
  String get at024 => 'Consolider les passages déjà appris';

  @override
  String get at025 => 'Prière de nuit (Qiyam)';

  @override
  String get at026 => 'Prière apaisée au cœur de la nuit';

  @override
  String get at027 => 'Istighfar 100 fois';

  @override
  String get at028 => 'Alléger les soucis et renouveler le repentir';

  @override
  String get at029 => 'fois';

  @override
  String get at030 => 'Prière sur le Prophète ﷺ';

  @override
  String get at031 => 'Multiplier les bénédictions sur le Prophète ﷺ';

  @override
  String get at032 => 'Jeûne lundi & jeudi';

  @override
  String get at033 => 'Revivifier le jeûne hebdomadaire';

  @override
  String get at034 => 'Jeûne des jours blancs (13–15)';

  @override
  String get at035 => 'Jeûner les 13, 14 et 15 de chaque mois hégirien';

  @override
  String get at036 => 'jours';

  @override
  String get at037 => 'Session de travail profond';

  @override
  String get at038 => '45 min de concentration totale sur l\'essentiel';

  @override
  String get at039 => 'min';

  @override
  String get at040 => 'Planifier le lendemain le soir';

  @override
  String get at041 => 'Écrire 3 priorités avant de dormir';

  @override
  String get at042 => 'Lire un livre utile';

  @override
  String get at043 => 'Lire 10 pages et noter une idée clé';

  @override
  String get at044 => 'Apprendre une langue';

  @override
  String get at045 => '15 min d\'écoute et vocabulaire par jour';

  @override
  String get at046 => 'Journal & réflexion';

  @override
  String get at047 => 'Clarifier les idées et noter les bienfaits';

  @override
  String get at048 => 'Écouter un podcast ou cours';

  @override
  String get at049 => 'Profiter des trajets pour apprendre';

  @override
  String get at050 => 'Développer une compétence';

  @override
  String get at051 => 'Pratiquer concrètement une leçon';

  @override
  String get at052 => 'leçon';

  @override
  String get at053 => 'Bilan hebdomadaire';

  @override
  String get at054 => 'Faire le point et ajuster la semaine suivante';

  @override
  String get at056 => 'Revoir les objectifs';

  @override
  String get at057 => 'Planifier demain';

  @override
  String get at058 => 'Regarder une vidéo éducative';

  @override
  String get at059 => 'vidéo';

  @override
  String get at060 => 'Casse-têtes logiques';

  @override
  String get at061 => 'Session créative';

  @override
  String get at062 => '8 000 pas par jour';

  @override
  String get at063 => 'Marche quotidienne pour le corps et l\'esprit';

  @override
  String get at064 => 'pas';

  @override
  String get at065 => 'Aller à la salle';

  @override
  String get at066 => 'Séance de force et cardio';

  @override
  String get at067 => 'Marcher 30 minutes';

  @override
  String get at068 => 'Marche régulière en plein air';

  @override
  String get at069 => 'Étirements & souplesse';

  @override
  String get at070 => 'Soulager le dos et la nuque';

  @override
  String get at071 => 'Courir 15 minutes';

  @override
  String get at072 => 'Améliorer le souffle et le cardio';

  @override
  String get at073 => 'Sport au poids du corps';

  @override
  String get at074 => 'Pompes, tractions et gainage à la maison';

  @override
  String get at076 => 'Vélo';

  @override
  String get at077 => 'Natation';

  @override
  String get at078 => 'Exercices de relaxation';

  @override
  String get at079 => 'Exercices de respiration';

  @override
  String get at080 => 'Prendre les escaliers';

  @override
  String get at081 => 'étage';

  @override
  String get at082 => 'Boire 8 verres d\'eau';

  @override
  String get at083 => 'verre';

  @override
  String get at084 => 'Manger des légumes';

  @override
  String get at085 => 'portion';

  @override
  String get at086 => 'Manger un fruit';

  @override
  String get at087 => 'Éviter le sucre ajouté';

  @override
  String get at088 => 'Éviter la malbouffe';

  @override
  String get at090 => 'Prendre un petit-déjeuner sain';

  @override
  String get at091 => 'Jeûne intermittent (16h)';

  @override
  String get at092 => 'heure';

  @override
  String get at093 => 'Boire du thé vert';

  @override
  String get at094 => 'Manger des noix nature';

  @override
  String get at095 => 'poignée';

  @override
  String get at096 => 'Cuisiner à la maison';

  @override
  String get at097 => 'Prendre des nouvelles des parents';

  @override
  String get at098 => 'Contacter un ami';

  @override
  String get at099 => 'Entretenir les liens familiaux';

  @override
  String get at100 => 'Moment de qualité en famille';

  @override
  String get at101 => 'Aider quelqu\'un';

  @override
  String get at103 => 'Jouer avec les enfants';

  @override
  String get at104 => 'Offrir un petit cadeau';

  @override
  String get at105 => 'Dire une parole bienveillante';

  @override
  String get at106 => 'Écouter avec attention';

  @override
  String get at107 => 'Visiter un malade';

  @override
  String get at108 => 'Dormir 7 heures';

  @override
  String get at109 => 'Se brosser les dents';

  @override
  String get at110 => 'Soin du visage';

  @override
  String get at111 => 'Prendre une douche';

  @override
  String get at112 => 'Reposer les yeux';

  @override
  String get at114 => 'Corriger sa posture';

  @override
  String get at115 => 'Bilan de santé';

  @override
  String get at116 => 'Utiliser du fil dentaire';

  @override
  String get at117 => 'Se laver les mains';

  @override
  String get at118 => 'Prendre le soleil';

  @override
  String get at119 => 'Journée sans tabac';

  @override
  String get at120 => 'Réduire la caféine';

  @override
  String get at121 => 'Pas de téléphone avant dormir';

  @override
  String get at122 => 'Éviter la médisance';

  @override
  String get at123 => 'Éviter de veiller tard';

  @override
  String get at125 => 'Limiter les réseaux sociaux';

  @override
  String get at126 => 'Maîtriser sa colère';

  @override
  String get at127 => 'Ne pas ronger les ongles';

  @override
  String get at128 => 'Pas d\'achat impulsif';

  @override
  String get at129 => 'Éviter de se plaindre';

  @override
  String get at130 => 'Faire le lit';

  @override
  String get at131 => 'Faire la vaisselle';

  @override
  String get at132 => 'Ranger la chambre 10 min';

  @override
  String get at133 => 'Sortir les poubelles';

  @override
  String get at134 => 'Arroser les plantes';

  @override
  String get at136 => 'Aérer la maison';

  @override
  String get at137 => 'Préparer les vêtements';

  @override
  String get at138 => 'Ranger le bureau';

  @override
  String get at139 => 'Payer les factures';

  @override
  String get at140 => 'Faire les courses';

  @override
  String get at141 => 'Se lever tôt';

  @override
  String get at142 => 'Noter 3 gratitudes';

  @override
  String get at143 => 'Consommer sobrement';

  @override
  String get at144 => 'Apprendre d\'une erreur';

  @override
  String get at145 => 'Temps pour un loisir';

  @override
  String get at147 => 'Éviter les infos négatives';

  @override
  String get at148 => 'Suivre les dépenses';

  @override
  String get at149 => 'Sortir dans la nature';

  @override
  String get at150 => 'Donner un objet inutile';

  @override
  String get at151 => 'Sourire';

  @override
  String get at152 => 'Petite aumône quotidienne';

  @override
  String get at153 => 'Même un petit don régulier';

  @override
  String get at154 => 'Noter les dépenses du jour';

  @override
  String get at155 => 'Tout noter pour mieux gérer son budget';

  @override
  String get at156 => 'Journée sans achat superflu';

  @override
  String get at157 => 'Rester à l\'essentiel';

  @override
  String get at158 => 'Épargne hebdomadaire';

  @override
  String get at159 => 'Mettre un montant fixe de côté';

  @override
  String get at160 => 'Revue du budget mensuel';

  @override
  String get at161 => 'Revoir revenus, charges et aumônes';

  @override
  String get at162 => 'Apprendre la finance éthique';

  @override
  String get at163 => 'Lire un cours sur la gestion financière';

  @override
  String get at165 => 'Matin sans écran';

  @override
  String get at166 => 'Pas de réseaux pendant les 45 premières min';

  @override
  String get at167 => 'Sans écran avant le coucher';

  @override
  String get at168 => 'Éloigner le téléphone 30 min avant de dormir';

  @override
  String get at169 => 'Sieste sunnah (Qaylulah)';

  @override
  String get at170 => 'Repos léger de 20 min l\'après-midi';

  @override
  String get at171 => 'Coucher tôt régulier';

  @override
  String get at172 => 'Se coucher avant 23h pour se lever à l\'aube';

  @override
  String get at173 => 'Nettoyer les notifications';

  @override
  String get at174 => 'Couper les alertes distrayantes';

  @override
  String get at175 => 'Pause hors ligne hebdomadaire';

  @override
  String get at176 => '2h pour la nature, la famille ou la lecture';

  @override
  String get durPrayerNow => 'L\'heure de prière a commencé';

  @override
  String get durLessThanMin => 'Moins d\'une minute restante';

  @override
  String durRemainingShort(String time) {
    return '$time restantes';
  }

  @override
  String durBetweenPrayers(String current, String next, String duration) {
    return 'Entre $current et $next : $duration';
  }

  @override
  String get aiChatNewTitle => 'Nouvelle conversation';

  @override
  String get aiChatPreviousTitle => 'Conversation précédente';

  @override
  String get aiNeedLocalModelFirst =>
      'Télécharge et choisis d\'abord un modèle local dans les Réglages.';

  @override
  String get aiNeedGroqKeyFirst =>
      'Ajoute d\'abord ta clé API Groq dans les Réglages.';

  @override
  String get aiGenerationStopped => 'Génération arrêtée.';

  @override
  String get aiEmptyReplyFallback =>
      'Aucune réponse reçue. Essaie de reformuler ta demande.';

  @override
  String get aiPreparedActionPrompt =>
      'J\'ai préparé l\'action suivante pour ton accord :';

  @override
  String aiToolAmbiguousActivity(String title) {
    return 'Plusieurs activités correspondent à \"$title\". Précise le nom exact.';
  }

  @override
  String aiToolActivityNotFound(String title) {
    return 'Aucune activité nommée \"$title\".';
  }

  @override
  String get aiSecureStorageError =>
      'Impossible d\'accéder au stockage chiffré. La clé n\'a pas été enregistrée en clair.';

  @override
  String get timeAmShort => 'AM';

  @override
  String get timePmShort => 'PM';

  @override
  String get projShareMenuLabel => 'Partager le projet';

  @override
  String get projImportTooltip => 'Importer un projet partagé';

  @override
  String get projShareSheetTitle => 'Partager le projet';

  @override
  String projShareSheetSubtitle(String name) {
    return 'Partagez le plan « $name » pour que d\'autres puissent l\'installer';
  }

  @override
  String projSharePrivacyNotice(int tasks, int groups) {
    return '$tasks tâches dans $groups groupes seront partagées — sans votre historique ni vos rappels personnels.';
  }

  @override
  String get projShareAuthorLabel => 'Nom de l\'auteur (facultatif)';

  @override
  String get projShareAuthorHint =>
      'Laisser vide pour partager de façon anonyme';

  @override
  String get projShareNoteLabel => 'Note ou message motivant (facultatif)';

  @override
  String get projShareNoteHint =>
      'Ex. : Plan progressif pour mémoriser Juz\' Amma en un mois';

  @override
  String get projShareGroupsSection => 'Groupes inclus';

  @override
  String get projShareGeneralTasks => 'Tâches générales (sans groupe)';

  @override
  String get projShareAsFile => 'Partager en fichier (.ribat)';

  @override
  String get projShareCopyCode => 'Copier le code de partage';

  @override
  String get projShareCodeCopied =>
      'Code de partage copié dans le presse-papiers';

  @override
  String get projShareQrTitle => 'Code QR de partage direct';

  @override
  String get projShareQrTooLarge =>
      'Ce projet est trop volumineux pour un code QR — utilisez le fichier (.ribat) ou le code.';

  @override
  String get projShareNothingSelected =>
      'Sélectionnez au moins un groupe ou une tâche à partager';

  @override
  String get projShareFileError =>
      'Impossible de créer le fichier de partage, réessayez';

  @override
  String get projImportSheetTitle => 'Importer un projet';

  @override
  String get projImportSheetSubtitle =>
      'Choisissez un fichier .ribat ou collez un code (RIBAT-1:...)';

  @override
  String get projImportPickFile => 'Choisir un fichier (.ribat)';

  @override
  String get projImportPasteCodeLabel => 'Ou collez un code de partage ici';

  @override
  String get projImportPasteHint => 'RIBAT-1:...';

  @override
  String get projImportPreviewBtn => 'Aperçu du projet';

  @override
  String get projImportFromClipboard => 'Coller du presse-papiers';

  @override
  String projImportByAuthor(String author) {
    return 'Préparé par : $author';
  }

  @override
  String get projImportNameLabel => 'Nom du projet après installation';

  @override
  String get projImportConflictTitle => 'Un projet portant ce nom existe déjà';

  @override
  String get projImportConflictCopy => 'Créer une nouvelle copie';

  @override
  String get projImportConflictMerge =>
      'Fusionner uniquement les nouvelles tâches';

  @override
  String projImportSelectTasksTitle(int selected, int total) {
    return 'Tâches à installer ($selected/$total)';
  }

  @override
  String get projImportOnceDateHint =>
      'Les tâches ponctuelles seront automatiquement planifiées pour aujourd\'hui.';

  @override
  String projImportInstallBtn(int count) {
    return 'Installer le projet ($count)';
  }

  @override
  String get projImportBackBtn => 'Retour';

  @override
  String projImportSuccess(String name, int count) {
    return '« $name » installé ($count tâches)';
  }

  @override
  String projImportMergeSuccess(int count, String name) {
    return '$count nouvelles tâches fusionnées dans « $name »';
  }

  @override
  String get projImportUndone => 'Importation du projet annulée';

  @override
  String get projImportErrEmpty =>
      'Le champ est vide — choisissez un fichier ou collez un code.';

  @override
  String get projImportErrTooLarge =>
      'Le fichier ou le code dépasse la limite autorisée (512 Ko).';

  @override
  String get projImportErrInvalid =>
      'Le fichier ou le code est invalide ou corrompu.';

  @override
  String get projImportErrVersion =>
      'Cette version de fichier de partage n\'est pas prise en charge.';

  @override
  String get projImportErrChecksum =>
      'La vérification d\'intégrité a échoué — le fichier semble modifié ou tronqué.';

  @override
  String get projImportErrTooMany =>
      'Ce projet dépasse la limite de sécurité de groupes ou de tâches.';

  @override
  String get projImportNoTasksSelected =>
      'Sélectionnez au moins une tâche à installer';

  @override
  String get projShareCopyMessage => 'Copier le message (Telegram / WhatsApp)';

  @override
  String get projShareMessageCopied => 'Message de partage formaté copié';

  @override
  String get projShareCopyRawCode => 'Copier le code brut uniquement';

  @override
  String get projShareQrShareImage => 'Partager la carte QR en image';

  @override
  String get projShareQrImageError =>
      'Impossible d\'enregistrer l\'image de la carte QR, réessayez';

  @override
  String get projShareQrCompactToggle => 'QR compact (sans note)';

  @override
  String get projShareMessagePreviewTitle => 'Aperçu du message';

  @override
  String projShareMsgHeader(String name) {
    return 'Plan « $name » dans Al-Ribat';
  }

  @override
  String projShareMsgStats(int tasks, int groups) {
    return '$tasks tâches • $groups groupes';
  }

  @override
  String get projShareMsgCta =>
      'Copiez ce message et collez-le dans « Importer un projet » dans Al-Ribat :';

  @override
  String get projImportPasteMessageHint =>
      'Collez le message Telegram/WhatsApp ou le code RIBAT-1:...';

  @override
  String get projCloudSectionTitle => 'Code court cloud (QR le plus net)';

  @override
  String get projCloudCreateBtn => 'Créer un code court (RBT-...)';

  @override
  String get projCloudUpdateBtn => 'Publier une mise à jour';

  @override
  String projCloudPublishedSnack(String code) {
    return 'Code cloud publié : $code';
  }

  @override
  String projCloudUpdatedSnack(int version) {
    return 'Plan cloud mis à jour (v$version)';
  }

  @override
  String projCloudInstallCount(int count) {
    return '$count installations';
  }

  @override
  String projCloudVersionBadge(int version) {
    return 'v$version';
  }

  @override
  String get projCloudShortCodeHint =>
      'Partagez juste ce code — votre QR devient ultra simple et net comme Telegram.';

  @override
  String get projCloudUnavailable =>
      'La publication cloud n\'est pas disponible sur cet appareil — le partage hors ligne reste actif.';

  @override
  String get projCloudSignInRequired =>
      'Connectez-vous avec Google dans les Paramètres pour créer un code court cloud.';

  @override
  String get projCloudErrInvalidCode =>
      'Format de code court invalide (ex. : RBT-7X2K9M).';

  @override
  String get projCloudErrNotFound =>
      'Aucun projet partagé trouvé pour ce code court.';

  @override
  String get projCloudErrPermission =>
      'Vous n\'avez pas la permission de modifier ce projet cloud.';

  @override
  String get projCloudErrNetwork =>
      'Impossible de joindre le cloud actuellement. Vérifiez votre connexion.';

  @override
  String get projCloudFetching => 'Récupération du projet depuis le cloud...';

  @override
  String get projCommunityBtn => 'Bibliothèque communautaire';

  @override
  String get projCommunityTitle => 'Modèles de la communauté';

  @override
  String get projCommunitySubtitle =>
      'Plans partagés par la communauté Al-Ribat — aperçu et installation en un geste';

  @override
  String get projCommunitySearchHint => 'Rechercher dans les modèles...';

  @override
  String get projCommunityEmpty =>
      'Aucun modèle publié dans cette catégorie pour l\'instant.';

  @override
  String get projCommunityOfflineTitle =>
      'La bibliothèque nécessite un accès au cloud';

  @override
  String get projCommunityOfflineDesc =>
      'Vous pouvez toujours importer un projet hors ligne via un fichier .ribat ou un code.';

  @override
  String get projCommunityImportOfflineBtn => 'Importer un fichier ou un code';

  @override
  String get projCommunityLoadMore => 'Charger plus';

  @override
  String get projCommunityInstallBtn => 'Aperçu et installer';

  @override
  String get projCommunityReportTooltip => 'Signaler un contenu inapproprié';

  @override
  String get projCommunityReportSent => 'Signalement envoyé pour examen, merci';

  @override
  String get projCommunityReportReasonSpam => 'Spam ou publicité';

  @override
  String get projCommunityReportReasonInappropriate => 'Contenu inapproprié';

  @override
  String get projCommunityPublishToggle => 'Publier dans la bibliothèque';

  @override
  String get projCommunityPublishDesc =>
      'Permet aux autres de découvrir et d\'installer votre plan';

  @override
  String get projCommunityPublishedSnack =>
      'Projet publié dans la bibliothèque';

  @override
  String get projCommunityUnpublishedSnack =>
      'Projet retiré de la bibliothèque';

  @override
  String get settingsHomeProjectsTitle => 'Tâches de projets sur l\'accueil';

  @override
  String get settingsHomeProjectsSubtitle =>
      'Contrôlez l\'affichage des tâches de projets sur l\'accueil';

  @override
  String get settingsHomeProjectsStatusHidden => 'Masquées';

  @override
  String get settingsHomeProjectsStatusShown => 'Affichées';

  @override
  String settingsHomeProjectsStatusCustom(int shown, int total) {
    return '$shown sur $total';
  }

  @override
  String get settingsHomeProjectsMasterTitle =>
      'Afficher les tâches de projets sur l\'accueil';

  @override
  String get settingsHomeProjectsMasterDesc =>
      'Masquées par défaut afin de rester dans Projets. Les tâches générales, notifications et statistiques ne sont pas affectées.';

  @override
  String get settingsHomeProjectsPerProjectHeader => 'Exceptions par projet';

  @override
  String get settingsHomeProjectsEmpty =>
      'Aucun projet pour l\'instant. Vous pourrez personnaliser chaque projet dès sa création.';

  @override
  String get settingsHomeProjectsResetBtn => 'Réinitialiser les exceptions';

  @override
  String get settingsHomeProjectsResetSnack =>
      'Exceptions de visibilité réinitialisées';

  @override
  String get projectShowOnHomeLabel => 'Afficher sur l\'accueil';

  @override
  String get projectHideFromHomeLabel => 'Masquer de l\'accueil';

  @override
  String projectShownOnHomeSnack(String name) {
    return '« $name » apparaîtra désormais sur l\'accueil';
  }

  @override
  String projectHiddenFromHomeSnack(String name) {
    return '« $name » est désormais masqué de l\'accueil';
  }

  @override
  String get brainDumpAiRequiredMsg =>
      'Le tri intelligent nécessite l\'IA. Configurez d\'abord un modèle cloud ou local.';

  @override
  String get brainDumpAiSetupAction => 'Configurer l\'IA';

  @override
  String get brainDumpAiFailedMsg =>
      'Le tri intelligent via l\'IA a échoué. Vérifiez votre connexion ou les paramètres IA.';

  @override
  String get brainDumpAiEmptyMsg =>
      'L\'IA n\'a renvoyé aucune suggestion claire. Essayez de reformuler votre texte.';

  @override
  String get brainDumpTriagedByCloud => 'Trié via le cloud (Groq)';

  @override
  String get brainDumpTriagedByLocal => 'Trié via le modèle local';

  @override
  String get aiStatusReady => 'Prêt à l\'emploi';

  @override
  String get aiStatusNeedsSetup => 'Configuration requise';

  @override
  String get aiActiveEngineLabel => 'Moteur actif';

  @override
  String get aiGlobalSettingsHeader => 'Paramètres généraux de l\'assistant';

  @override
  String get aiSmartTriageStatusTitle => 'Tri intelligent (Décharge mentale)';

  @override
  String aiSmartTriageStatusReady(String engine) {
    return 'Connecté à : $engine';
  }

  @override
  String get aiSmartTriageStatusOff =>
      'Non prêt — configurez le cloud ou le modèle local pour activer le tri intelligent.';

  @override
  String aiToolCompleteActivity(String title) {
    return 'Marquer « $title » comme fait';
  }

  @override
  String aiToolStartFocus(String title) {
    return 'Démarrer une session : $title';
  }

  @override
  String aiToolFocusDuration(int minutes) {
    return '$minutes min';
  }

  @override
  String get aiToolAddReflection => 'Enregistrer une réflexion';

  @override
  String aiToolToggleProjectHome(String name) {
    return 'Mettre à jour la visibilité de « $name »';
  }

  @override
  String aiToolUpdateTheme(String mode) {
    return 'Changer le thème en : $mode';
  }

  @override
  String get aiToolAdjustBtn => 'Ajuster';

  @override
  String aiToolExecuteAllBtn(int count) {
    return 'Tout appliquer ($count)';
  }

  @override
  String aiToolAdjustPrompt(String title) {
    return 'Ajuste la suggestion « $title » pour que : ';
  }

  @override
  String get aiQuickAddTaskChip => '+ Tâche';

  @override
  String get aiQuickNewProjectChip => 'Plan de projet';

  @override
  String get aiQuickFocusChip => 'Session focus';

  @override
  String get aiQuickReflectChip => 'Nouvelle réflexion';

  @override
  String get aiQuickAddTaskPrompt =>
      'Ajoute une tâche adaptée à mon planning aujourd\'hui';

  @override
  String get aiQuickNewProjectPrompt =>
      'Propose un plan de projet complet avec des tâches claires';

  @override
  String get aiQuickFocusPrompt =>
      'Lance une session de concentration de 25 minutes';

  @override
  String get aiQuickReflectPrompt =>
      'Aide-moi à écrire une courte réflexion sur ma journée';

  @override
  String get aiToolBtnStartFocus => 'Démarrer';

  @override
  String get aiToolBtnDelete => 'Supprimer';

  @override
  String get aiToolBtnComplete => 'Terminer';

  @override
  String get aiToolBtnSaveReflection => 'Enregistrer';

  @override
  String get aiToolBtnCreateProject => 'Créer le projet';

  @override
  String get aiToolBtnApplyEdit => 'Appliquer';

  @override
  String get aiToolBtnApply => 'Appliquer';

  @override
  String get aiToolOpenBtn => 'Ouvrir';

  @override
  String get aiStyleSectionTitle => 'Style de communication et mémoire';

  @override
  String get aiToneLabel => 'Ton de l\'assistant';

  @override
  String get aiToneAuto => 'Auto';

  @override
  String get aiToneGentle => 'Doux';

  @override
  String get aiToneBalanced => 'Équilibré';

  @override
  String get aiToneFirm => 'Ferme';

  @override
  String get aiVerbosityLabel => 'Longueur des réponses';

  @override
  String get aiVerbosityConcise => 'Concis';

  @override
  String get aiVerbosityNormal => 'Normal';

  @override
  String get aiVerbosityDetailed => 'Détaillé';

  @override
  String get aiMemoryTitle => 'Notes de style apprises';

  @override
  String get aiMemoryEmpty =>
      'Aucune note enregistrée. Vous pouvez le dire à Ribat pendant la discussion.';

  @override
  String get aiMemoryResetBtn => 'Effacer la mémoire de style';

  @override
  String get aiMemoryResetSnack => 'Mémoire de style effacée';

  @override
  String get aiToolUpdateUserStyle => 'Mettre à jour le style';

  @override
  String get aiToolBtnSavePreference => 'Enregistrer';

  @override
  String syncDriveMeta(String date, String size) {
    return 'Dernière sauvegarde : $date • $size';
  }

  @override
  String get syncDriveNoBackupYet =>
      'Aucune sauvegarde sur Drive pour le moment';

  @override
  String syncImportPreviewSubtitle(
      int activities, int projects, int reflections) {
    return '$activities activités • $reflections réflexions • $projects projets';
  }

  @override
  String get syncIcsRangeTitle => 'Plage d’exportation (.ics)';

  @override
  String get syncIcsRangeToday => 'Aujourd’hui seulement';

  @override
  String get syncIcsRangeWeek => '7 jours (avec récurrence)';

  @override
  String get syncIcsRangeMonth => '30 jours (avec récurrence)';

  @override
  String get syncGcalAutoSwitchTitle =>
      'Synchronisation auto avec Google Calendar';

  @override
  String syncGcalLastSync(String date) {
    return 'Dernière synchronisation : $date';
  }

  @override
  String get projectsImportSharedTitle => 'Importer un projet partagé';

  @override
  String get projectsImportSharedSub =>
      'Ouvrez un fichier .ribat, collez un code ou scannez un QR';

  @override
  String get projectsStarterSectionTitle => 'Commencer avec un modèle';

  @override
  String get projectsSeeAllTemplates => 'Tout voir';

  @override
  String get projectsMenuTitle => 'Options des projets';

  @override
  String projectsBulkAssignCountSub(int count) {
    return '$count tâches générales non liées à un projet';
  }

  @override
  String get homeHeaderAiLabel => 'IA';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingReplayTitle => 'Revoir la présentation';

  @override
  String get onboardingReplaySub =>
      'Revoir le tour de bienvenue et les fonctionnalités';

  @override
  String get onboardingS1Title => 'Bienvenue dans Al-Ribat';

  @override
  String get onboardingS1Body =>
      'Placez la prière au centre de votre journée ; organisez vos tâches entre chaque Adhan avec sérénité.';

  @override
  String get onboardingS1Hadith =>
      '« Attendre la prière après la prière — voilà le Ribat. »';

  @override
  String get onboardingS2Title => 'Focus profond & réflexions apaisantes';

  @override
  String get onboardingS2Body =>
      'Des sessions de focus calées sur les prières et un espace apaisant pour écrire et partager vos réflexions.';

  @override
  String get onboardingS3Title => 'Projets & partage facile';

  @override
  String get onboardingS3Body =>
      'Découpez vos objectifs en groupes et tâches clairs, utilisez un modèle ou partagez via .ribat ou QR.';

  @override
  String get onboardingS3SharePill => 'Fichier .ribat · QR';

  @override
  String get onboardingS4Title => 'Privé & adapté à vous';

  @override
  String get onboardingS4Body =>
      '100 % hors ligne, sans pub ni suivi, 6 langues, thèmes clair & sombre et verrouillage local.';

  @override
  String get onboardingPillOffline => '100 % Hors ligne';

  @override
  String get onboardingPillNoAds => 'Zéro pub';

  @override
  String get onboardingPillPrivate => 'Privé et sûr';

  @override
  String get onboardingPillLanguages => '6 Langues';

  @override
  String get onboardingPillTheme => 'Clair & Sombre';

  @override
  String get onboardingS5Title => 'Prêt à commencer';

  @override
  String get onboardingS5Body =>
      'Choisissez votre position auto ou manuelle et activez les alertes maintenant, ou plus tard dans Réglages.';

  @override
  String get onboardingEnableLocation => 'Détecter la position';

  @override
  String get onboardingEnableLocationDone => 'Position détectée';

  @override
  String get onboardingEnableLocationManual => 'Choisir la ville manuellement';

  @override
  String get onboardingEnableNotif => 'Activer les alertes de prière';

  @override
  String get onboardingEnableNotifDone => 'Alertes activées';

  @override
  String get notifSummaryChannelName => 'Résumés quotidiens';

  @override
  String notifPrayerEntryTitle1(String prayer) {
    return 'C’est l’heure de $prayer';
  }

  @override
  String notifPrayerEntryTitle2(String prayer) {
    return 'Trouvez la sérénité dans $prayer';
  }

  @override
  String notifPrayerEntryTitle3(String prayer) {
    return 'Votre moment essentiel : $prayer';
  }

  @override
  String get notifPrayerEntryBody =>
      'Quelques minutes calmes qui ordonnent votre journée.';

  @override
  String notifPrayerCheckTitle1(String prayer) {
    return 'Avez-vous accompli $prayer ?';
  }

  @override
  String notifPrayerCheckTitle2(String prayer) {
    return 'Doux rappel pour $prayer';
  }

  @override
  String get notifPrayerCheckBody =>
      'Deux minutes calmes suffisent — effacé dès confirmation.';

  @override
  String get notifActionPrayed => 'Prié ✓';

  @override
  String get notifActionSnooze15 => 'Dans 15 min';

  @override
  String get notifActionDone => 'Fait ✓';

  @override
  String get notifActionSnooze30 => 'Plus tard 30m';

  @override
  String get notifActionBreak5 => 'Pause 5 min';

  @override
  String get notifActionWriteNote => 'Ajouter une note';

  @override
  String get notifActionStartDay => 'Commencer';

  @override
  String get notifActionWriteReflection => 'Méditer';

  @override
  String get notifTaskBodyDefault => 'Touchez pour terminer ou reporter.';

  @override
  String notifFocusEndedTitleMin(int minutes) {
    return 'Session terminée · $minutes min';
  }

  @override
  String get notifMorningTitle => 'Matin paisible — Début de journée';

  @override
  String notifMorningBody(int count, String nextPrayer) {
    return '$count tâches aujourd’hui · Prochaine : $nextPrayer.';
  }

  @override
  String get notifEveningTitle => 'Fin de journée — Bilan paisible';

  @override
  String notifEveningBody(int prayed, int tasks, int focusMin) {
    return 'Prières $prayed/5 · Tâches $tasks · Focus ${focusMin}m.';
  }

  @override
  String get notifSoundCalm => 'Calme';

  @override
  String get notifSoundChime => 'Clarté';

  @override
  String get notifSoundBreeze => 'Brise';

  @override
  String get notifSoundResonant => 'Résonance';

  @override
  String get notifSoundSystem => 'Son système';

  @override
  String get notifSoundSilent => 'Silencieux';

  @override
  String get notifSoundCustom => 'Fichier audio personnalisé';

  @override
  String get notifSoundPickFile => 'Choisir un fichier audio';

  @override
  String get notifSoundImportFailed =>
      'Impossible d’enregistrer le fichier audio. Essayez MP3 / OGG / WAV.';

  @override
  String get notifSendTestTitle => 'Envoyer un test';

  @override
  String get notifSendTestSub => 'Écoutez le son et testez Prié ✓ et reporter';

  @override
  String get notifTestSentToast => 'Notification de test envoyée';

  @override
  String get notifPrayerEntryToggleTitle => 'Alerte à l’entrée de la prière';

  @override
  String get notifPrayerEntryToggleSub => 'Avec les boutons Prié ✓ et +15 min';

  @override
  String get notifPrayerSoundTitle => 'Son de prière';

  @override
  String get notifFocusSectionHeader => 'Focus profond';

  @override
  String get notifFocusCompleteToggleTitle => 'Alerte de fin de focus';

  @override
  String get notifFocusCompleteToggleSub => 'Avec pause et note rapide';

  @override
  String get notifFocusSoundTitle => 'Son de focus';

  @override
  String get notifTasksSectionHeader => 'Tâches et habitudes';

  @override
  String get notifTasksToggleTitle => 'Rappels de tâches';

  @override
  String get notifTasksToggleSub => 'Alertes concises avec Fait ✓ et +30 min';

  @override
  String get notifMuteInPrayerTitle => 'Respecter le temps de prière';

  @override
  String get notifMuteInPrayerSub =>
      'Décale automatiquement les tâches après la prière';

  @override
  String get notifTaskSoundTitle => 'Son des tâches';

  @override
  String get notifSummarySectionHeader => 'Résumés quotidiens';

  @override
  String get notifMorningSummaryTitle => 'Résumé du matin';

  @override
  String get notifEveningSummaryTitle => 'Bilan du soir';

  @override
  String get notifSummaryTimingTitle => 'Modifier l’horaire (fixe / prière)';

  @override
  String notifAfterFajrSub(int minutes) {
    return '$minutes min après Fajr';
  }

  @override
  String notifAfterIshaSub(int minutes) {
    return '$minutes min après Isha';
  }

  @override
  String get widgetDayMapTitle => 'Carte du jour';

  @override
  String get widgetPrayersTitle => 'Prières du jour';

  @override
  String get widgetPrayersSubtitle => 'Touchez pour confirmer la prière';

  @override
  String get widgetTasksTitle => 'Tâches du jour';

  @override
  String get widgetTasksEmpty => 'Aucune tâche aujourd\'hui';

  @override
  String get widgetNowBadge => 'Maintenant';

  @override
  String get widgetNoTasksLinked => 'Instant calme de Ribat';

  @override
  String get widgetNextPrayerLabel => 'Prochaine prière';

  @override
  String get widgetRemainingPrefix => 'Reste';

  @override
  String get widgetFocusTitle => 'Focus';

  @override
  String get widgetFocusStart25 => 'Démarrer 25m';

  @override
  String get widgetFocusRunning => 'En cours';

  @override
  String get widgetFocusPaused => 'En pause';

  @override
  String get widgetRingsTitle => 'Équilibre';

  @override
  String get widgetRingsPrayers => 'Prières';

  @override
  String get widgetRingsTasks => 'Tâches';

  @override
  String get widgetRingsFocus => 'Focus';

  @override
  String get widgetRingsMinShort => 'min';

  @override
  String get widgetHeroPriority => 'Priorité';

  @override
  String get widgetHeroStartFocus => 'Démarrer';

  @override
  String get widgetHeroDone => 'Fait ✓';

  @override
  String get widgetHeroAllClear => 'Journée calme et ordonnée';

  @override
  String get widgetGridTitle => 'Rythme 28 jours';

  @override
  String get widgetGridSubtitle => 'Petits pas réguliers';

  @override
  String get widgetReflectionTitle => 'Réflexion du jour';

  @override
  String get widgetReflectionMotto => '« C’est cela le Ribat »';

  @override
  String get widgetReflectionWrite => 'Écrire';

  @override
  String get widgetReflectionFallback =>
      '« Ce que vous offrez avec sincérité entre deux prières bénit le reste de votre journée. »';

  @override
  String get widgetProjectEmptyTitle => 'Créer un projet';

  @override
  String get widgetProjectEmptySub => 'Découpez votre objectif en étapes';

  @override
  String get widgetProjectContinue => 'Continuer';

  @override
  String get supportRibbonTitle => 'Soutenir Al-Ribat';

  @override
  String get supportRibbonSub =>
      '100% gratuit et sans pub · Votre soutien volontaire l\'aide à grandir';

  @override
  String get supportScreenTitle => 'Soutenir Al-Ribat';

  @override
  String get supportHeroTitle => 'Entièrement gratuit pour vous';

  @override
  String get supportHeroBadge => 'Sans pub · Aucune fonction bloquée';

  @override
  String get supportHeroBody =>
      'Al-Ribat a été conçu pour rester accessible à tous sans publicité ni abonnement. S\'il vous est utile et que vous souhaitez soutenir son développement, merci chaleureusement. Vos prières et vos partages comptent tout autant.';

  @override
  String get supportOpenHubButton => 'Contribuer via la page officielle';

  @override
  String get supportHubMethodsNote =>
      'Inclut PayPal, Patreon, InstaPay et Vodafone Cash';

  @override
  String get supportFreeWaysHeader => 'Des façons gratuites d\'aider';

  @override
  String get supportShareTitle => 'Partager Al-Ribat avec un proche';

  @override
  String get supportShareSub =>
      'Copiez le lien du site officiel pour le partager';

  @override
  String get supportLinkCopied => 'Lien Al-Ribat copié ✓';

  @override
  String get supportFeedbackTitle => 'Envoyer un avis ou une idée';

  @override
  String get supportFeedbackSub =>
      'Vos idées façonnent les prochaines mises à jour';

  @override
  String get supportSuggestMethodTitle => 'Proposer un autre moyen de soutien';

  @override
  String get supportSuggestMethodSub =>
      'Indiquez le moyen de paiement le plus pratique';

  @override
  String get supportClosingNote =>
      'Merci d\'utiliser Al-Ribat — tout soutien est entièrement facultatif et ne bloque ni ne débloque aucune fonctionnalité.';

  @override
  String get diagPromptTitle => 'Aider à améliorer Al-Ribat';

  @override
  String get diagPromptBody =>
      'Souhaitez-vous enregistrer les journaux d\'erreurs techniques localement sur votre appareil ? C\'est totalement facultatif, sans suivi ni envoi automatique.';

  @override
  String get diagPromptIncluded =>
      'Enregistré uniquement : type d\'erreur, horodatage, version de l\'application et système.';

  @override
  String get diagPromptExcluded =>
      'Jamais enregistré : vos activités, réflexions, position ou toute donnée personnelle.';

  @override
  String get diagPromptEnable => 'Activer (facultatif)';

  @override
  String get diagPromptSkip => 'Pas maintenant';

  @override
  String get diagSettingsTitle => 'Journaux de diagnostic';

  @override
  String get diagSettingsSub => 'Facultatif · Local uniquement, sans suivi';

  @override
  String get diagToggleTitle => 'Enregistrer les journaux localement';

  @override
  String get diagToggleSub =>
      'Conservés uniquement sur votre appareil pour les partager manuellement en cas de problème';

  @override
  String diagEntriesCount(int count) {
    return 'Entrées de journal enregistrées : $count';
  }

  @override
  String get diagShareBtn => 'Partager le fichier journal (.txt)';

  @override
  String get diagTelegramBtn => 'Envoyer via la communauté Al-Ribat (Telegram)';

  @override
  String get diagTelegramHint =>
      'Vous pouvez joindre le fichier journal dans les messages ou commentaires du canal officiel pour nous aider à corriger le problème.';

  @override
  String get diagClearBtn => 'Effacer les journaux';

  @override
  String get diagClearedSnack => 'Journaux de diagnostic effacés';

  @override
  String get diagEmptyPreview =>
      'Aucun journal d\'erreur enregistré pour le moment.';

  @override
  String get diagPreviewHeader => 'Aperçu des journaux récents';
}
