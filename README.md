# 생물 실험 학습실

Windows PC에서 실행하는 로컬 생물 실험 학습 웹앱입니다. 파란색 실험실 테마와 실험 단계 안내 화면을 제공하며, 첫 AI 메시지에서 진행 중인 실험과 궁금한 점을 먼저 묻습니다. 기존 식물 관찰 예제의 AnythingLLM Developer API 연동 구조를 바탕으로 일반 생물 실험 학습에 맞게 수정했습니다.

## 주요 기능
- 왼쪽 자료 영역: 실험 사진과 PDF, PPT/PPTX, Excel/XLSX, Word/DOCX, CSV, TXT 파일 업로드 및 미리보기
- 오른쪽 AI 채팅: AnythingLLM 워크스페이스와 대화
- 사진·문서 여러 개를 질문과 함께 전달 (최대 10개)
- AnythingLLM 답변에 포함된 생성 파일 다운로드
- 답변 본문으로 문서 생성 요청 시 DOCX/CSV/TXT 파일 생성 지원
- 생물 실험 학습 지침: 단계 안내, 관찰 결과 해석, 오류 가능성 및 확인 방법, 안전 주의
- API 키는 브라우저에 노출되지 않고 로컬 Node.js 서버에서만 사용

## 준비
- Windows 10/11
- Node.js 18 이상
- Docker에서 실행 중인 AnythingLLM
- AnythingLLM Developer API 키와 workspace slug

## 설정 및 실행
1. `start.bat`을 실행합니다. 최초 실행이면 `.env`가 만들어지고 메모장으로 열립니다.
2. `.env`에서 다음 값을 입력하고 저장합니다.
   ```env
   ANYTHINGLLM_URL=http://localhost:3001
   ANYTHINGLLM_API_KEY=발급받은_Developer_API_키
   ANYTHINGLLM_WORKSPACE_SLUG=워크스페이스_slug
   PORT=8765
   ```
3. AnythingLLM이 실행 중인지 확인한 뒤 `start.bat`을 다시 실행합니다.
4. 브라우저에서 `http://127.0.0.1:8765`에 접속합니다.
5. 종료할 때는 서버 창에서 `Ctrl+C`를 누릅니다.

workspace slug는 AnythingLLM 워크스페이스 주소에서 `/workspace/` 뒤에 표시되는 값입니다.

## 실험 학습 AI 지침
서버가 학생의 질문 앞에 생물 실험 학습 지침을 자동으로 붙입니다. 업로드한 실험서와 관찰 자료를 우선 근거로 삼고, 불확실한 사진 판독이나 누락된 조건은 확인 질문을 하도록 설정했습니다. 위험도가 높은 실험은 구체적인 실행 절차 대신 교사·조교의 감독과 기관 안전 지침을 따르도록 안내합니다.

더 구체적인 수업별 답변을 원하면 AnythingLLM 워크스페이스에 해당 실험의 공식 실험서와 수업 자료를 지식베이스로 등록하고, 워크스페이스 시스템 프롬프트에도 수업 수준·실험 범위·평가 기준을 추가하세요.

## 지원 파일 안내
- 업로드: 이미지, PDF, DOC/DOCX, PPT/PPTX, XLS/XLSX, CSV, TXT, MD
- 다운로드: AnythingLLM이 반환한 파일은 원래 파일 형식으로 다운로드됩니다. 웹앱이 답변 본문만으로 생성하는 기본 문서는 DOCX, CSV, TXT 형식입니다. PDF/PPTX/XLSX 파일이 필요하면 AnythingLLM 측 파일 생성 기능/도구가 해당 형식으로 반환하도록 설정해야 합니다.

## 문제 해결
- `설정 필요`: `.env`의 API 키, workspace slug, URL 확인
- `Developer API 키가 올바르지 않습니다`: AnythingLLM Developer API 키인지 확인
- `워크스페이스 slug를 확인해 주세요`: 주소의 `/workspace/` 뒤 문자열 확인
- `AnythingLLM 서버에 연결할 수 없습니다`: Docker와 AnythingLLM 실행 여부, 포트 3001 확인
- 포트 8765 충돌: 기존 서버 창을 종료하거나 `.env`의 PORT 변경
