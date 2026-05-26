.PHONY: setup-hooks analyze test build-runner clean

setup-hooks:
	dart run scripts/setup_hooks.dart

analyze:
	flutter analyze

test:
	flutter test

build-runner:
	dart run build_runner build --delete-conflicting-outputs

clean:
	flutter clean
	flutter pub get
