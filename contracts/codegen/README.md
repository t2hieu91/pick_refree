# Reproduce the wire contract clients offline

Source → Pydantic/FastAPI export → OpenAPI Generator7.26.0 → generated TS and Dart library. No custom checker or test framework. Do not edit exported JSON or generated client code to repair a mismatch; change the authorized typed source/config and regenerate both consumers. The export CLI is artifact generation, not a task/check coordinator.

Generator: manually supplied `.tools/t08/openapi-generator-cli-7.26.0.jar`, SHA256 `1760050094997b9cc790cc1350be095f15da8c08a996b184d3eadc4ccda5e35e`. This identifies the local input; publisher signature/checksum was not independently verified. Existing Android Studio bundled Java25.0.2 executes it; it is not an Android build. Generator OpenAPI3.1 support is labeled beta, so repeat focused compatibility checks when source or generator changes. The default `dart` generator was rejected for incorrect oneOf flattening; use `dart-dio`/built_value here.

## Export and generate

Run from the repository root with installed dependencies/cache. These commands do not download or upgrade. Missing inputs: stop and request manual acquisition; never invoke an npm generator wrapper, remote registry init/add or hosted codegen service.

```powershell
$env:PYTHONPATH = Join-Path (Get-Location) 'backend/src'
& .\backend\.venv\Scripts\python.exe -B -m pickle_referee.shared.contracts.export --output-root .
if ($LASTEXITCODE -ne 0) { throw 'Export failed' }

$taskJava = 'C:/Program Files/Android/Android Studio/jbr/bin/java.exe'
$taskJar = '.tools/t08/openapi-generator-cli-7.26.0.jar'
$taskFlags = 'apiTests=false,modelTests=false,apiDocs=false,modelDocs=false'
& $taskJava -jar $taskJar generate -i contracts/api/openapi.json -g typescript-fetch -c contracts/codegen/typescript.json -o web-admin/src/api/generated --global-property $taskFlags
if ($LASTEXITCODE -ne 0) { throw 'TypeScript generation failed' }
& $taskJava -jar $taskJar generate -i contracts/api/openapi.json -g dart-dio -c contracts/codegen/dart.json -t contracts/codegen/dart-templates -o mobile/lib/data/remote/generated --global-property $taskFlags
if ($LASTEXITCODE -ne 0) { throw 'Dart generation failed' }
```

TS config keeps timestamps as strings and uses `.js` import specifiers, compatible with Vite and Node ESM. `stringEnums: false` emits const objects with union types: string enum wire values remain unchanged, and T-11's literal boolean values compile without invalid TypeScript boolean enum members. Generated internals contain upstream `any` conversion code; these serializers are not runtime schema validators and must not be used to bypass backend validation or unknown-version handling. Handwritten schemas define the actual contract.

## Build the generated Dart library

`mobile/lib/data/remote/generated` is a standalone generated library, not a fourth product app. It has its own pubspec/lock/package_config; root `mobile` pub get does not restore this nested package. It is not imported into the Flutter UI yet; root mobile/pubspec remains unchanged. Future feature wiring must explicitly authorize a path dependency/adapter and check the app. Android packaging is outside T-08.

Pubspec/gitignore templates pin dependencies without package:test and retain the library lock. T-11 also overrides five upstream built_value partials under `dart-templates/serialization/built_value/`: variable_type, variable_serializer_type, class_members, class_inline_enums and deserialize_properties. Their only added conditions keep boolean properties, defaults and serializer types as native bool and omit inappropriate inline string-enum classes. Other template behavior stays upstream. Literal-true constraints in the source schema/server are preserved; clients remain transport adapters, not schema validators. Do not repair generated models by hand or replace true with the string "true".

Direct versions: dio5.11.1, one_of/one_of_serializer1.5.0, built_value/built_value_generator8.13.0, built_collection5.1.2, build_runner2.16.2. pubspec.lock retains all transitive resolutions; test_api/matcher are transitive build tooling dependencies, not a newly introduced test suite. No dependency change is needed for the auth API.

