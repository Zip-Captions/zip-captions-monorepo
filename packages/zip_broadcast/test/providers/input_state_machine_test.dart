import 'package:flutter_test/flutter_test.dart';
import 'package:zip_broadcast/src/models/broadcast_session_state.dart';
import 'package:zip_broadcast/src/models/input_state_machine.dart';

import '../helpers/pbt.dart';

const _error = EngineErrorState('lost');

enum _Kind { starting, active, paused, error }

_Kind _kindOf(EngineSessionState state) => switch (state) {
  EngineStartingState() => _Kind.starting,
  EngineActiveState() => _Kind.active,
  EnginePausedState() => _Kind.paused,
  EngineErrorState() => _Kind.error,
};

/// The table of the functional spec, section 6, written out on its own.
const _table = <(_Kind, InputEvent), _Kind>{
  (_Kind.starting, InputEvent.opened): _Kind.active,
  (_Kind.starting, InputEvent.failed): _Kind.error,
  (_Kind.active, InputEvent.sessionPaused): _Kind.paused,
  (_Kind.active, InputEvent.failed): _Kind.error,
  (_Kind.paused, InputEvent.sessionResumed): _Kind.active,
  (_Kind.error, InputEvent.retry): _Kind.starting,
  (_Kind.error, InputEvent.sessionResumed): _Kind.starting,
};

void main() {
  group('BR12.2: one input', () {
    test('an errored input returns only by retry or session resume', () {
      for (final event in InputEvent.values) {
        final next = nextInputState(_error, event, message: 'x');
        final returns =
            event == InputEvent.retry || event == InputEvent.sessionResumed;
        expect(_kindOf(next), returns ? _Kind.starting : _Kind.error);
      }
    });

    test('only an active input may deliver a result', () {
      expect(const EngineActiveState().deliversResults, isTrue);
      expect(const EngineStartingState().deliversResults, isFalse);
      expect(const EnginePausedState().deliversResults, isFalse);
      expect(_error.deliversResults, isFalse);
    });
  });

  group('BR12.2 to BR12.4: the session follows its inputs', () {
    test('one active input keeps the session active', () {
      expect(
        summariseInputs([_error, const EngineActiveState()]),
        InputsSummary.active,
      );
    });

    test('every input in error loses them all', () {
      expect(summariseInputs([_error, _error]), InputsSummary.allInError);
    });

    test('a retry in progress is not all lost', () {
      expect(
        summariseInputs([_error, const EngineStartingState()]),
        InputsSummary.starting,
      );
    });

    test('paused inputs with errors are paused', () {
      expect(
        summariseInputs([_error, const EnginePausedState()]),
        InputsSummary.paused,
      );
    });
  });

  group('TP-14: the input states match their model', () {
    // Each step is one event on one of three inputs.
    final steps = any.listWithLengthInRange(
      1,
      40,
      any.combine2(
        any.intInRange(0, 3),
        any.choose(InputEvent.values),
        (input, event) => (input, event),
      ),
    );

    Glados<List<(int, InputEvent)>>(steps).test('over generated events', (
      commands,
    ) {
      final real = List<EngineSessionState>.filled(
        3,
        const EngineStartingState(),
      );
      final model = List.filled(3, _Kind.starting);
      for (final (input, event) in commands) {
        real[input] = nextInputState(real[input], event, message: 'x');
        model[input] = _table[(model[input], event)] ?? model[input];

        final why = 'commands: $commands';
        expect(real.map(_kindOf), model, reason: why);
        for (final state in real) {
          if (state is EngineErrorState) {
            expect(state.deliversResults, isFalse, reason: why);
          }
        }
        expect(
          summariseInputs(real) == InputsSummary.allInError,
          model.every((k) => k == _Kind.error),
          reason: why,
        );
      }
    });
  });
}
