# Toonation


## 실행 방법

1. 저장소 클론
```bash
git clone https://github.com/kind4u/toonation.git
```

2. Xcode에서 `toonation.xcodeproj` 열기

3. Alamofire SPM 패키지를 추가했으니 확인 부탁드립니다.
 - File → Packages → Resolve Package Versions

4. 시뮬레이터 또는 디바이스 양측 구동 확인했으니 자유롭게 실행 부탁드립니다.


## 계층 분리 기준

Data - 외부 API 통신 및 Domain 계층으로 전달하기 위한 데이터 정제화
 - NetworkManager : Alamofire Session 관리 및 제네릭 HTTP 요청/응답 처리 간소화
 - ProductAPI : 상품 관련 API Endpoint 정의 및 호출 (현재 단일 API)
 - ProductDTO : API JSON 응답 디코딩 및 Domain Entity(Product)로 변환
 - ProductRepository/APIError : ProductRepositoryProtocol 구현, API 처리 중 발생 가능한 Error를 Domain 계층 ProductError로 변환

Domain - 비즈니스 로직 및 계층 간 계약 정의
 - Product(+ ProductList) : 앱의 핵심 데이터 모델 (Entity)
 - ProductRepositoryProtocol : 데이터 출처에 무관한 데이터 요청 정의
 - FetchProductsUseCase : Repository를 주입받아 상품 목록 조회 비즈니스 로직 수행
 
Presentation - 사용자 가시성 UI 및 표기 로직 구현
 - ProductListViewModel : Domain Protocol 및 UseCase 호출, loading 및 호출 실패 시 로직 구현
 - ContentView(main) : 자체 리스트 View 및 Skeleton(with animation) UI 구현
 - toonationApp : launch 초기에 viewmodel및 protocol 선언


## 가장 고민했던 부분

Domain 구간에 UseCase와 Repository Protocol 구간에서 고민 및 리서치를 오래 했습니다.
초기에 Product Repository를 보호하는 protocol 없이 직접 참조로 구현을 진행하였다가 계층 분리가 깨지는 사실을 뒤늦게 알아차렸고, 해당 Protocol을 추가하면서 프로토콜의 계층 위치에 대해 불분명해서 관련 리서치를 비교적 오래 진행하였습니다.
그 외 Data구간의 API request 구현은 이전 사용한 방식인 Alamofire를 활용한 간소화 request를 활용하여 구현하였고, Presentation 부분도 SwiftUI를 활용한 UI 구현으로 어렵지 않게 마무리 할 수 있었습니다.
