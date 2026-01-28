# 📱 Screen 설계 가이드

## ✅ 목적
Screen은 하나의 독립적인 화면 단위로,
Provider(Notifier)에서 State를 읽어와 UI를 렌더링하고 사용자 입력을 처리합니다.

---

## 🧱 설계 원칙
- **단일 책임**: 하나의 화면만 담당
- **UI만 담당**: 비즈니스 로직은 Provider에 위임
- **선언적 UI**: State에 따라 UI를 선언적으로 렌더링
- **재사용 가능한 Widget 분리**: 공통 부분은 Component로 추출

---

## ✅ 파일 구조 및 위치

```
lib/
└── features/
    └── {feature_name}/
        └── presentation/
            └── {screen_name}/
                ├── {screen_name}_screen.dart        # Screen ✨
                ├── {screen_name}_provider.dart      # Provider
                ├── {screen_name}_state.dart         # State
                └── widgets/                         # 화면별 Widget
                    ├── {widget_name}_widget.dart
                    └── ...
```

📎 전체 폴더 구조는 `folder.md` 참고

---

## ✅ Screen 기본 구조

### 1. ConsumerWidget (기본)
```dart
// features/companion/presentation/companion_list/companion_list_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'companion_list_provider.dart';
import 'widgets/companion_card.dart';

class CompanionListScreen extends ConsumerWidget {
  const CompanionListScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionListNotifierProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('동행 모집'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context, ref),
          ),
        ],
      ),
      body: state.when(
        initial: () => const SizedBox.shrink(),
        loading: () => const Center(child: CircularProgressIndicator()),
        loaded: (companions, hasMore, page, isLoadingMore) => 
            _buildList(context, ref, companions, hasMore, isLoadingMore),
        error: (message) => _buildError(context, ref, message),
        empty: () => _buildEmpty(context),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToCreate(context),
        child: const Icon(Icons.add),
      ),
    );
  }
  
  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    List<CompanionEntity> companions,
    bool hasMore,
    bool isLoadingMore,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(companionListNotifierProvider.notifier).refresh();
      },
      child: ListView.builder(
        itemCount: companions.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= companions.length) {
            // 페이지네이션 로딩
            if (!isLoadingMore) {
              // 다음 페이지 로드
              Future.microtask(() {
                ref.read(companionListNotifierProvider.notifier).loadMore();
              });
            }
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            );
          }
          
          return CompanionCard(
            companion: companions[index],
            onTap: () => _navigateToDetail(context, companions[index].id),
          );
        },
      ),
    );
  }
  
  Widget _buildError(BuildContext context, WidgetRef ref, String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(message),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ref.read(companionListNotifierProvider.notifier).loadCompanions();
            },
            child: const Text('다시 시도'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildEmpty(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.inbox_outlined, size: 48, color: Colors.grey),
          SizedBox(height: 16),
          Text('동행 모집글이 없습니다'),
        ],
      ),
    );
  }
  
  void _showFilterDialog(BuildContext context, WidgetRef ref) {
    // 필터 Dialog 표시
    showDialog(
      context: context,
      builder: (_) => CompanionFilterDialog(),
    );
  }
  
  void _navigateToCreate(BuildContext context) {
    Navigator.of(context).pushNamed('/companion/create');
  }
  
  void _navigateToDetail(BuildContext context, int companionId) {
    Navigator.of(context).pushNamed(
      '/companion/companion_detail',
      arguments: companionId,
    );
  }
}
```

### 2. ConsumerStatefulWidget (상태 필요)
```dart
// features/ticket/presentation/ticket_scan/ticket_scan_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:camera/camera.dart';
import 'ticket_scan_provider.dart';

class TicketScanScreen extends ConsumerStatefulWidget {
  const TicketScanScreen({super.key});
  
  @override
  ConsumerState<TicketScanScreen> createState() => _TicketScanScreenState();
}

class _TicketScanScreenState extends ConsumerState<TicketScanScreen> {
  CameraController? _cameraController;
  
  @override
  void initState() {
    super.initState();
    _initCamera();
  }
  
  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }
  
  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;
    
    _cameraController = CameraController(
      cameras.first,
      ResolutionPreset.high,
    );
    
    await _cameraController!.initialize();
    
    if (mounted) {
      setState(() {});
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(ticketScanNotifierProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text('티켓 스캔')),
      body: state.when(
        initial: () => _buildCameraView(),
        capturing: () => _buildCameraView(),
        processing: (progress) => _buildProcessing(progress),
        result: (ticket, isEditing, ...) => _buildResult(ticket, isEditing),
        error: (message, canRetry) => _buildError(message, canRetry),
      ),
    );
  }
  
  Widget _buildCameraView() {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }
    
    return Stack(
      children: [
        CameraPreview(_cameraController!),
        // 가이드 오버레이
        Positioned.fill(
          child: CustomPaint(
            painter: TicketGuidePainter(),
          ),
        ),
        // 촬영 버튼
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FloatingActionButton(
              onPressed: _captureImage,
              child: const Icon(Icons.camera_alt),
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildProcessing(double progress) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(value: progress),
          const SizedBox(height: 16),
          Text('처리 중... ${(progress * 100).toInt()}%'),
        ],
      ),
    );
  }
  
  Widget _buildResult(TicketEntity ticket, bool isEditing) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TicketResultCard(ticket: ticket),
          const SizedBox(height: 16),
          if (!ticket.isReliable)
            const WarningBanner(
              message: '인식 정확도가 낮습니다. 정보를 확인해주세요.',
            ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _saveTicket,
            child: const Text('저장'),
          ),
          TextButton(
            onPressed: _retake,
            child: const Text('다시 촬영'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildError(String message, bool canRetry) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(message),
          if (canRetry) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _retake,
              child: const Text('다시 시도'),
            ),
          ],
        ],
      ),
    );
  }
  
  Future<void> _captureImage() async {
    if (_cameraController == null) return;
    
    try {
      final image = await _cameraController!.takePicture();
      final bytes = await image.readAsBytes();
      
      await ref
          .read(ticketScanNotifierProvider.notifier)
          .processImage(bytes);
    } catch (e) {
      // 에러 처리
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('촬영 실패: $e')),
      );
    }
  }
  
  Future<void> _saveTicket() async {
    final success = await ref
        .read(ticketScanNotifierProvider.notifier)
        .saveTicket();
    
    if (success && mounted) {
      Navigator.of(context).pop(true);
    }
  }
  
  void _retake() {
    ref.read(ticketScanNotifierProvider.notifier).reset();
  }
}
```

