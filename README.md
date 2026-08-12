# claude-commands

세션의 시작과 끝을 고정하는 Claude Code 슬래시 명령.

데스크톱 여러 대 · 노트북 · 핸드폰을 오가며 같은 프로젝트를 이어갈 때,
**"어디까지 했더라"와 "올렸던가"를 매번 확인하지 않아도 되게** 하는 것이 목적이다.

| 명령 | 무엇 |
|---|---|
| `/before-work` | 원격을 당겨오고 · 의존성을 맞추고 · 정상인지 확인하고 · 어디서부터인지 보고 |
| `/after-work` | 검증하고 · 커밋하고 · 푸시하고 · (필요하면) PR 만들고 · 인계 문서 갱신하고 · **닫혔는지 확인** |

---

## 어디에 두느냐가 전부다

Claude Code는 슬래시 명령을 두 곳에서 읽는다.

| 위치 | 범위 | 다른 기기로 |
|---|---|---|
| `~/.claude/commands/` | 그 **기기**의 모든 프로젝트 | **안 따라감** |
| `<프로젝트>/.claude/commands/` | 그 **프로젝트** 하나 | **따라감** (커밋되므로) |

핸드폰·웹은 홈 디렉터리가 없다. 그래서 **기기를 오가는 프로젝트는 프로젝트 안에 둬야 한다.**

권장: **둘 다.** 기기마다 `install`로 전역에 깔아두고, 여러 기기에서 여는 프로젝트에는
`add-to-project`로 저장소 안에도 넣는다. 프로젝트 쪽이 우선한다.

---

## 설치

### 새 기기 — 그 기기의 모든 프로젝트에

```bash
git clone https://github.com/peterkwon248/claude-commands.git
cd claude-commands
```

```powershell
.\install.ps1          # Windows
```

```bash
./install.sh           # macOS / Linux
```

→ `~/.claude/commands/`. **새 세션부터** 뜬다 (이미 열린 세션엔 반영 안 됨).

### 프로젝트에 — 저장소를 따라 모든 기기로

```powershell
.\add-to-project.ps1 C:\path\to\project
```

```bash
./add-to-project.sh /path/to/project
```

→ `<프로젝트>/.claude/commands/`. **커밋해야 따라간다:**

```bash
git add .claude/commands && git commit -m "chore: add session commands"
```

---

## 따라오지 않는 것 — 그래서 인계 문서가 필요하다

명령을 저장소에 넣어도 **기기 로컬 상태는 여전히 안 따라온다.**

| | 왜 |
|---|---|
| Claude 메모리 | 경로가 `~/.claude/projects/<프로젝트 경로에서 만든 슬러그>/`다. 기기마다 프로젝트 절대 경로가 다르니 슬러그도 다르다 — 옮겨도 못 찾는다 |
| 태스크 목록 | `~/.claude/tasks/*.json`. 프로젝트 구분 없이 전역이고 세션 임시 상태다. 기기 간에 합치면 엉킨다 |
| gitignore된 파일 | 개인정보·대용량 산출물. 안 올리는 게 의도다 |

그래서 `/after-work`가 매번 **저장소 안 인계 문서**(`docs/작업-상태.md` 등)를 갱신한다.
기기 간 인계는 그 문서 하나로 한다 — 메모리는 캐시지 원본이 아니다.

---

## 명령을 고칠 때

1. 이 저장소의 `commands/*.md`를 고친다
2. 커밋·푸시
3. 각 기기에서 `git pull` 후 `install` 다시 실행
4. 프로젝트 안에 넣어둔 사본은 `add-to-project`로 갱신하고 그 저장소에도 커밋
