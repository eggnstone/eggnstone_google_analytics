import 'dart:async';

import 'package:eggnstone_dart/eggnstone_dart.dart';
import 'package:eggnstone_google_analytics/eggnstone_google_analytics.dart';
import 'package:eggnstone_google_analytics/src/IFirebaseAnalytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'GoogleAnalyticsService_test.mocks.dart';

const String TEXT_40 = 'Test_40_chars_45678901234567890123456789';
const String TEXT_41 = 'Test_41_chars_456789012345678901234567890';
//const String TEXT_100 = 'Test_100_chars_5678901234567890123456789012345678901234567890123456789012345678901234567890123456789';
//const String TEXT_101 = 'Test_101_chars_56789012345678901234567890123456789012345678901234567890123456789012345678901234567891';

const String TIME_REGEX = r'\d{2}:\d{2}:\d{2}';

@GenerateMocks(<Type>[IFirebaseAnalytics])
void main()
{
    initLog(enabled: true, isWeb: kIsWeb);
    TestWidgetsFlutterBinding.ensureInitialized();
    testLog();
    testParamConversion();
}

void testLog()
{
    group('track with name only', ()
        {
            final List<String> logOnlyWithNameEmptyName = <String>[];
            test('Only with name, empty name', ()
                => overridePrint(logOnlyWithNameEmptyName, ()
                    async
                    {
                        final IGoogleAnalyticsService analytics = await GoogleAnalyticsService.createMockable(MockIFirebaseAnalytics(), true, true);
                        analytics.track('');

                        expect(logOnlyWithNameEmptyName.length, 0);
                    }
                )
            );

            final List<String> logOnlyWithNameLengthOk = <String>[];
            test('Only with name, length ok', ()
                => overridePrint(logOnlyWithNameLengthOk, ()
                    async
                    {
                        const String MESSAGE = 'GoogleAnalytics: Test';
                        // ignore: prefer_interpolation_to_compose_strings
                        const String ANNOTATED_MESSAGE = 'Info:  ' + MESSAGE;

                        final IGoogleAnalyticsService analytics = await GoogleAnalyticsService.createMockable(MockIFirebaseAnalytics(), true, true);
                        analytics.track('Test');

                        expect(logOnlyWithNameLengthOk.length, 1);
                        // ignore: prefer_interpolation_to_compose_strings
                        expect(RegExp('^' + TIME_REGEX + ' ' + ANNOTATED_MESSAGE + r'$').hasMatch(logOnlyWithNameLengthOk[0]), isTrue);
                    }
                )
            );

            final List<String> logOnlyWithNameLengthBarelyOk = <String>[];
            test('Only with name, length barely ok', ()
                => overridePrint(logOnlyWithNameLengthBarelyOk, ()
                    async
                    {
                        // ignore: prefer_interpolation_to_compose_strings
                        const String MESSAGE = 'GoogleAnalytics: ' + TEXT_40;
                        // ignore: prefer_interpolation_to_compose_strings
                        const String ANNOTATED_MESSAGE = 'Info:  ' + MESSAGE;

                        final IGoogleAnalyticsService analytics = await GoogleAnalyticsService.createMockable(MockIFirebaseAnalytics(), true, true);
                        analytics.track(TEXT_40);

                        expect(logOnlyWithNameLengthBarelyOk.length, 1);
                        // ignore: prefer_interpolation_to_compose_strings
                        expect(RegExp('^' + TIME_REGEX + ' ' + ANNOTATED_MESSAGE + r'$').hasMatch(logOnlyWithNameLengthBarelyOk[0]), isTrue);
                    }
                )
            );

            final List<String> logOnlyWithNameLengthTooLong = <String>[];
            test('Only with name, length too long', ()
                => overridePrint(logOnlyWithNameLengthTooLong, ()
                    async
                    {
                        // ignore: non_constant_identifier_names, prefer_interpolation_to_compose_strings
                        final String MESSAGE = 'GoogleAnalytics: ' + TEXT_41.substring(0, 40);
                        // ignore: non_constant_identifier_names, prefer_interpolation_to_compose_strings
                        final String ANNOTATED_MESSAGE = 'Info:  ' + MESSAGE;

                        final IGoogleAnalyticsService analytics = await GoogleAnalyticsService.createMockable(MockIFirebaseAnalytics(), true, true);
                        analytics.track(TEXT_41);

                        expect(logOnlyWithNameLengthTooLong.length, 1);
                        // ignore: prefer_interpolation_to_compose_strings
                        expect(RegExp('^' + TIME_REGEX + ' ' + ANNOTATED_MESSAGE + r'$').hasMatch(logOnlyWithNameLengthTooLong[0]), isTrue);
                    }
                )
            );
        }
    );
}

void testParamConversion()
{
    group('track parameter conversion', ()
        {
            test('int stays int', ()
                async
                {
                    final Map<String, Object> sent = await trackAndCaptureParams(<String, Object>{'Seconds': 42});

                    expect(sent['Seconds'], isA<int>());
                    expect(sent['Seconds'], 42);
                }
            );

            test('double stays double', ()
                async
                {
                    final Map<String, Object> sent = await trackAndCaptureParams(<String, Object>{'Ratio': 1.5});

                    expect(sent['Ratio'], isA<double>());
                    expect(sent['Ratio'], 1.5);
                }
            );

            test('over-long String is capped', ()
                async
                {
                    final Map<String, Object> sent = await trackAndCaptureParams(<String, Object>{'Text': 'x' * 101});

                    expect(sent['Text'], 'x' * GoogleAnalyticsService.MAX_PARAM_VALUE_LENGTH);
                }
            );

            test('bool becomes String', ()
                async
                {
                    final Map<String, Object> sent = await trackAndCaptureParams(<String, Object>{'Flag': true});

                    expect(sent['Flag'], isA<String>());
                    expect(sent['Flag'], 'true');
                }
            );
        }
    );
}

Future<Map<String, Object>> trackAndCaptureParams(Map<String, Object> params)
async
{
    final MockIFirebaseAnalytics firebaseAnalytics = MockIFirebaseAnalytics();
    when(firebaseAnalytics.setAnalyticsCollectionEnabled(any)).thenAnswer((_) async {});
    when(firebaseAnalytics.logEvent(name: anyNamed('name'), parameters: anyNamed('parameters'))).thenAnswer((_) async {});

    // track is void in IGoogleAnalyticsService but returns a Future here, so it can be awaited.
    final GoogleAnalyticsService analytics = await GoogleAnalyticsService.createMockable(firebaseAnalytics, true, false) as GoogleAnalyticsService;
    await analytics.track('Test', params);

    return verify(firebaseAnalytics.logEvent(name: 'Test', parameters: captureAnyNamed('parameters'))).captured.single as Map<String, Object>;
}

/*
    log(text40);
    log(text41); // name too long

    logAction(text40, action: text100);
    logAction(text40, action: text101); // action too long

    logValue(text40, value: text100);
    logValue(text40, value: text101); // value too long

    logActionAndValue

    log(text40, {text40: text100}); // all ok
    log(text41, {text40: text100}); // name too long
    log(text40, {text41: text100}); // key too long
    log(text40, {text40: text101}); // value too long
    log(text41, {text41: text101}); // all too long
*/

dynamic overridePrint(List<String> log, Function() testFunction)
// ignore: prefer_expression_function_bodies
{
    return ()
    {
        final ZoneSpecification specification = ZoneSpecification(
            print: (_, __, ___, String msg)
            {
                // Add to log instead of printing to stdout
                log.add(msg);
            }
        );

        return Zone.current.fork(specification: specification).run<void>(testFunction);
    };
}
