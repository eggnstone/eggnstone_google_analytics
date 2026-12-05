## 5.0.0

* BREAKING: int and double parameter values are now passed to Firebase Analytics as numbers instead of Strings; a GA4 custom dimension or a BigQuery query that reads such a parameter as text may see the change.

## 4.4.2

* Updated dependencies.

## 4.4.1

* Updated dependencies as far as possible while waiting for riverpod_generator.

## 4.4.0

* Removed unnecessary separate implementation of GoogleAnalyticsService for Web.

## 4.3.2

* Fixed tracking of non-trivial values.

## 4.3.0

* Deprecated trackNumberValue and trackActionAndNumberValue.

## 4.2.0

* Using freezed 3.0.0 now.

## 4.1.0

* Updated dependencies.

## 4.0.0

* Removed GetIt.

## 3.8.0

* Updated dependencies.

## 3.7.2

* Updated dependencies.

## 3.7.0

* Updated dependencies. Updated min SDK to 3.0.0. Added dummy for Windows.

## 3.6.3

* Using eggnstone_dart for logging now.

## 3.5.0

* Updated dependencies.

## 3.4.4

* Added trackNumberValue,trackTextValue,trackActionAndNumberValue,trackActionAndTextValue to IAnalyticsService.

## 3.4.3

* Added startDebugEnabled.

## 3.4.2

* Added isDebugEnabled to IAnalyticsService.

## 3.4.0

* Updated dependencies.

## 3.3.2

* Updated dependencies.

## 3.2.2

* Updated dependencies and lints.

## 3.2.1

* Library cleanup.
* Updated dependencies.
* Not logging current screen when name is "_placeHolder_".

## 3.1.1

* Fixed tests.

## 3.1.0

* Updated dependencies.

## 3.0.2

* Using null safe Analytics now.

## 3.0.0

* Breaking change: requiring eggnstone_flutter 3.0.0.

## 2.0.1

- Fixed Analytics for web export.

## 2.0.0

* Added setUserId/setUserProperty.
* Added stacktrace if not supplied.
* Replaced Logger Mixin/Service with LogTools.

## 1.1.0

* Supporting/requiring Dart 2.12.0 now.

## 1.0.2

* Removed pointless futures from analytics tracking.

## 1.0.1

* Made stacktrace in analytics optional. 

## 1.0.0

* Made stacktrace in analytics optional. 

## 0.4.2

* Improved API documentation.

## 0.4.1

* Added example.

## 0.4.0

* Released with sound null safety.

## 0.3.8

* Updated dependencies.

## 0.3.7

* Removed dependency on Firebase base package.

## 0.3.6

* Updated dependencies.

## 0.3.5

* Updated dependencies.

## 0.3.2

* Updated dependencies.

## 0.0.2

* Adjusted environment.

## 0.0.1

* First release
