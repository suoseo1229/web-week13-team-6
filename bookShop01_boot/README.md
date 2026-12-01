# bookShop01: Eclipse 실행 및 변경 안내

## 이번 500 오류 수정: 앱에서 로컬 DB 자동 준비

`ORA-00942`에 대응하여 프로젝트의 VO와 MyBatis 매퍼에서 쇼핑몰 구조를 복원했다. SQL Developer에서 별도 SQL을 실행하지 않아도 앱 시작 시 `LocalDatabaseSetup`이 현재 DataSource에 접속하여 준비한다.

- 설정: `bookshop.local-setup.enabled=${BOOKSHOP_LOCAL_SETUP:true}`. 로컬 실습용으로 기본 활성화했다. 기존 DB를 사용할 때는 환경변수 `BOOKSHOP_LOCAL_SETUP=false`로 끌 수 있다.
- 쇼핑몰 테이블 5개가 모두 없을 때만 생성한다. 기존 `CUST_ACCOUNT`, `T_BOARD`, `T_MEMBER`에는 접근하거나 수정하지 않는다.
- 5개가 이미 있으면 스키마와 데이터를 그대로 보존하며 초기화를 건너뛴다. 일부만 있거나 같은 이름의 객체가 있으면 자동 덮어쓰기 없이 오류로 중단한다.
- 추가 SQL: `src/main/resources/db/local/schema.sql`(테이블 5개, 시퀀스 4개), `data.sql`(로컬 시연용 계정과 상품).
- 신규 코드: `src/main/java/com/bookshop01/config/LocalDatabaseSetup.java`. 테이블/권한/객체 충돌 확인 후 생성하며, 상품 표지 PNG도 이미지 저장 경로에 생성한다.
- 샘플 계정: `lee/1212`, `admin/1212`. 샘플 상품은 신간/베스트셀러/스테디셀러 각 1개, 총 3개. **원본 교재 상품을 복원한 데이터가 아니라 실행 확인을 위해 새로 만든 시연 데이터이다.**
- Oracle DDL은 자동 커밋되므로 생성 도중 DB 권한/용량 오류가 나면 일부 객체가 남을 수 있다. 기존 객체를 자동 삭제하지 않으므로 해당 오류를 보고 복구해야 한다. 샘플 INSERT 도중 실패하면 INSERT는 롤백한다.
- Eclipse에서 실행 중인 앱을 중지하고 F5 → Project > Clean → BookShopApplication 실행. 콘솔에서 `LOCAL SHOPPING SETUP COMPLETE` 또는 `Shopping tables already exist`를 확인하고 메인 주소에 접속한다.
- 검증: 현재 Maven 캐시의 의존성을 사용해 전체 Java 소스 62개를 `javac --release 17`로 컴파일 완료했다. SQL 생성 열과 샘플 INSERT 열의 일치를 정적 점검했다. 이 작업 프로세스의 localhost 소켓 접근이 제한되어 실제 Oracle SQL 실행과 웹 브라우저 확인은 미검증이다.

## 적용 범위와 현재 상태

Windows/macOS/Linux에서 동일한 Java 소스를 사용하도록 Eclipse/Maven 구성과 파일 경로를 수정했다. Spring Boot 4.1.2, MyBatis starter 4.0.1, WAR, 기존 JSP 레이아웃을 유지했다. Java 컴파일 기준은 17로 통일했다. 실행에는 JDK 17 이상이 필요하며 조원은 가능하면 JDK 21로 맞춘다.

**실제 OS별 실행 성공을 인증한 결과물은 아니다.** 작업 환경에 Maven/Oracle이 없고 Maven Central DNS 접근이 실패하여 의존성 다운로드, 컴파일, 웹 실행, L1~L5 검증은 수행하지 못했다. 초기 작업은 XML 구문·경로·설정 정적 점검만 수행했고, 이후 Java 전체 컴파일을 추가 확인했다. Eclipse에서 아래 절차로 검증해야 한다.

이번 수정은 OS 공통 실행 기반에 한정한다. 과제의 동적 UI, 버그 1~9 전체 수정, 전후 인증 화면, 개인 기여 보고서, GitHub 협업 기록은 별도 작업이다. 기존 로그인 인터셉터가 있지만 버그 1 완료 인증을 대신하지 않는다.

