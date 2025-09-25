
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';




class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get onboardingSkiResortsTitle => 'Горнолыжные курорты';

  @override
  String get onboardingSkiResortsLocation => 'Ташкент, Узбекистан';

  @override
  String get onboardingBeachVacationTitle => 'Пляжный отдых';

  @override
  String get onboardingBeachVacationLocation => 'Сочи, Россия';

  @override
  String get onboardingCityToursTitle => 'Городские туры';

  @override
  String get onboardingCityToursLocation => 'Алматы, Казахстан';

  @override
  String get skip => 'Пропустить';

  @override
  String get onboardingSlogan => 'Найди, выбери, забронируй\nпросто и надежно.';

  @override
  String get createAccount => 'Создать учетную запись';

  @override
  String get logIn => 'Войти';

  @override
  String get legalAgreementPrefix => 'Продолжая, Вы соглашаетесь с нашими ';

  @override
  String get legalTermsOfUse => 'Условиями пользователя';

  @override
  String get legalPrivacyPolicyPrefix => ' и подтверждаете, что прочли нашу ';

  @override
  String get legalPrivacyPolicy => 'Политику конфиденциальности';

  @override
  String get legalCookiePolicy => ' и использования файлов cookie.';
}
