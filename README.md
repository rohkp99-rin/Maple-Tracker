<!-- 헤더 배너 -->
<div align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:F59E0B,100:EF4444&height=180&section=header&text=Maple%20Tracker&fontSize=48&fontColor=ffffff&animation=fadeIn&desc=메이플스토리%20경매장%20시세%20등록%20및%20비교%20대시보드&descAlignY=70&descSize=16" width="100%" />

  <!-- 기술 스택 배지 -->
  <p>
    <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" />
    <img src="https://img.shields.io/badge/Django-5.0.3-092E20?style=for-the-badge&logo=django&logoColor=white" />
    <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" />
    <img src="https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white" />
    <img src="https://img.shields.io/badge/Chart.js-FF6384?style=for-the-badge&logo=chartdotjs&logoColor=white" />
  </p>

  <p>
    <b>시즌별 아이템 시세를 기록하고, 차익 판단을 돕기 위해 만든 개인 웹 서비스입니다.</b><br/>
    관심 아이템 9개 슬롯 모니터링 · 빠른 시세 등록 · 평균/최신 시세 시각화
  </p>
</div>

<br/>

## 📌 프로젝트 개요

| 항목 | 내용 |
| :--- | :--- |
| **개발 형태** | 개인 프로젝트 (1인 개발) |
| **개발 배경** | 시즌마다 변동하는 게임 경매장 시세를 체계적으로 기록·비교하여 차익 판단 지원 |
| **핵심 기술** | `Python` · `Django 5.0.3` · `MySQL` · `SQLite` · `Chart.js` · `HTML/CSS/JS` |
| **저장소** | [GitHub Repository](https://github.com/rohkp99-rin/Maple-Tracker) |

---

## ✨ 주요 기능

### 1. 아이템 & 시세 관리 (CRUD)
- 아이템 이름·카테고리·설명을 포함한 **신규 아이템 등록 및 수정/삭제**
- 총 구매 금액과 수량을 입력해 **개당 단가를 자동 계산**하는 시세 등록
- 반복 입력 부담을 줄인 **빠른 구매 시세 등록** 폼 제공

### 2. 경매장 거래 기록소
- 전체 아이템의 **최근 거래 내역** 조회
- 품목별 **최고가 / 최저가** 및 거래 유형(구매/판매), 월드(서버) 정보 요약

### 3. 개인 시세 대시보드 (3×3 모니터링)
- 관심 아이템 **9개 슬롯**을 선택해 **평균 시세와 최신 시세**를 한 화면에서 비교
- **Chart.js** 기반 가격 추이 시각화

---

## 🖼️ 실행 화면

| 아이템 등록 | 시세 등록 (단가 자동 계산) |
| :---: | :---: |
| <img src="images/a.jpg" alt="아이템 등록 화면" width="100%" /> | <img src="images/a.jpg" alt="시세 등록 화면" width="100%" /> |

| 개인 시세 대시보드 (3×3 슬롯) | 경매장 거래 기록소 |
| :---: | :---: |
| <img src="images/a.jpg" alt="개인 시세 대시보드" width="100%" /> | <img src="images/a.jpg" alt="경매장 거래 기록소" width="100%" /> |

---

## 📐 시스템 흐름

```mermaid
flowchart LR
    A[Browser / User] -->|HTTP Request| B[Django URLs]
    B --> C[Views<br/>CRUD · 집계 로직]
    C --> D[Models / ORM<br/>Item · Price]
    D --> E[(Database<br/>MySQL / SQLite)]
    C --> F[Templates + Chart.js]
    F -->|HTML / Chart 렌더링| A
