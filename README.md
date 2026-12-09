<h1 align="center">
  <img src="https://raw.githubusercontent.com/kut7728/Kanjiyomi/main/Kanjiyomi/Assets.xcassets/AppIcon.appiconset/Kanjiyomi-AppIcon.png" alt="Kanjiyomi 앱 아이콘" width="96"><br>
  Kanjiyomi
</h1>

<p align="center">
  <a href="https://github.com/kut7728/Kanjiyomi/blob/main/README.md">한국어</a> |
  <a href="https://github.com/kut7728/Kanjiyomi/blob/main/README.ja.md">日本語</a> |
  <a href="https://github.com/kut7728/Kanjiyomi/blob/main/README.md#english">English</a>
</p>

<h3 align="center">일본 거리의 글자, 사진 한 장으로 읽어요.</h3>

<p align="center">
  전단지든 간판이든 찍기만 하면 돼요.<br>
  단어마다 뜻과 한글 발음이 뜨고, 그대로 내 단어장이 돼요.
</p>

<p align="center">
  <img alt="iOS 18 이상" src="https://img.shields.io/badge/iOS-18.0%2B-2D7FF9?labelColor=14171D&amp;logo=apple&amp;logoColor=white">
  <img alt="SwiftUI" src="https://img.shields.io/badge/SwiftUI-SwiftData-2D7FF9?labelColor=14171D&amp;logo=swift&amp;logoColor=white">
  <a href="https://github.com/kut7728/Kanjiyomi/actions/workflows/test.yml"><img alt="테스트" src="https://img.shields.io/github/actions/workflow/status/kut7728/Kanjiyomi/test.yml?branch=main&amp;labelColor=14171D&amp;label=tests"></a>
  <img alt="외부 패키지 0개" src="https://img.shields.io/badge/packages-0-4A5161?labelColor=14171D">
  <img alt="온디바이스" src="https://img.shields.io/badge/on--device-offline%20ready-4A5161?labelColor=14171D">
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/kut7728/Kanjiyomi/main/docs/03-design/screenshots/readme/hero.gif" alt="일본 전단지 사진을 고르면 단어가 나뉘고, 단어를 탭하면 사진 속 위치와 뜻이 뜨고, 단어장에 저장되는 흐름" width="760">
</p>

<p align="center">
  <a href="https://apps.apple.com/kr/app/kanjiyomi-%EC%9D%BC%EC%83%81-%EC%86%8D-%ED%95%9C%EC%9E%90%EB%A1%9C-%EA%B3%B5%EB%B6%80%ED%95%98%EA%B8%B0/id6823233324">App Store에서 다운로드</a> ·
  <a href="https://github.com/kut7728/Kanjiyomi/blob/main/docs/03-design/screenshots/readme/hero.mp4?raw=true">데모 영상 (MP4)</a> ·
  <a href="https://kut7728.github.io/Kanjiyomi/">앱 소개 페이지</a>
</p>

## 왜 Kanjiyomi?

일본 마트 전단지에 「半額」라고 써 있어요. 번역기에 넣으면 "반값"은 나와요.
그런데 어떻게 읽는지, 다음에 또 보면 기억할지는 남지 않아요.

Kanjiyomi는 문장을 통째로 번역하지 않아요. **단어로 쪼개서** 읽기와 한글 발음을 붙여 줘요.
마음에 든 단어는 한 번 눌러 모아 두고, 퀴즈로 다시 만나요.

## 이렇게 써요

<img align="right" src="https://raw.githubusercontent.com/kut7728/Kanjiyomi/main/docs/03-design/screenshots/readme/light-result.png" alt="스캔 결과: 인식된 단어 목록" width="200">

### 📷 찍으면 단어로 나뉘어요

카메라로 찍거나 앨범에서 고르세요.
일본어를 단어 단위로 끊고, 뜻·읽기·한글 발음을 한 줄씩 보여 줘요.

세로로 쓴 간판도 읽어요. (iOS 26 이상)

<br clear="right">

<img align="left" src="https://raw.githubusercontent.com/kut7728/Kanjiyomi/main/docs/03-design/screenshots/readme/light-highlight.png" alt="단어를 탭하면 사진 속 위치가 확대되고 말풍선에 뜻이 뜬다" width="200">

### 👆 누르면 그 자리로

단어를 누르면 사진이 그 위치로 확대돼요.
박스와 말풍선이 바로 떠요.

손가락으로 영역을 그리면 그 안의 단어만 볼 수도 있어요.

<br clear="left">

<img align="right" src="https://raw.githubusercontent.com/kut7728/Kanjiyomi/main/docs/03-design/screenshots/readme/light-detail.png" alt="단어 상세: 駅前, えきまえ, 에키마에, 역 앞, 구성 한자" width="200">

### 🔊 뜻과 한글 발음, 한자까지

