<div align="center">

<img src="Kanjiyomi/Assets.xcassets/AppIcon.appiconset/Kanjiyomi-AppIcon.png" width="112" alt="Kanjiyomi 앱 아이콘">

# Kanjiyomi

**일본 전단지·간판을 찍으면 단어별 뜻과 한글 발음이 뜨고, 단어장과 퀴즈로 복습하는 iOS 앱**

[![iOS 18.0+](https://img.shields.io/badge/iOS-18.0%2B-000000?logo=apple&logoColor=white)](#빌드) [![Swift](https://img.shields.io/badge/Swift-SwiftUI-F05138?logo=swift&logoColor=white)](#기술-스택) [![Test](https://github.com/kut7728/Kanjiyomi/actions/workflows/test.yml/badge.svg)](https://github.com/kut7728/Kanjiyomi/actions/workflows/test.yml) ![External packages: 0](https://img.shields.io/badge/external%20packages-0-2ea44f)

한국어 | [日本語](README.ja.md) | [English summary](#english-summary)

</div>

<table>
<tr>
<td align="center" width="34%">
<img src="docs/03-design/screenshots/readme/scan-flow.gif" width="260" alt="앨범에서 전단지를 골라 단어를 인식하고, 단어를 탭해 위치를 확인하는 흐름"><br>
<sub>사진 선택 → 단어 인식 → 탭하면 그 위치로 확대</sub>
</td>
<td>

- 사진 속 일본어를 **단어 단위**로 나눠 뜻·읽기·한글 발음을 보여 줘요.
- 단어를 탭하면 사진이 그 자리로 확대되고 말풍선이 떠요.
- 마음에 드는 단어는 단어장에 모아 4지선다 퀴즈로 복습해요.
- 로그인 없음. 사진과 단어는 모두 기기 안에만 있어요.

</td>
</tr>
</table>

## 스크린샷

|  | 스캔·하이라이트 | 단어 상세 | 단어장 | 퀴즈 |
|---|---|---|---|---|
| 라이트 | <img src="docs/03-design/screenshots/readme/light-highlight.png" width="180" alt="스캔 결과 하이라이트 (라이트)"> | <img src="docs/03-design/screenshots/readme/light-detail.png" width="180" alt="단어 상세 (라이트)"> | <img src="docs/03-design/screenshots/readme/light-vocab.png" width="180" alt="단어장 (라이트)"> | <img src="docs/03-design/screenshots/readme/light-quiz.png" width="180" alt="퀴즈 (라이트)"> |
| 다크 | <img src="docs/03-design/screenshots/readme/dark-highlight.png" width="180" alt="스캔 결과 하이라이트 (다크)"> | <img src="docs/03-design/screenshots/readme/dark-detail.png" width="180" alt="단어 상세 (다크)"> | <img src="docs/03-design/screenshots/readme/dark-vocab.png" width="180" alt="단어장 (다크)"> | <img src="docs/03-design/screenshots/readme/dark-quiz.png" width="180" alt="퀴즈 (다크)"> |

<sub>iPhone 17 Pro 시뮬레이터(iOS 27.2), 오프라인 사전 모드. 전단지는 캡처용으로 직접 만든 샘플 이미지예요.</sub>

## 주요 기능

| 기능 | 내용 |
|---|---|
| 스캔 | 카메라·앨범 사진에서 일본어를 읽어요. iOS 26 이상은 세로쓰기도 읽어요. |
| 하이라이트 | 단어를 탭하면 사진이 최대 6배까지 그 위치로 확대돼요. 손가락으로 영역을 그려 그 안의 단어만 볼 수도 있어요. |
| 단어 나누기 3모드 | 사전(오프라인) / 온디바이스 AI(Foundation Models) / ChatGPT(사용자 본인 API 키) |
| 한국어 뜻 | 한국어기초사전·위키낱말사전 일부를 번들해 오프라인으로 보여 줘요. 없는 단어는 지원 기기의 AI가 만들고, 그것도 안 되면 영어 뜻을 보여 줘요. |
| 단어장·사전 검색 | 저장은 사용자가 고를 때만 해요. 사전은 일본어·읽기·**한국어 뜻**으로 찾을 수 있어요. |
| 퀴즈·읽기 패턴 | 저장한 단어로 4지선다를 풀고, 단어에서 모은 한자 읽기 패턴으로 처음 보는 단어의 읽기를 추론해요. |
| 다크 모드 | 모든 화면이 시스템 라이트/다크를 따라가요. |

## 기술 스택

| 영역 | 사용 기술 |
|---|---|
| UI | SwiftUI (iOS 18.0+, iPhone) |
| 저장 | SwiftData — `VersionedSchema`로 스키마 버전 관리, 마이그레이션 테스트 포함 |
| 글자 인식 | Vision — `VNRecognizeTextRequest`, iOS 26+는 `RecognizeDocumentsRequest`로 세로쓰기 |
| 형태소 분리 | NaturalLanguage 토크나이저 + JMdict 최장 일치 |
| 생성 AI | Foundation Models (iOS 26+ 지원 기기, 온디바이스) · OpenAI API(선택) |
| 사전 | SQLite 번들 — JMdict·KANJIDIC2·Unihan(`jmdict.sqlite`, Git LFS), 한국어 보조 사전(`korean.sqlite`) |
| 테스트·CI | XCTest 단위 테스트, GitHub Actions |

외부 Swift 패키지는 **0개**예요. 전부 Apple 프레임워크와 번들 데이터로 동작해요.

## 온디바이스·프라이버시

- 기본 모드(사전·온디바이스 AI)는 네트워크 없이 끝나요.
- 사진은 어떤 모드에서도 기기 밖으로 보내지 않아요.
- ChatGPT 모드에서만 인식된 글자와 단어 정보(읽기·영어 뜻)를 보내요.
- API 키는 앱·저장소에 없어요. 사용자가 넣은 키는 기기 Keychain에만 둬요.
- 계정·분석 SDK·광고 없음. [개인정보 처리방침](https://kut7728.github.io/Kanjiyomi/privacy/)

## 빌드

요구 사항: Xcode 26 이상, Git LFS.

```sh
git lfs install                      # 사전 DB(jmdict.sqlite, 약 120MB)가 LFS에 있어요
git clone https://github.com/kut7728/Kanjiyomi.git
cd Kanjiyomi && open Kanjiyomi.xcodeproj
```

Signing에서 본인 Team을 고르고 실행하면 돼요. LFS 없이 받으면 `jmdict.sqlite`가 포인터 파일만 남아 사전 검색이 동작하지 않아요(`git lfs pull`로 받으면 돼요).

단위 테스트:

```sh
xcodebuild test -project Kanjiyomi.xcodeproj -scheme Kanjiyomi \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -only-testing:KanjiyomiTests
```

CI는 LFS를 받지 않아요. 그래서 단위 테스트는 큰 사전 DB 없이 돌아가요.

<details>
<summary>사전 DB 직접 만들기</summary>

EDRDG와 Unicode에서 원본 데이터를 내려받아요.

```sh
python3 tools/build_dict.py          # JMdict → entries 테이블
python3 tools/build_kanji_layer.py   # KANJIDIC2 + Unihan → 한자 패턴 테이블
```

한국어 보조 사전은 `korean.sqlite`로 이미 들어 있어요. 다시 만들려면 빌드 스크립트에 적힌 버전·SHA-256과 같은 원본 파일을 준비해요.

```sh
python3 tools/build_korean_dict.py \
  --krdict /path/to/krdict-json.zip \
  --wiktionary /path/to/kowiktionary.jsonl.gz \
  --jmdict /path/to/JMdict.gz
python3 -m unittest discover -s tools/tests -p 'test_*.py'
```

해시가 다르면 기존 DB를 지키고 멈춰요. 새 버전으로 갱신할 땐 원본 해시·검수 기록도 같이 고쳐야 해요. 연결 기준과 표본 검수의 한계는 [사전 조사](docs/02-research/README.md)에 있어요.

</details>

## 프로젝트 구조

```
Kanjiyomi/
├── Features/        # 화면 단위: Scan, Vocabulary, WordDetail, Quiz, Search, Settings, Onboarding
├── Services/        # OCR, 토크나이저, 사전, 뜻 생성(Foundation Models·OpenAI), Keychain
│   └── Kanji/       # 한자 읽기 패턴 추출·추론
├── Models/          # SwiftData 모델과 버전별 스키마
├── DesignSystem/    # 색(라이트/다크)·글꼴·공통 컴포넌트
└── Resources/       # jmdict.sqlite (LFS), korean.sqlite
KanjiyomiTests/      # 단위 테스트 (사전·패턴·스키마 마이그레이션 등)
KanjiyomiUITests/    # UI 테스트
tools/               # 사전 DB 빌드 스크립트와 테스트
docs/                # 기획 → 출시 준비 사양 문서
site/                # 개인정보 처리방침·지원 페이지 (GitHub Pages)
```

## 문서

기획부터 출시 준비까지 [docs/](docs/README.md)에 정리돼 있어요.

| 단계 | 문서 |
|---|---|
| 기획 | [제품 요구사항](docs/01-planning/product-requirements.md) |
| 조사 | [사전 데이터 조사](docs/02-research/README.md) · [개선 방안 (2026-11-29)](docs/02-research/improvement-proposals-2026-11-29.md) |
| 화면 | [화면 설계](docs/03-design/README.md) |
| 기술 | [아키텍처·데이터 모델·보안](docs/04-technical/README.md) |
| 구현 | [마일스톤](docs/05-implementation/README.md) |
| 테스트 | [테스트 전략·시나리오](docs/06-testing/README.md) |
| 출시 | [출시 체크리스트·개인정보](docs/07-release/README.md) |

## 로드맵

[개선 방안 조사](docs/02-research/improvement-proposals-2026-11-29.md)에서 고른 다음 작업이에요.

- [x] 다크 모드
- [x] 버튼 배치 정리
- [x] SwiftData 스키마 버전 관리
- [x] 한국어 뜻으로 사전 검색
- [ ] 간격 반복(SRS) 복습 — 퀴즈 결과로 다음 복습일 계산, "오늘 복습 N개"
- [ ] UI 테스트를 CI에
- [ ] 공유 확장 (사진·Safari에서 바로 스캔)
- [ ] 단어장 내보내기 (Anki/CSV)
- [ ] 실시간 카메라 인식, JLPT 급수 표시 (검토 중)

## English summary

Kanjiyomi is an iOS app for reading Japanese flyers and signs. Take or pick a photo, and it splits the text into words with meanings, readings and Korean-alphabet pronunciation. Tap a word to zoom the photo to it. Save words to a vocabulary list and review them with quizzes and kanji reading patterns.

- SwiftUI · SwiftData · Vision · NaturalLanguage · Foundation Models — zero third-party packages.
- Works offline with bundled JMdict and Korean dictionaries; on-device AI on supported iOS 26 devices.
- Photos never leave the device. An optional ChatGPT mode uses the user's own API key, kept in the Keychain.
- Build: install Git LFS, clone, open `Kanjiyomi.xcodeproj`, pick your signing team.

## 데이터 출처와 라이선스

- [JMdict](https://www.edrdg.org/wiki/index.php/JMdict-EDICT_Dictionary_Project), [KANJIDIC2](https://www.edrdg.org/wiki/index.php/KANJIDIC_Project): © Electronic Dictionary Research and Development Group. [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)에 따라 사용하며, 이 데이터로 만든 `jmdict.sqlite`도 같은 라이선스를 따릅니다.
- [한국어기초사전](https://krdict.korean.go.kr/): © 국립국어원. [CC BY-SA 2.0 KR](https://creativecommons.org/licenses/by-sa/2.0/kr/). 일본어 대역어와 영어 뜻을 대조해 한국어 표제어를 연결했습니다.
- [한국어 위키낱말사전](https://ko.wiktionary.org/) 기여자, [Kaikki / Wiktextract](https://kaikki.org/kowiktionary/): [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). 일본어 항목의 한국어 뜻을 추출했습니다.
- 한국어 보조 데이터 [`korean.sqlite`](Kanjiyomi/Resources/korean.sqlite)는 일반 Git으로 배포합니다. 표기·읽기 정규화, 중복 제거, 불확실한 연결 제외를 적용했습니다. 항목별 원문 URL·식별자·원래 라이선스와 원본 날짜·해시는 DB에 포함되어 있으며, 데이터는 각 원출처의 라이선스를 따릅니다. 아래 소스 코드의 All rights reserved 표시는 사전 데이터에 적용하지 않습니다.
- [Unihan Database](https://www.unicode.org/charts/unihan.html): © Unicode, Inc. [Unicode License](https://www.unicode.org/license.txt)에 따라 사용합니다.

## 소스 코드 라이선스

이 저장소의 소스 코드는 © 2026 Kim Ui Taek, All rights reserved입니다. 읽고 참고하는 것은 자유지만, 허락 없이 복제·배포·수정할 수 없습니다. 사전 데이터는 위의 원래 라이선스를 따릅니다.

개인정보 처리방침: https://kut7728.github.io/Kanjiyomi/privacy/ · 문의: kut.support@gmail.com