## 1. 준비물

- Eclipse IDE for Enterprise Java and Web Developers(Maven/m2e 포함)
- JDK 17 이상(권장 21). Windows/Linux x64, Apple Silicon Mac은 macOS aarch64 배포판 등 실제 CPU에 맞게 설치.
- 인터넷: 최초 Maven 의존성 다운로드에 필요.
- 교재의 Oracle 스키마, 테이블, 시퀀스, 샘플 데이터. 원본에는 DB 생성 SQL/덤프가 없었다. 이번에 로컬 시연용 생성 SQL과 자동 준비 코드를 추가했다.
- 기존 상품 이미지 폴더: DB의 상품 번호 및 이미지 파일명과 일치하는 원본.

Oracle은 이 앱과 같은 PC에 있을 필요가 없다. 특히 Mac에서는 학교/조원 PC 또는 별도 서버의 접근 가능한 Oracle DB를 사용해도 된다. 다른 DB로 바꾸려면 Oracle 전용 SQL도 변환해야 하므로 URL만 바꾸면 안 된다.

## 2. Eclipse에서 가져오기

1. ZIP을 새 폴더에 압축 해제한다. 프로젝트를 ZIP 안에서 바로 실행하지 않는다.
2. 기존 잘못 가져온 프로젝트가 있다면 Project Explorer에서 Remove/Delete하되 **Delete project contents on disk는 선택하지 않는다**. 기존 실행 구성도 재사용하지 않는 편이 안전하다.
3. Windows/Linux: Window > Preferences. macOS: Eclipse > Settings/Preferences.
4. Java > Installed JREs > Add > Standard VM에서 설치한 **JDK 홈 폴더**를 등록하고 선택한다. Java > Installed JREs > Execution Environments에서 JavaSE-17에 호환 JDK를 연결한다.
5. File > Import > Maven > Existing Maven Projects.
6. Root Directory로 **src/main/java, src/main/resources, src/main/webapp, Boot pom.xml이 함께 있는 안쪽 bookShop01_boot 폴더**를 선택한다. 이것이 실제 앱이다. 바깥 폴더를 선택해도 상위 집계 POM과 앱이 검색되지만 처음에는 안쪽 앱만 가져오는 것을 권장한다.
7. Finish 후 다운로드가 끝날 때까지 기다린다. 프로젝트 우클릭 > Maven > Update Project > Force Update of Snapshots/Releases > OK.
8. Project > Properties > Resource > Text file encoding을 UTF-8로 확인한다. Java Build Path의 JRE System Library가 설치된 JDK와 연결됐는지 확인한다. Java Compiler는 POM의 17을 따른다.
9. Project > Clean을 실행하고 Problems에 빨간 오류가 있는지 확인한다.

소스 ZIP은 과제 지침대로 IDE 설정과 target/build, jar를 제외했다. Eclipse가 Maven POM에서 설정을 생성한다. 별도 Tomcat 서버 등록은 필요 없다.

## 3. DB와 이미지 설정

src/main/resources/application.properties의 기본 DB 값:

```properties
spring.datasource.url=${DB_URL:jdbc:oracle:thin:@//localhost:1521/FREEPDB1}
spring.datasource.username=${DB_USERNAME:scott}
spring.datasource.password=${DB_PASSWORD:tiger}
```

Run > Run Configurations > Java Application에서 BookShopApplication 실행 구성을 만든 뒤 Environment 탭에 실제 접속 정보를 추가한다.

| 변수 | 값 예시 | 설명 |
|---|---|---|
| DB_URL | jdbc:oracle:thin:@//192.168.0.10:1521/XEPDB1 | 실제 호스트, 포트, 서비스 이름으로 변경 |
| DB_USERNAME | scott | 교재 테이블을 가진 계정 |
| DB_PASSWORD | 실제 비밀번호 | 해당 계정 비밀번호 |
| IMAGE_REPO_PATH | C:/shopping/file_repo | Windows의 기존 이미지 경로 예시 |
| IMAGE_REPO_PATH | /Users/사용자명/bookshop/file_repo | macOS 예시. 실제 사용자 경로 입력 |
| IMAGE_REPO_PATH | /home/사용자명/bookshop/file_repo | Linux 예시. 실제 사용자 경로 입력 |
| SERVER_PORT | 8090 | 포트 충돌 시 8091 등으로 변경 |