---

## ✅ Screen 패턴

### 1. 목록 화면 (List Screen)
```dart
class CompanionListScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionListNotifierProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('동행 모집'),
        actions: [_buildFilterButton(ref)],
      ),
      body: state.when(
        loading: () => const LoadingIndicator(),
        loaded: (companions, hasMore, page, isLoadingMore) =>
            _buildList(companions, hasMore, isLoadingMore),
        error: (message) => _buildError(message),
        empty: () => const EmptyView(),
      ),
      floatingActionButton: _buildFAB(),
    );
  }
  
  // Pull-to-Refresh + Pagination
  Widget _buildList(
    List<CompanionEntity> companions,
    bool hasMore,
    bool isLoadingMore,
  ) {
    return RefreshIndicator(
      onRefresh: () => ref.read(provider.notifier).refresh(),
      child: ListView.builder(
        itemCount: companions.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= companions.length) {
            _loadMore();
            return const LoadingIndicator();
          }
          return CompanionCard(companion: companions[index]);
        },
      ),
    );
  }
}
```

### 2. 상세 화면 (Detail Screen)
```dart
class CompanionDetailScreen extends ConsumerWidget {
  final int companionId;
  
  const CompanionDetailScreen({
    super.key,
    required this.companionId,
  });
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionDetailNotifierProvider(companionId));
    
    return Scaffold(
      appBar: AppBar(title: const Text('동행 상세')),
      body: state.when(
        loading: () => const LoadingIndicator(),
        loaded: (companion, isJoining, ...) => _buildDetail(
          context,
          ref,
          companion,
          isJoining,
        ),
        joined: (companion) => _buildJoined(companion),
        error: (message) => _buildError(message),
      ),
    );
  }
  
  Widget _buildDetail(
    BuildContext context,
    WidgetRef ref,
    CompanionEntity companion,
    bool isJoining,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CompanionHeader(companion: companion),
          const Divider(),
          CompanionContent(companion: companion),
          const Divider(),
          CompanionParticipants(companion: companion),
          _buildJoinButton(context, ref, companion, isJoining),
        ],
      ),
    );
  }
  
  Widget _buildJoinButton(
    BuildContext context,
    WidgetRef ref,
    CompanionEntity companion,
    bool isJoining,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ElevatedButton(
        onPressed: isJoining ? null : () => _handleJoin(context, ref),
        child: isJoining
            ? const CircularProgressIndicator()
            : const Text('참가하기'),
      ),
    );
  }
  
  Future<void> _handleJoin(BuildContext context, WidgetRef ref) async {
    final success = await ref
        .read(companionDetailNotifierProvider(companionId).notifier)
        .joinCompanion();
    
    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('참가했습니다')),
      );
    }
  }
}
```

