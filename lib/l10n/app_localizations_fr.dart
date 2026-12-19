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
  String get focusModeOpen => 'Libre';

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
  String get brainDumpPromptContact => 'Contact';

  @override
  String get brainDumpPromptContactPrefix => 'Appeler ';

  @override
  String get brainDumpPromptErrand => 'Course';

  @override
  String get brainDumpPromptErrandPrefix => 'Acheter ';

  @override
  String get brainDumpPromptIdea => 'Idée';

  @override
  String get brainDumpPromptIdeaPrefix => 'Idée : ';

  @override
  String get brainDumpPromptResearch => 'Lecture';

  @override
  String get brainDumpPromptResearchPrefix => 'Lire & chercher : ';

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
  String get triageKindTask => 'Tâche';

  @override
  String get triageKindContact => 'Contact';

  @override
  String get triageKindThought => 'Réflexion';

  @override
  String get triageKindThoughtFull => 'Réflexion / Note';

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
  String get aboutFeedbackSub => 'Ouvre un formulaire externe (Google Forms)';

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
  String get aboutPrivacyHeading => 'Politique de confidentialité d\'Al-Ribat';

  @override
  String get aboutPrivacyBody =>
      '1. Protection locale des données\nTes données personnelles t\'appartiennent. Toutes les activités, humeurs et réflexions sont stockées localement sur ton appareil par défaut.\n\n2. Sauvegarde cloud optionnelle (Google Drive)\nTu peux te connecter avec Google pour sauvegarder une copie privée dans ton dossier caché appDataFolder sur Google Drive.\n\n3. Assistant intelligent (RibatAI)\nRibatAI fonctionne hors ligne sur ton appareil ou via Groq Cloud avec ta propre clé API stockée localement de façon chiffrée.\n\n4. Autorisations\n• Localisation : uniquement pour calculer les horaires de prière.\n• Notifications : pour les rappels de prières et d\'activités.\n\n5. Tiers\nL\'application est sans publicité ni traceurs.\n\n6. Mises à jour\nConsultable sur al-ribat.netlify.app/privacy.html.';

  @override
  String get aboutTermsBody =>
      '1. Acceptation\nEn utilisant Al-Ribat, tu acceptes ces conditions.\n\n2. Usage équitable\nL\'application est destinée à un usage personnel et non commercial.\n\n3. Responsabilité\nL\'application est fournie « telle quelle ». De légères variations de calcul peuvent exister selon les régions.\n\n4. Propriété intellectuelle\nTous les droits appartiennent aux développeurs d\'Al-Ribat.\n\n5. Support\nUtilise le formulaire de retour intégré à l\'application pour toute question.';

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
}