IMAGE_REPO_PATH는 자기 OS에 맞는 **한 값만** 등록한다. 따옴표는 붙이지 않는다. 환경변수 대신 properties의 기본값을 직접 수정해도 되지만 DB 비밀번호는 저장소에 올리지 않는다. Oracle SID 방식 접속이 필요한 환경이면 예: jdbc:oracle:thin:@localhost:1521:XE.

이미지 경로를 지정하지 않으면 Java user.home 아래 bookshop/file_repo를 사용한다. Windows는 보통 C:/Users/계정명/bookshop/file_repo, macOS는 /Users/계정명/bookshop/file_repo, Linux는 /home/계정명/bookshop/file_repo이다.

기존 file_repo의 **내용물**을 해당 경로로 복사한다. 구조는 file_repo/상품번호/이미지파일명이다. file_repo/file_repo가 되지 않도록 한다. 신규 업로드의 temp 하위 폴더는 자동 생성된다. Linux에서는 파일명의 대소문자가 DB와 정확히 일치해야 한다. 이미지나 원본 교재 상품 데이터는 자동 복원되지 않는다. 신규 로컬 DB에는 위의 시연용 상품 3개만 생성한다.

## 4. 실행

1. src/main/java/com/bookshop01/BookShopApplication.java 우클릭 > Run As > Java Application. Spring Tools 설치 시 Spring Boot App도 가능하다.
2. Run Configurations > JRE에서 설치한 JDK를 선택한다.
3. Arguments > Working directory는 **실제 앱 프로젝트 루트(src와 Boot pom.xml이 있는 안쪽 폴더)**로 지정한다. JSP를 소스에서 실행할 때 필요하다.
4. Environment에서 위 변수를 설정하고 Run.
5. Console에 Started BookShopApplication과 내장 Tomcat 시작 로그가 있는지 확인한다.
6. 브라우저에서 http://localhost:8090/bookshop01/main/main.do 를 연다. context path는 소문자 bookshop01이다. 포트를 바꿨으면 URL도 바꾼다.

Run on Server / 기존 Tomcat 9로 실행하지 않는다. 앱이 내장 서버를 시작한다.

Maven이 설치돼 있다면 실제 앱 폴더에서 `mvn clean package` 후 `java -jar target/bookShop01-1.0.0.war`로 실행할 수도 있다. Eclipse에서는 Run As > Maven build > Goals에 `clean package`를 입력해 빌드한다. Maven 실행 구성의 JRE도 JDK 17 이상이어야 한다.

## 5. 어디를 어떻게 수정했는가

아래 경로는 실제 앱 폴더 기준이며, 바깥이라고 쓴 항목만 그 상위 폴더 기준이다.

| 파일 | 수정 전 | 수정 후 / 이유 |
|---|---|---|
| 바깥 pom.xml | Java 25 컴파일만 설정, 안쪽 Java만 참조해 Boot 의존성/리소스 누락 | packaging=pom 및 앱 module 선언. 바깥은 집계용, 안쪽이 실행 앱 |
| pom.xml | java.version=21 | 17로 통일. Boot 4.1.2/MyBatis 4.0.1/WAR 의존성은 유지 |
| application.properties | localhost DB와 계정만 고정, 이미지 설정 없음 | DB_URL/DB_USERNAME/DB_PASSWORD/SERVER_PORT 재정의 지원, 공통 이미지 설정 추가, HTTP UTF-8 명시 |
| common/base/BaseController.java | C:\\shopping\\file_repo 고정, 역슬래시 연결, 잘못된 임시 디렉터리 생성 | @Value로 경로 주입, File.separator 사용, temp를 Files.createDirectories로 생성, 브라우저의 경로를 제거한 파일명으로 저장, 빈 업로드 제외 |
| admin/goods/controller/AdminGoodsControllerImpl.java | 별도의 Windows 이미지 경로 상수, 역슬래시 연결 | 부모 BaseController의 공통 경로 사용, 등록/수정/삭제/이동에 File.separator 적용 |
| common/file/FileDownloadController.java | Windows 경로 고정, 스트림 수동 종료, 썸네일 뒤 불필요한 8KB 출력 | 설정 경로 주입, OS별 구분자 대신 File 부모/자식 생성자, 입력 스트림 try-with-resources, PNG 응답에 불필요한 데이터 제거, 상품번호/파일명 경로 검사 |
| 로컬 Eclipse 메타데이터 | 바깥/안쪽 프로젝트 이름 중복, Java 25/21 혼재 | 바깥 이름 bookshop-workspace, 앱 JavaSE-17/Java facet 17 및 UTF-8. 배포 ZIP에는 제외 |
| README.md | 한 줄 실행 안내와 미검증 상태 | 준비물, OS별 설정, Eclipse 절차, 수정 내역, 검증 범위 기록 |

