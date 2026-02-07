# K-Beauty Concierge App 🇰🇷✨

외국인 관광객을 위한 한국 피부과/성형외과 시술 정보 및 실시간 견적 플랫폼입니다.
직관적인 UI와 3D 시각화 기술을 통해 복잡한 의료 정보를 쉽게 전달합니다.

## 🚀 Key Features

* **Toss-style UI:** 직관적이고 미려한 사용자 경험 (Flutter).
* **3D Treatment Visualization:** 시술 부위 및 원리를 3D 모델로 확인 (`model_viewer_plus`).
* **Smart Estimate:** 시술 장바구니 및 Tax Refund(세금 환급) 자동 계산.
* **Supabase Backend:** 안전한 데이터 관리 및 인증 (예정).

## 🛠 Tech Stack

* **Frontend:** Flutter (Dart 3.0+)
* **State Management:** Riverpod
* **Design:** Google Fonts (Noto Sans), Custom Color Palette (Pastel Pink/Green)
* **3D Rendering:** Google `<model-viewer>`

## 📱 How to Run

1.  **패키지 설치:**
    ```bash
    flutter pub get
    ```

2.  **앱 실행:**
    ```bash
    flutter run
    ```

## 📂 Project Structure

* `lib/theme`: 색상 및 폰트 테마 정의.
* `lib/screens`: 주요 UI 화면 (Home, Detail, Quote).
* `lib/models`: 데이터 모델 클래스.
* `lib/providers`: 상태 관리 로직 (장바구니).

---
*Developed by University Student Team*