駅前 → **역 앞**, えきまえ, **에키마에**.
발음을 듣고, 어떤 한자가 어떻게 읽혔는지 확인해요.

같은 한자가 들어간 다른 단어도 같이 보여 줘요.

<br clear="right">

<img align="left" src="https://raw.githubusercontent.com/kut7728/Kanjiyomi/main/docs/03-design/screenshots/readme/light-quiz.png" alt="단어장 단어로 푸는 4지선다 퀴즈" width="200">

### 🔖 모아서, 다시 만나요

저장은 내가 고를 때만 해요.
모은 단어로 4지선다 퀴즈를 풀어요.

단어에서 한자 읽기 패턴을 모아, 처음 보는 단어의 읽기도 맞혀 보게 해요.

<br clear="left">

### 🌗 밤에도 편하게

모든 화면이 라이트·다크를 따라가요.

<p align="center">
  <img src="https://raw.githubusercontent.com/kut7728/Kanjiyomi/main/docs/03-design/screenshots/readme/light-dark.png" alt="스캔 결과와 단어 상세를 라이트·다크 모드로 비교" width="860">
</p>

## 사진은 폰 밖으로 안 나가요

- 기본 모드는 **오프라인**이에요. 사전이 앱 안에 들어 있어요.
- 지원 기기에서는 **온디바이스 AI**(Foundation Models)가 사전에 없는 뜻을 채워요.
- ChatGPT 모드는 선택이에요. 내 API 키를 쓰고, 키는 Keychain에만 둬요. 보내는 건 인식된 글자뿐, 사진은 안 보내요.
- 로그인·광고·분석 SDK 없음. [개인정보 처리방침](https://kut7728.github.io/Kanjiyomi/privacy/)

<sub>캡처: iPhone 17 Pro 시뮬레이터(iOS 27.2), 사전 모드. 전단지는 캡처용으로 직접 만든 샘플이에요.</sub>

## 만든 방법

<details>
<summary><b>기술 스택</b> — Apple 프레임워크만, 외부 패키지 0개</summary>

| 영역 | 사용 기술 |
|---|---|
| UI | SwiftUI (iOS 18.0+, iPhone) |
| 저장 | SwiftData — `VersionedSchema`로 스키마 버전 관리, 마이그레이션 테스트 포함 |
| 글자 인식 | Vision — `VNRecognizeTextRequest`, iOS 26+는 `RecognizeDocumentsRequest`로 세로쓰기 |
| 단어 분리 | NaturalLanguage 토크나이저 + JMdict 최장 일치 |
| 생성 AI | Foundation Models (iOS 26+ 지원 기기, 온디바이스) · OpenAI API (선택) |
| 사전 | SQLite 번들 — JMdict·KANJIDIC2·Unihan(`jmdict.sqlite`, Git LFS), 한국어 보조 사전(`korean.sqlite`) |
| 테스트·CI | XCTest 단위 테스트, GitHub Actions |

</details>

<details>
<summary><b>빌드</b> — Xcode 26 이상, Git LFS</summary>

```sh
git lfs install                      # 사전 DB(jmdict.sqlite, 약 120MB)가 LFS에 있어요
git clone https://github.com/kut7728/Kanjiyomi.git
cd Kanjiyomi && open Kanjiyomi.xcodeproj
```

Signing에서 본인 Team을 고르고 실행하면 돼요. LFS 없이 받으면 `jmdict.sqlite`가 포인터 파일만 남아 사전이 동작하지 않아요. `git lfs pull`로 받으면 돼요.

단위 테스트:

```sh
xcodebuild test -project Kanjiyomi.xcodeproj -scheme Kanjiyomi \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  -only-testing:KanjiyomiTests
```

CI는 LFS를 받지 않아요. 그래서 단위 테스트는 큰 사전 DB 없이 돌아가요.

**사전 DB 직접 만들기** — EDRDG와 Unicode에서 원본을 내려받아요.

```sh
python3 tools/build_dict.py          # JMdict → entries 테이블
python3 tools/build_kanji_layer.py   # KANJIDIC2 + Unihan → 한자 패턴 테이블
```

한국어 보조 사전은 `korean.sqlite`로 이미 들어 있어요. 다시 만들려면 빌드 스크립트에 적힌 버전·SHA-256과 같은 원본을 준비해요.

```sh
python3 tools/build_korean_dict.py \
  --krdict /path/to/krdict-json.zip \
  --wiktionary /path/to/kowiktionary.jsonl.gz \
  --jmdict /path/to/JMdict.gz
python3 -m unittest discover -s tools/tests -p 'test_*.py'
```

해시가 다르면 기존 DB를 지키고 멈춰요. 새 버전으로 갱신할 땐 원본 해시·검수 기록도 같이 고쳐야 해요. 연결 기준과 표본 검수의 한계는 [사전 조사](https://github.com/kut7728/Kanjiyomi/blob/main/docs/02-research/README.md)에 있어요.

</details>

<details>
<summary><b>프로젝트 구조</b></summary>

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

</details>

<details>
<summary><b>사양 문서</b> — 기획부터 출시 준비까지</summary>

| 단계 | 문서 |
|---|---|
| 기획 | [제품 요구사항](https://github.com/kut7728/Kanjiyomi/blob/main/docs/01-planning/product-requirements.md) |
| 조사 | [사전 데이터 조사](https://github.com/kut7728/Kanjiyomi/blob/main/docs/02-research/README.md) · [개선 방안 (2026-11-29)](https://github.com/kut7728/Kanjiyomi/blob/main/docs/02-research/improvement-proposals-2026-11-29.md) |
| 화면 | [화면 설계](https://github.com/kut7728/Kanjiyomi/blob/main/docs/03-design/README.md) |
| 기술 | [아키텍처·데이터 모델·보안](https://github.com/kut7728/Kanjiyomi/blob/main/docs/04-technical/README.md) |
| 구현 | [마일스톤](https://github.com/kut7728/Kanjiyomi/blob/main/docs/05-implementation/README.md) |
| 테스트 | [테스트 전략·시나리오](https://github.com/kut7728/Kanjiyomi/blob/main/docs/06-testing/README.md) |
| 출시 | [출시 체크리스트·개인정보](https://github.com/kut7728/Kanjiyomi/blob/main/docs/07-release/README.md) |

</details>

## 다음에 올 것

- [x] 다크 모드 · 버튼 배치 정리
- [x] SwiftData 스키마 버전 관리 · 한국어 뜻으로 사전 검색
- [ ] **간격 반복(SRS) 복습** — "오늘 복습 N개"
- [ ] UI 테스트를 CI에
- [ ] 공유 확장 — 사진·Safari에서 바로 스캔
- [ ] 단어장 내보내기 (Anki/CSV)

자세한 우선순위는 [개선 방안 조사](https://github.com/kut7728/Kanjiyomi/blob/main/docs/02-research/improvement-proposals-2026-11-29.md)에 있어요.

<a name="english"></a>

## English

**Read Japanese street text with one photo.** Snap a flyer or a sign. Kanjiyomi splits it into words and shows each meaning, reading and Korean-alphabet pronunciation. Tap a word and the photo zooms to it. Save the ones you like and review them with quizzes.

- SwiftUI · SwiftData · Vision · NaturalLanguage · Foundation Models. Zero third-party packages.
- Works offline with bundled JMdict and Korean dictionaries. On-device AI fills gaps on supported iOS 26 devices.
- Photos never leave the phone. The optional ChatGPT mode uses your own API key, kept in the Keychain.
- Build: install Git LFS, clone, open `Kanjiyomi.xcodeproj`, pick your signing team.

## 라이선스

<details>
<summary><b>데이터 출처와 라이선스</b></summary>

- [JMdict](https://www.edrdg.org/wiki/index.php/JMdict-EDICT_Dictionary_Project), [KANJIDIC2](https://www.edrdg.org/wiki/index.php/KANJIDIC_Project): © Electronic Dictionary Research and Development Group. [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)에 따라 사용하며, 이 데이터로 만든 `jmdict.sqlite`도 같은 라이선스를 따릅니다.
- [한국어기초사전](https://krdict.korean.go.kr/): © 국립국어원. [CC BY-SA 2.0 KR](https://creativecommons.org/licenses/by-sa/2.0/kr/). 일본어 대역어와 영어 뜻을 대조해 한국어 표제어를 연결했습니다.
- [한국어 위키낱말사전](https://ko.wiktionary.org/) 기여자, [Kaikki / Wiktextract](https://kaikki.org/kowiktionary/): [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). 일본어 항목의 한국어 뜻을 추출했습니다.
- 한국어 보조 데이터 [`korean.sqlite`](https://github.com/kut7728/Kanjiyomi/blob/main/Kanjiyomi/Resources/korean.sqlite)는 일반 Git으로 배포합니다. 표기·읽기 정규화, 중복 제거, 불확실한 연결 제외를 적용했습니다. 항목별 원문 URL·식별자·원래 라이선스와 원본 날짜·해시는 DB에 포함되어 있으며, 데이터는 각 원출처의 라이선스를 따릅니다. 아래 소스 코드의 All rights reserved 표시는 사전 데이터에 적용하지 않습니다.
- [Unihan Database](https://www.unicode.org/charts/unihan.html): © Unicode, Inc. [Unicode License](https://www.unicode.org/license.txt)에 따라 사용합니다.

</details>

소스 코드는 © 2026 Kim Ui Taek, All rights reserved. 읽고 참고하는 건 자유지만, 허락 없이 복제·배포·수정할 수 없어요. 사전 데이터는 위의 원래 라이선스를 따릅니다.

[개인정보 처리방침](https://kut7728.github.io/Kanjiyomi/privacy/) · 문의: kut.support@gmail.com
