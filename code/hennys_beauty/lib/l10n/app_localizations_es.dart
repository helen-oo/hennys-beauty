// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Henny\'s Beauty';

  @override
  String get navHome => 'Inicio';

  @override
  String get navDiscover => 'Descubrir';

  @override
  String get navRoutine => 'Mi Lista de Deseos';

  @override
  String get navJournal => 'Diario';

  @override
  String get navProfile => 'Perfil';

  @override
  String get quizHeading => 'Configuremos tu perfil de maquillaje';

  @override
  String get quizSubheading =>
      'Responde 2 preguntas rápidas y te ayudaremos a descubrir productos que te encantarán.';

  @override
  String get quizQ1 => '¿Qué maquillaje usas?';

  @override
  String get quizQ2 => '¿Alguna preferencia?';

  @override
  String get selectAllThatApply => 'Selecciona todas las que apliquen.';

  @override
  String get quizButton => 'Crear mi perfil →';

  @override
  String get routineTitle => 'Lista de Deseos';

  @override
  String get routineEmpty => 'Tu lista de deseos está vacía';

  @override
  String get routineEmptySubtitle =>
      'Descubre productos y agrégalos a tu lista de deseos.';

  @override
  String get profileTitle => 'Mi Perfil';

  @override
  String get profileSaveButton => 'Guardar cambios';

  @override
  String get profileSaved => '¡Perfil guardado!';

  @override
  String get profileLanguage => 'Idioma';

  @override
  String get homeWelcome => 'Bienvenida de nuevo';

  @override
  String get homeSubtitle => 'Este es tu espacio de belleza.';

  @override
  String get homeStatSaved => 'Productos guardados (Lista de deseos)';

  @override
  String get homeStatJournal => 'Entradas del diario';

  @override
  String get homeProfileTitle => 'Tu perfil';

  @override
  String get homeProfileEmpty =>
      'Aún no tienes perfil — completa el cuestionario para comenzar.';

  @override
  String get homeMakeupLabel => 'Maquillaje';

  @override
  String get homePreferencesLabel => 'Preferencias';

  @override
  String get homeQuickActions => 'Acciones rápidas';

  @override
  String get homeActionDiscoverTitle => 'Descubrir productos';

  @override
  String get homeActionDiscoverSub =>
      'Desliza por las selecciones de maquillaje';

  @override
  String get homeActionWishlistTitle => 'Mi Lista de Deseos';

  @override
  String homeActionWishlistSub(int count) {
    return '$count guardados';
  }

  @override
  String get homeActionJournalTitle => 'Diario';

  @override
  String homeActionJournalSub(int count) {
    return '$count entradas';
  }

  @override
  String get homeActionProfileTitle => 'Editar perfil';

  @override
  String get homeActionProfileSub => 'Actualizar categorías y preferencias';

  @override
  String journalToday(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Hoy — $dateString';
  }

  @override
  String get journalRatingQuestion => '¿Cómo lució tu maquillaje hoy?';

  @override
  String journalRatingSemantics(int value) {
    return 'Control deslizante de calificación del maquillaje, valor $value de 5';
  }

  @override
  String get journalRatingBad => 'Mal';

  @override
  String get journalRatingGreat => 'Excelente';

  @override
  String get journalNotesLabel => 'Notas';

  @override
  String get journalNotesHint => '¿Cómo lució tu maquillaje hoy?';

  @override
  String get journalMyProducts => 'Mis Productos';

  @override
  String get journalNoProducts =>
      'Aún no tienes productos — toca \'Tengo este producto\' en tu Lista de Deseos.';

  @override
  String journalSeeAll(int count) {
    return 'Ver todos ($count)';
  }

  @override
  String get journalTakePhoto => 'Tomar Foto';

  @override
  String get journalTakePhotoSemantics => 'Tomar una foto';

  @override
  String get journalRemovePhotoSemantics => 'Eliminar foto';

  @override
  String get journalSaveButton => 'Guardar Entrada';

  @override
  String get journalSaveSemantics => 'Guardar entrada del diario';

  @override
  String get journalSaved => '¡Entrada guardada!';

  @override
  String get journalSheetTitle => 'Tu maquillaje';

  @override
  String get journalSheetDone => 'Listo';

  @override
  String get journalPastEntries => 'Entradas Anteriores';

  @override
  String get journalNoEntries => 'Aún no hay entradas.';

  @override
  String get wishlistUndoTooltip => 'Deshacer';

  @override
  String get wishlistRedoTooltip => 'Rehacer';

  @override
  String get wishlistRemoveTooltip => 'Eliminar de la lista de deseos';

  @override
  String get wishlistHaveProduct => 'Tengo este producto';

  @override
  String get wishlistOwnedBadge => 'Adquirido';

  @override
  String wishlistAddedToMakeup(String name) {
    return '¡$name agregado a Mi Maquillaje!';
  }

  @override
  String get discoverRetry => 'Reintentar';

  @override
  String get discoverAllSeenTitle => '¡Has visto todos los productos!';

  @override
  String get discoverAllSeenSubtitle =>
      'Revisa la pestaña de Lista de Deseos para ver lo que guardaste.';

  @override
  String discoverProductsLeft(int count) {
    return 'Quedan $count productos';
  }

  @override
  String get discoverSkipSemantics => 'Saltar producto';

  @override
  String get discoverSaveSemantics => 'Guardar producto en la lista de deseos';

  @override
  String get discoverError =>
      'No se encontraron productos. Intenta con otras preferencias.';

  @override
  String productCardSemantics(String name, String brand) {
    return '$name de $brand. Desliza a la derecha para guardar, desliza a la izquierda para saltar.';
  }

  @override
  String get productCardSaveOverlay => 'Guardar';

  @override
  String get productCardSkipOverlay => 'Saltar';

  @override
  String get productCardNoImage => 'Sin imagen';

  @override
  String journalEntrySemantics(DateTime date, int rating) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Entrada del diario del $dateString. Calificación $rating de 5.';
  }
}