대표 변경 전후:

```java
// 전: Windows에만 맞는 문자열
private static final String CURR_IMAGE_REPO_PATH = "C:\\shopping\\file_repo";
File srcFile = new File(CURR_IMAGE_REPO_PATH + "\\" + "temp" + "\\" + imageFileName);

// 후: 설정을 주입받고 OS가 구분자를 선택
@Value("${bookshop.image-repo-path}")
protected String CURR_IMAGE_REPO_PATH;
File srcFile = new File(CURR_IMAGE_REPO_PATH + File.separator + "temp" + File.separator + imageFileName);
```

```java
// 후: 실제 저장할 임시 폴더를 먼저 생성
File tempDir = new File(CURR_IMAGE_REPO_PATH, "temp");
java.nio.file.Files.createDirectories(tempDir.toPath());
mFile.transferTo(new File(tempDir, safeName).getAbsoluteFile());
```

후속 수정에서 누락된 쇼핑몰 스키마와 시연용 데이터의 자동 준비 기능을 추가했다. 기존 테이블을 변경하지 않는다. 작성자 이름은 실제 담당자가 기입하며, AI 도움으로 OS 경로·실행 설정·안내서를 수정했다는 사실을 개인 보고서에 기록한다.

## 6. 실행 후 검증 및 오류 대응

| 확인 단계 | 직접 확인할 내용 | 현재 상태 |
|---|---|---|
| L1 | 메인, 공통 header/side/footer/최근 상품 | 미검증 |
| L2 | 상품 상세, 표지/상세 이미지, 검색어 자동완성 | 미검증 |
| L3 | lee/1212 로그인, 장바구니 담기 | 미검증. 샘플 계정이 DB에 있어야 함 |
| L4 | 바로 구매부터 주문 결과 | 미검증 |
| L5 | 관리자 계정으로 상품과 이미지 등록 | 미검증. 관리자 암호는 실제 DB 기준 |

- Non-resolvable parent POM: 인터넷/프록시/Maven Central 접근 및 조에서 정한 4.1.2 버전을 확인한 뒤 Maven Update. 임의로 Boot 3으로 낮추지 않는다.
- 빨간 import 오류: 바깥 Java-only 프로젝트 대신 안쪽 Maven 앱을 가져왔는지, Maven 다운로드가 끝났는지 확인.
- UnsupportedClassVersionError: 실행 JRE를 JDK 17 이상으로 지정.
- ORA-12514/12505: 서비스 이름 또는 SID 확인. 연결 거부/시간 초과: DB 실행·호스트·포트·네트워크 확인.
- ORA-00942/00904: 교재 DB의 테이블/열/권한이 맞는지 확인. DB가 없으면 메인도 정상 동작할 수 없다.
- 404: Started 로그, 포트, 소문자 /bookshop01, 앱 작업 디렉터리, WAR 설정 확인.
- 이미지만 안 나옴: IMAGE_REPO_PATH와 상품번호별 폴더, 실제 파일명/대소문자 확인.
- 파일 쓰기 권한 오류: 본인에게 쓰기 권한이 있는 절대경로를 지정.
- Port already in use: 실행 중인 기존 앱을 중지하거나 SERVER_PORT 변경.

제출 전에 조원 PC에서 L1~L5를 실제 확인하고 화면/영상으로 인증한다. 버그 1~9는 각각 별도로 검증·수정·기록해야 한다. 동적 UI HTML, GitHub 주소와 개인 보고서는 이 ZIP에 포함하지 않았다.