```powershell
$taskRepoRoot = (Get-Location).Path
$env:PUB_CACHE = Join-Path $taskRepoRoot '.tools/t08/pub-cache'
$env:DART_SUPPRESS_ANALYTICS = 'true'
$env:CI = 'true'
$env:LOCALAPPDATA = Join-Path $taskRepoRoot '.tools/t08/home/Local'
$env:APPDATA = Join-Path $taskRepoRoot '.tools/t08/home/Roaming'
$env:USERPROFILE = Join-Path $taskRepoRoot '.tools/t08/home'
Push-Location mobile/lib/data/remote/generated
try {
  & 'D:/flutter/bin/cache/dart-sdk/bin/dart.exe' --suppress-analytics pub get --offline --enforce-lockfile
  if ($LASTEXITCODE -ne 0) { throw 'Offline restore failed' }
  & 'D:/flutter/bin/cache/dart-sdk/bin/dart.exe' --packages=.dart_tool/package_config.json "$taskRepoRoot/.tools/t08/pub-cache/hosted/pub.dev/build_runner-2.16.2/bin/build_runner.dart" build
  if ($LASTEXITCODE -ne 0) { throw 'Serializer generation failed' }
  & 'D:/flutter/bin/cache/dart-sdk/bin/dart.exe' --suppress-analytics analyze --no-fatal-warnings lib
  if ($LASTEXITCODE -ne 0) { throw 'Generated library analysis failed' }
} finally {
  Pop-Location
}
```

With `--packages` and a source file, Dart uses direct VM mode: do not pass dartdev's `--suppress-analytics` flag on that invocation. Scoped environment suppresses telemetry and directs writable home/cache paths to this workspace. `analyze --no-fatal-warnings` deliberately reports generated unused-import/unused-parameter warnings: six at T-08, nine with the T-11 auth API. This is not a clean/no-warning claim. Error-level diagnostics still fail. No warning policy in the main app or system settings was changed.

Web consumers put Origin/CSRF headers in `Configuration.headers` so the generated request's JSON Content-Type is merged. An `initOverrides.headers` object replaces the complete header set; if that override is necessary, explicitly retain Content-Type. Browser Web sessions use cookies/credentials, never a bearer token copied to localStorage. See [auth and Mobile secure-storage integration contract](../api/auth.md).

For Web use the existing `npm --prefix web-admin run typecheck`/build commands in root README with pinned Node on the process PATH; no install is needed after generating models. T-08 additionally compiled generated TS with strict NodeNext to execute real serialization/HTTP scenarios. Build/typecheck does not prove runtime authorization or transaction correctness.

## Canonical candidate v1

`canonical-candidate-v1.json` is a source-defined vector, not an engine result. Canonical bytes are the validated candidate's JSON-mode fields including creation binding, explicit null and UTC timestamp, UTF-8, recursively sorted keys, compact separators and no NaN. SHA256 identifies those bytes. UUID spelling and equivalent UTC timestamp representations are normalized by the typed backend; Unicode text is not normalized/stripped. JSON key order and Unicode escapes do not change identity. Strict integer fields reject bool, fractions and values outside the interoperable range. Candidate payload/version changes change identity; upload anchor/request changes do not.

Reproducibility checks compare generator-managed file bytes from a second destination plus built_value `*.g.dart` outputs from the same lock. `.dart_tool`, compiled artifacts, local telemetry, timestamps/paths in logs and upstream FILES bookkeeping are not runtime contract output. Preserve previous failed invocations as evidence; never rewrite them to PASS.

See [wire semantics and reserved paths](../api/README.md) and [actual T-08 results](../../docs/verification/T-08.md). No unit tests, checker scripts, independent review or automatic SDK/dependency downloads are part of this workflow.