### 3. 폼 화면 (Form Screen)
```dart
class CompanionCreateScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(companionCreateNotifierProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('동행 모집 작성'),
        actions: [
          TextButton(
            onPressed: state.isSubmitting ? null : () => _handleSubmit(context, ref),
            child: state.isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('완료'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 에러 메시지
            if (state.errorMessage != null)
              ErrorBanner(message: state.errorMessage!),
            
            const SizedBox(height: 16),
            
            // 제목
            TextField(
              decoration: const InputDecoration(labelText: '제목'),
              onChanged: (value) =>
                  ref.read(provider.notifier).updateTitle(value),
            ),
            
            const SizedBox(height: 16),
            
            // 내용
            TextField(
              decoration: const InputDecoration(labelText: '내용'),
              maxLines: 5,
              onChanged: (value) =>
                  ref.read(provider.notifier).updateContent(value),
            ),
            
            const SizedBox(height: 16),
            
            // 날짜 선택
            DatePickerField(
              label: '경기 날짜',
              value: state.gameDate,
              onChanged: (date) =>
                  ref.read(provider.notifier).updateGameDate(date),
            ),
            
            const SizedBox(height: 16),
            
            // 팀 선택
            TeamSelector(
              homeTeam: state.homeTeam,
              awayTeam: state.awayTeam,
              onChanged: (home, away) =>
                  ref.read(provider.notifier).updateTeam(home, away),
            ),
          ],
        ),
      ),
    );
  }
  
  Future<void> _handleSubmit(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(companionCreateNotifierProvider.notifier);
    await notifier.submit();
    
    // 성공 시 Navigator
    if (!notifier.state.isSubmitting &&
        notifier.state.errorMessage == null &&
        context.mounted) {
      Navigator.of(context).pop();
    }
  }
}
```

---

## ✅ 사용자 입력 처리

### 1. 버튼 클릭
```dart
ElevatedButton(
  onPressed: () => _handleButtonClick(context, ref),
  child: const Text('클릭'),
)

Future<void> _handleButtonClick(BuildContext context, WidgetRef ref) async {
  final success = await ref
      .read(myNotifierProvider.notifier)
      .doSomething();
  
  if (success && context.mounted) {
    Navigator.of(context).pop();
  }
}
```

### 2. TextField 입력
```dart
TextField(
  onChanged: (value) {
    ref.read(myNotifierProvider.notifier).updateField(value);
  },
)
```

### 3. Form 제출
```dart
final _formKey = GlobalKey<FormState>();

Form(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '필수 입력 항목입니다';
          }
          return null;
        },
      ),
      ElevatedButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _handleSubmit();
          }
        },
        child: const Text('제출'),
      ),
    ],
  ),
)
```

---

## ✅ Navigation 패턴

### 1. Named Routes
```dart
// 이동
Navigator.of(context).pushNamed(
  '/companion/companion_detail',
  arguments: companionId,
);

// 결과 받기
final result = await Navigator.of(context).pushNamed<bool>(
  '/companion/create',
);

if (result == true) {
  // 생성 성공
  ref.read(companionListNotifierProvider.notifier).refresh();
}
```

### 2. GoRouter (추천)
```dart
// 이동
context.go('/companion/companion_detail/$companionId');
context.push('/companion/create');

// 뒤로가기
context.pop();
context.pop(result);
```

---

## ✅ Dialog / BottomSheet

### 1. Dialog
```dart
void _showConfirmDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('확인'),
      content: const Text('정말 삭제하시겠습니까?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('취소'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('삭제'),
        ),
      ],
    ),
  ).then((confirmed) {
    if (confirmed == true) {
      _handleDelete();
    }
  });
}
```

### 2. BottomSheet
```dart
void _showFilterSheet(BuildContext context, WidgetRef ref) {
  showModalBottomSheet(
    context: context,
    builder: (context) => CompanionFilterSheet(),
  ).then((result) {
    if (result != null) {
      ref.read(companionListNotifierProvider.notifier).refresh();
    }
  });
}
```

---

## ✅ SnackBar / Toast

```dart
// 성공
ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(
    content: Text('저장되었습니다'),
    backgroundColor: Colors.green,
  ),
);

// 에러
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(errorMessage),
    backgroundColor: Colors.red,
    action: SnackBarAction(
      label: '다시 시도',
      onPressed: () => _retry(),
    ),
  ),
);
```

---

## ✅ 주의사항

### ❌ 하지 말아야 할 것

1. **Screen에서 비즈니스 로직**
```dart
// ❌ 피하기
class MyScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(myProvider);
    
    // ❌ Screen에서 비즈니스 로직 금지
    final availableItems = state.items
        .where((item) => item.isAvailable)
        .toList();
    
    return ListView.builder(...);
  }
}

// ✅ Provider나 Entity에서 처리
class MyNotifier extends _$MyNotifier {
  List<Item> getAvailableItems() {
    return state.items.where((item) => item.isAvailable).toList();
  }
}
```

2. **build()에서 비동기 작업**
```dart
// ❌ 피하기
@override
Widget build(BuildContext context, WidgetRef ref) async {  // ❌
  final data = await fetchData();  // ❌
  return Text(data);
}

// ✅ Provider에서 처리
@riverpod
Future<String> myData(MyDataRef ref) async {
  return await fetchData();
}

@override
Widget build(BuildContext context, WidgetRef ref) {
  final dataAsync = ref.watch(myDataProvider);
  
  return dataAsync.when(
    data: (data) => Text(data),
    loading: () => CircularProgressIndicator(),
    error: (error, stack) => Text('Error: $error'),
  );
}
```

---

## 📎 관련 문서
- **폴더 구조**: `folder.md`
- **네이밍 규칙**: `naming.md`
- **State 설계**: `state.md`
- **Provider 설계**: `provider.md`
- **Component 설계**: `component.md`
