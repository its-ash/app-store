STORE_ID := app-store

.PHONY: run build catalog test analyze clean

run:
	flutter pub get && flutter run

build:
	flutter pub get && flutter build apk --release --target-platform android-arm64

catalog:
	python3 tools/build_catalog.py --out catalog.json

test:
	flutter test

analyze:
	flutter analyze

clean:
	flutter clean
	rm -rf dist

# deploy, release, bump, store-check, store-meta, version
EXTRA_ASSETS := dist/ash-store.apk dist/shelf.apk
RELEASE_DEPS := legacy-asset

legacy-asset:
	@mkdir -p dist && cp "$(APK)" dist/ash-store.apk && cp "$(APK)" dist/shelf.apk

include store.mk
