import '../../../../core/localization/generated/app_localizations.dart';
import '../../domain/entities/auth_user.dart';

/// Maps domain [AuthFailureReason] values to localized UI error strings.
String localizeAuthFailure(AppLocalizations l10n, AuthFailureReason reason) {
  return switch (reason) {
    AuthFailureReason.invalidCredentials => l10n.authInvalidCredentials,
    AuthFailureReason.phoneAlreadyRegistered => l10n.authPhoneAlreadyRegistered,
  };
}
