# leetcode-sql

LeetCode 무료 SQL 문제를 하루 한 문제씩 푸는 기록입니다.
애널리틱스 엔지니어 관점에서 고른 50문제를 대상으로 합니다.

## 진행 방식

1. [`problems.json`](problems.json)의 순서대로 하루 3문제를 LeetCode에서 풉니다.
2. 통과하면 브라우저 확장 [LeetHub v2](https://github.com/arunbhardwaj/LeetHub-2.0)가 풀이를 이 레포에 자동으로 커밋합니다.
3. 문제마다 붙어 있는 "마트 관점 질문"을 함께 생각해 봅니다.

매일 08:00(KST)에 GitHub Action이 아직 풀지 않은 첫 3문제를 이슈로 열고, 풀이가 커밋되면 해당 이슈를 닫습니다.
이미 열린 이슈가 있는 문제는 건너뛰므로, 못 푼 문제가 있어도 매일 새 문제 3개가 열립니다.

## 문제 선정 기준

- **무료 문제만** 대상으로 합니다.
- **실무 패턴 우선**: 문제 하나가 실무에서 자주 쓰는 패턴 하나를 대표합니다.
- **비즈니스 테이블 우선**: 주문·고객·상품·활동 로그 문제를 고르고 퍼즐형 문제는 뺐습니다.
- **KPI·마트 연결**: 쿼리 결과가 그대로 지표나 마트 테이블이 될 수 있는 문제를 우선했습니다.
- **난이도**: Easy 17, Medium 28, Hard 5

## 패턴별 구성

한 주에 한 패턴씩, 쉬운 문제부터 풉니다.

| 패턴 | 문제 수 | 실무에서 쓰이는 곳 |
|---|---|---|
| 집계·조건부 집계 | 8 | 지표 정의, 전환율, 퍼널 |
| 조인 | 7 | 팩트·디멘션 결합, 그레인 관리 |
| 윈도우: 순위·Top-N | 8 | 랭킹, 최신 레코드 선택 |
| 윈도우: 누적·이동·LAG | 6 | 추이, 전기 대비 증감 |
| 날짜·리텐션·코호트 | 9 | 재방문, 첫 구매, 이탈 분석 |
| 연속 구간·이벤트 순서 | 4 | 연속 로그인, 세션, 퍼널 단계 |
| 중복 제거·시점 기준·피벗 | 6 | 이력 테이블, 특정 날짜 기준 값 |
| 문자열·데이터 정제 | 2 | 원천 데이터 클렌징 |

도메인별로는 이커머스 11, 유통 11, SaaS 9, 공통 19문제입니다.

## problems.json 형식

| 필드 | 내용 |
|---|---|
| `id`, `slug`, `title` | LeetCode 문제 번호, 주소용 이름, 제목 |
| `level` | 난이도 |
| `pattern`, `domain` | 위 표의 패턴, 관련 도메인 |
| `summary` | 한국어 요약 (전문 번역이 아니며, 원문은 링크에서 확인) |
| `mart` | 마트 모델링 관점에서 생각해 볼 질문 |

문제 주소는 `https://leetcode.com/problems/{slug}/` 입니다.

<!---LeetCode Topics Start-->
# LeetCode Topics
## Database
|  |
| ------- |
| [0183-customers-who-never-order](https://github.com/kaylee125/leetcode-sql/tree/master/0183-customers-who-never-order) |
| [1045-customers-who-bought-all-products](https://github.com/kaylee125/leetcode-sql/tree/master/1045-customers-who-bought-all-products) |
| [1174-immediate-food-delivery-ii](https://github.com/kaylee125/leetcode-sql/tree/master/1174-immediate-food-delivery-ii) |
| [1193-monthly-transactions-i](https://github.com/kaylee125/leetcode-sql/tree/master/1193-monthly-transactions-i) |
| [1211-queries-quality-and-percentage](https://github.com/kaylee125/leetcode-sql/tree/master/1211-queries-quality-and-percentage) |
| [1581-customer-who-visited-but-did-not-make-any-transactions](https://github.com/kaylee125/leetcode-sql/tree/master/1581-customer-who-visited-but-did-not-make-any-transactions) |
| [1633-percentage-of-users-attended-a-contest](https://github.com/kaylee125/leetcode-sql/tree/master/1633-percentage-of-users-attended-a-contest) |
| [1907-count-salary-categories](https://github.com/kaylee125/leetcode-sql/tree/master/1907-count-salary-categories) |
| [1934-confirmation-rate](https://github.com/kaylee125/leetcode-sql/tree/master/1934-confirmation-rate) |
| [3497-analyze-subscription-conversion](https://github.com/kaylee125/leetcode-sql/tree/master/3497-analyze-subscription-conversion) |
<!---LeetCode Topics End-->