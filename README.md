# shorts-render

[shorts-factory](https://github.com/HAE-MOO/shorts-factory)(비공개)의 무거운 작업만 돌리는 공개 레포. 공개 레포의 표준 러너는 Actions 시간이 무료라서 렌더링, 녹화, 영상 받기, 목소리 합성, Gemini 검토를 여기서 돌린다.

- 코드와 대본은 이 레포에 없다. 실행할 때마다 `FACTORY_TOKEN`으로 shorts-factory에서 필요한 것만 받아 오고, 결과는 shorts-factory의 `out/...` 브랜치로 올린다.
- 외부 레포 코드를 돌리는 job(record-web의 run, compose-local의 compose)에는 FACTORY_TOKEN을 넣지 않는다.
- 이 레포의 Actions 로그는 누구나 볼 수 있다. 비밀키는 GitHub가 로그에서 가린다. 로그에 개인 정보를 찍지 않는다.

필요한 Secrets: `FACTORY_TOKEN`(shorts-factory만 Contents 읽기/쓰기 권한인 fine-grained 토큰), `ELEVENLABS_API_KEY`, `GEMINI_API_KEY`, `PEXELS_API_KEY`, `PIXABAY_API_KEY`(있으면).
