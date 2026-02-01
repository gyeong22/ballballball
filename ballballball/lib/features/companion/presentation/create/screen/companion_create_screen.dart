import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/app_color_styles.dart';
import '../../../domain/companion_list/companion_category.dart';
import '../../../domain/detail/entity/companion_detail_entity.dart';
import '../../companion_list/companion_list_provider.dart';
import '../../detail/provider/companion_detail_provider.dart';
import '../provider/companion_create_provider.dart';
import '../state/companion_create_state.dart';

/// 동행 글 작성/수정 화면
class CompanionCreateScreen extends ConsumerStatefulWidget {
  /// 수정 모드일 때 기존 데이터
  final CompanionDetailEntity? editData;

  const CompanionCreateScreen({
    super.key,
    this.editData,
  });

  /// 수정 모드인지 여부
  bool get isEditMode => editData != null;

  @override
  ConsumerState<CompanionCreateScreen> createState() =>
      _CompanionCreateScreenState();
}

class _CompanionCreateScreenState extends ConsumerState<CompanionCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _tagController = TextEditingController();

  CompanionCategory _selectedCategory = CompanionCategory.move;
  int _maxParticipants = 4;
  final List<String> _tags = [];

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    // 수정 모드일 때 기존 데이터로 초기화
    if (widget.editData != null) {
      final data = widget.editData!;
      _titleController.text = data.title;
      _contentController.text = data.content;
      _maxParticipants = data.maxParticipants;
      _tags.addAll(data.tagNames);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 상태 변화 감지
    ref.listen<CompanionCreateState>(
      companionCreateNotifierProvider,
      (previous, next) {
        next.when(
          initial: () {},
          submitting: () {
            setState(() => _isSubmitting = true);
          },
          success: (companionId) {
            setState(() => _isSubmitting = false);
            // 목록 새로고침
            ref.read(companionListNotifierProvider.notifier).refresh();
            // 수정 모드일 때 상세 화면도 새로고침
            if (widget.isEditMode) {
              ref.invalidate(companionDetailNotifierProvider(companionId));
            }
            // 성공 메시지 및 화면 닫기
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(widget.isEditMode ? '동행 글이 수정되었습니다' : '동행 글이 작성되었습니다'),
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.of(context).pop(true); // 수정 완료 시 true 반환
          },
          error: (message) {
            setState(() => _isSubmitting = false);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(widget.isEditMode ? '수정 실패: $message' : '작성 실패: $message'),
                behavior: SnackBarBehavior.floating,
                backgroundColor: AppColorStyles.warning,
              ),
            );
          },
        );
      },
    );

    return Scaffold(
      backgroundColor: AppColorStyles.white,
      appBar: AppBar(
        backgroundColor: AppColorStyles.white,
        surfaceTintColor: Colors.transparent,
        title: _buildCategoryDropdown(),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: _isSubmitting ? null : () => _showExitConfirmDialog(),
        ),
        actions: [
          TextButton(
            onPressed: _isSubmitting ? null : _handleSubmit,
            child: _isSubmitting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    '완료',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _isSubmitting
                          ? AppColorStyles.gray3
                          : AppColorStyles.primary100,
                    ),
                  ),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 제목 입력
                _buildSectionTitle('제목'),
                const SizedBox(height: 12),
                _buildTitleField(),
                const SizedBox(height: 28),

                // 내용 입력
                _buildSectionTitle('내용'),
                const SizedBox(height: 12),
                _buildContentField(),
                const SizedBox(height: 28),

                // 모집 인원
                _buildSectionTitle('모집 인원'),
                const SizedBox(height: 12),
                _buildParticipantSelector(),
                const SizedBox(height: 28),

                // 태그 입력
                _buildSectionTitle('태그', isOptional: true),
                const SizedBox(height: 12),
                _buildTagInput(),
                const SizedBox(height: 12),
                _buildTagChips(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 섹션 타이틀
  Widget _buildSectionTitle(String title, {bool isOptional = false}) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColorStyles.textPrimary,
          ),
        ),
        if (isOptional)
          Text(
            ' (선택)',
            style: TextStyle(
              fontSize: 14,
              color: AppColorStyles.gray3,
            ),
          ),
      ],
    );
  }

  /// 카테고리 드롭다운 (앱바용)
  Widget _buildCategoryDropdown() {
    return PopupMenuButton<CompanionCategory>(
      initialValue: _selectedCategory,
      onSelected: (category) => setState(() => _selectedCategory = category),
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: AppColorStyles.white,
      elevation: 4,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _selectedCategory.displayName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColorStyles.textPrimary,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: AppColorStyles.textPrimary,
            size: 24,
          ),
        ],
      ),
      itemBuilder: (context) => CompanionCategory.values.map((category) {
        final isSelected = _selectedCategory == category;
        return PopupMenuItem<CompanionCategory>(
          value: category,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Text(
                  category.displayName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected
                        ? AppColorStyles.primary100
                        : AppColorStyles.textPrimary,
                  ),
                ),
                const Spacer(),
                if (isSelected)
                  const Icon(
                    Icons.check_rounded,
                    color: AppColorStyles.primary100,
                    size: 20,
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  /// 제목 입력 필드
  Widget _buildTitleField() {
    return TextFormField(
      controller: _titleController,
      enabled: !_isSubmitting,
      maxLength: 50,
      style: const TextStyle(
        fontSize: 16,
        color: AppColorStyles.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: '제목을 입력해주세요',
        hintStyle: TextStyle(color: AppColorStyles.gray3),
        filled: true,
        fillColor: AppColorStyles.gray5,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColorStyles.primary100,
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.all(16),
        counterStyle: TextStyle(color: AppColorStyles.gray3),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '제목을 입력해주세요';
        }
        return null;
      },
    );
  }

  /// 내용 입력 필드
  Widget _buildContentField() {
    return TextFormField(
      controller: _contentController,
      enabled: !_isSubmitting,
      maxLength: 1000,
      maxLines: 8,
      style: const TextStyle(
        fontSize: 15,
        color: AppColorStyles.textPrimary,
        height: 1.5,
      ),
      decoration: InputDecoration(
        hintText: '동행에 대해 자세히 설명해주세요\n\n예) 경기 시간, 만나는 장소, 원하는 동행 조건 등',
        hintStyle: TextStyle(
          color: AppColorStyles.gray3,
          height: 1.5,
        ),
        filled: true,
        fillColor: AppColorStyles.gray5,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColorStyles.primary100,
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.all(16),
        counterStyle: TextStyle(color: AppColorStyles.gray3),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '내용을 입력해주세요';
        }
        if (value.trim().length < 10) {
          return '내용을 10자 이상 입력해주세요';
        }
        return null;
      },
    );
  }

  /// 모집 인원 선택기
  Widget _buildParticipantSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColorStyles.gray5,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '최대 인원 (본인 포함)',
            style: TextStyle(
              fontSize: 15,
              color: AppColorStyles.gray1,
            ),
          ),
          Row(
            children: [
              _buildParticipantButton(
                icon: Icons.remove,
                onTap: _maxParticipants > 2
                    ? () => setState(() => _maxParticipants--)
                    : null,
              ),
              Container(
                width: 48,
                alignment: Alignment.center,
                child: Text(
                  '$_maxParticipants명',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColorStyles.textPrimary,
                  ),
                ),
              ),
              _buildParticipantButton(
                icon: Icons.add,
                onTap: _maxParticipants < 4
                    ? () => setState(() => _maxParticipants++)
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 인원 조절 버튼
  Widget _buildParticipantButton({
    required IconData icon,
    VoidCallback? onTap,
  }) {
    final isEnabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isEnabled ? AppColorStyles.primary100 : AppColorStyles.gray4,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 20,
          color: AppColorStyles.white,
        ),
      ),
    );
  }

  /// 태그 입력 필드
  Widget _buildTagInput() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _tagController,
            enabled: !_isSubmitting && _tags.length < 5,
            style: const TextStyle(
              fontSize: 15,
              color: AppColorStyles.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: _tags.length >= 5 ? '태그는 최대 5개까지' : '태그 입력 (최대 5개)',
              hintStyle: TextStyle(color: AppColorStyles.gray3),
              filled: true,
              fillColor: AppColorStyles.gray5,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: AppColorStyles.primary100,
                  width: 1.5,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            onSubmitted: _addTag,
            inputFormatters: [
              LengthLimitingTextInputFormatter(15),
            ],
          ),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: _tags.length < 5 ? () => _addTag(_tagController.text) : null,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: _tags.length < 5
                  ? AppColorStyles.primary100
                  : AppColorStyles.gray4,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.add,
              color: AppColorStyles.white,
            ),
          ),
        ),
      ],
    );
  }

  /// 태그 추가
  void _addTag(String tag) {
    final trimmed = tag.trim();
    if (trimmed.isNotEmpty && !_tags.contains(trimmed) && _tags.length < 5) {
      setState(() {
        _tags.add(trimmed);
        _tagController.clear();
      });
    }
  }

  /// 태그 칩 목록
  Widget _buildTagChips() {
    if (_tags.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _tags.map((tag) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColorStyles.primary20,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColorStyles.primary60),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '#$tag',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColorStyles.primary100,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                onTap: () => setState(() => _tags.remove(tag)),
                child: Icon(
                  Icons.close,
                  size: 16,
                  color: AppColorStyles.primary100,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  /// 제출 처리
  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) return;

    if (widget.isEditMode) {
      // 수정 모드
      ref.read(companionCreateNotifierProvider.notifier).update(
            companionId: widget.editData!.companionId,
            title: _titleController.text.trim(),
            content: _contentController.text.trim(),
            category: _selectedCategory,
            maxParticipants: _maxParticipants,
            tagNames: _tags,
          );
    } else {
      // 생성 모드
      ref.read(companionCreateNotifierProvider.notifier).submit(
            title: _titleController.text.trim(),
            content: _contentController.text.trim(),
            category: _selectedCategory,
            maxParticipants: _maxParticipants,
            tagNames: _tags,
          );
    }
  }

  /// 나가기 확인 다이얼로그
  void _showExitConfirmDialog() {
    final hasContent = _titleController.text.isNotEmpty ||
        _contentController.text.isNotEmpty ||
        _tags.isNotEmpty;

    if (!hasContent) {
      Navigator.of(context).pop();
      return;
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppColorStyles.secondaryOrange100.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.edit_off_outlined,
                  color: AppColorStyles.secondaryOrange100,
                  size: 28,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                widget.isEditMode ? '수정 취소' : '작성 취소',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColorStyles.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.isEditMode
                    ? '수정 중인 내용이 사라집니다.\n정말 나가시겠습니까?'
                    : '작성 중인 내용이 사라집니다.\n정말 나가시겠습니까?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: AppColorStyles.gray2,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColorStyles.gray1,
                          side: BorderSide(color: AppColorStyles.gray4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '계속 작성',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop(); // 다이얼로그 닫기
                          Navigator.of(context).pop(); // 화면 닫기
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColorStyles.secondaryOrange100,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          '나가기',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
