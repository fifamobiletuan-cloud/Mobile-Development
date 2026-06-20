import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../theme/app_theme.dart';
import '../services/backend_monitor.dart';
import '../services/product_service.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

enum _VSState { initial, preview, finding, results }

class VisualSearchScreen extends StatefulWidget {
  const VisualSearchScreen({super.key});

  @override
  State<VisualSearchScreen> createState() => _VisualSearchScreenState();
}

class _VisualSearchScreenState extends State<VisualSearchScreen>
    with SingleTickerProviderStateMixin {
  _VSState _state = _VSState.initial;
  File? _pickedImage;
  List<Product>? _results;
  String? _errorMsg;
  final _picker = ImagePicker();
  late AnimationController _searchAnim;
  late Animation<double> _pulseAnim;

  double _cropWidth = 260;
  double _cropHeight = 340;
  double? _cropLeft;
  double? _cropTop;

  @override
  void initState() {
    super.initState();
    _searchAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.85, end: 1.15).animate(
      CurvedAnimation(parent: _searchAnim, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _searchAnim.dispose();
    super.dispose();
  }

  Future<void> _pickCamera() async {
    try {
      final XFile? file =
          await _picker.pickImage(source: ImageSource.camera, imageQuality: 90);
      if (file != null) {
        setState(() {
          _pickedImage = File(file.path);
          _state = _VSState.preview;
          _results = null;
          _errorMsg = null;
        });
      }
    } catch (e) {
      _showError('Không thể mở camera. Vui lòng kiểm tra quyền truy cập.');
    }
  }

  Future<void> _pickGallery() async {
    try {
      final XFile? file =
          await _picker.pickImage(source: ImageSource.gallery, imageQuality: 90);
      if (file != null) {
        setState(() {
          _pickedImage = File(file.path);
          _state = _VSState.preview;
          _results = null;
          _errorMsg = null;
        });
      }
    } catch (e) {
      _showError('Không thể mở thư viện ảnh. Vui lòng kiểm tra quyền truy cập.');
    }
  }

  Future<void> _startSearch() async {
    if (_pickedImage == null) return;
    setState(() => _state = _VSState.finding);

    try {
      const apiKey = 'YOUR_GEMINI_API_KEY';
      final model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: apiKey,
      );

      final imageBytes = await _pickedImage!.readAsBytes();
      final prompt = TextPart(
          'Phân tích bức ảnh. Trả về đúng 1 chuỗi JSON (không markdown). Mục "category" BẮT BUỘC chỉ được chọn 1 từ trong danh sách này: Sunglass, Backpack, Wallet, Bag, Shirt, Pant, Dress, Shoe, Watch. Mục "color" là màu chủ đạo bằng tiếng Anh (VD: Black/White/Red/Blue...).');
      final imagePart = DataPart('image/jpeg', imageBytes);

      final response = await model.generateContent([
        Content.multi([prompt, imagePart])
      ]);

      if (response.text == null) {
        throw Exception('Gemini không trả về kết quả');
      }

      String jsonStr = response.text!.trim();
      if (jsonStr.startsWith('```json')) {
        jsonStr = jsonStr.replaceAll('```json', '').replaceAll('```', '').trim();
      } else if (jsonStr.startsWith('```')) {
        jsonStr = jsonStr.replaceAll('```', '').trim();
      }
      final aiData = jsonDecode(jsonStr);
      final category = aiData['category'] ?? '';
      final color = aiData['color'] ?? '';

      debugPrint('====================================');
      debugPrint('Gemini Vision API Response:');
      debugPrint('Category: $category');
      debugPrint('Color: $color');
      debugPrint('====================================');

      final results = await ProductService.searchByAi(category, color);
      
      if (mounted) {
        setState(() {
          _results = results;
          _state = _VSState.results;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMsg = e.toString();
          _results = [];
          _state = _VSState.results;
        });
        _showError('Có lỗi xảy ra: $e');
      }
    }
  }

  void _reset() => setState(() {
        _state = _VSState.initial;
        _pickedImage = null;
        _results = null;
        _errorMsg = null;
      });

  void _showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    switch (_state) {
      case _VSState.initial:
        return _buildInitial();
      case _VSState.preview:
        return _buildPreview();
      case _VSState.finding:
        return _buildFinding();
      case _VSState.results:
        return _buildResults();
    }
  }

  Widget _buildInitial() {
    return Scaffold(
      body: BackendAwareBody(
        child: Stack(
        children: [
          CachedNetworkImage(imageUrl: 'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=600',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            errorWidget: (context, url, error) =>
                Container(color: Colors.grey.shade800),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black38, Colors.black87],
                stops: [0.25, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios,
                            color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        'Visual search',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Search for an outfit by\ntaking a photo or uploading\nan image',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 28),
                      ElevatedButton(
                        onPressed: _pickCamera,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primary,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 52),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          elevation: 0,
                        ),
                        child: const Text('TAKE A PHOTO',
                            style: TextStyle(
                                fontWeight: FontWeight.w700, letterSpacing: 1.2)),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: _pickGallery,
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 52),
                          side:
                              const BorderSide(color: Colors.white, width: 1.5),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                        ),
                        child: const Text(
                          'UPLOAD AN IMAGE',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildPreview() {
    final size = MediaQuery.of(context).size;
    _cropLeft ??= (size.width - _cropWidth) / 2;
    _cropTop ??= (size.height - _cropHeight) / 2;

    return Scaffold(
      backgroundColor: Colors.black,
      body: BackendAwareBody(
        child: Stack(
          fit: StackFit.expand,
        children: [
          if (_pickedImage != null)
            Positioned.fill(
              child: Image.file(_pickedImage!, fit: BoxFit.contain),
            ),
          Positioned(
            left: _cropLeft,
            top: _cropTop,
            child: Container(
              width: _cropWidth,
              height: _cropHeight,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white.withValues(alpha:0.8), width: 1.5),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  _Corner(
                    top: -1, left: -1,
                    onPanUpdate: (d) => setState(() {
                      double dx = d.delta.dx;
                      double dy = d.delta.dy;
                      if (_cropWidth - dx >= 100) { _cropLeft = _cropLeft! + dx; _cropWidth -= dx; }
                      if (_cropHeight - dy >= 100) { _cropTop = _cropTop! + dy; _cropHeight -= dy; }
                    }),
                  ),
                  _Corner(
                    top: -1, right: -1,
                    onPanUpdate: (d) => setState(() {
                      double dx = d.delta.dx;
                      double dy = d.delta.dy;
                      if (_cropWidth + dx >= 100) { _cropWidth += dx; }
                      if (_cropHeight - dy >= 100) { _cropTop = _cropTop! + dy; _cropHeight -= dy; }
                    }),
                  ),
                  _Corner(
                    bottom: -1, left: -1,
                    onPanUpdate: (d) => setState(() {
                      double dx = d.delta.dx;
                      double dy = d.delta.dy;
                      if (_cropWidth - dx >= 100) { _cropLeft = _cropLeft! + dx; _cropWidth -= dx; }
                      if (_cropHeight + dy >= 100) { _cropHeight += dy; }
                    }),
                  ),
                  _Corner(
                    bottom: -1, right: -1,
                    onPanUpdate: (d) => setState(() {
                      double dx = d.delta.dx;
                      double dy = d.delta.dy;
                      if (_cropWidth + dx >= 100) { _cropWidth += dx; }
                      if (_cropHeight + dy >= 100) { _cropHeight += dy; }
                    }),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios,
                          color: Colors.white, size: 20),
                      onPressed: _reset,
                    ),
                    const Text(
                      'Crop the item',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: _startSearch,
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: AppTheme.primary.withValues(alpha:0.5),
                          blurRadius: 20,
                          spreadRadius: 2)
                    ],
                  ),
                  child: const Icon(Icons.search, color: Colors.white, size: 30),
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildFinding() {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BackendAwareBody(
        child: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 20),
                onPressed: _reset,
              ),
            ),
            const Spacer(),
            ScaleTransition(
              scale: _pulseAnim,
              child: const Icon(Icons.search, size: 84, color: AppTheme.primary),
            ),
            const SizedBox(height: 28),
            const Text(
              'Finding similar\nresults...',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                height: 1.35,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildResults() {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: _reset,
        ),
        title: const Text('Similar items'),
      ),
      body: BackendAwareBody(
        child: _errorMsg != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    _errorMsg!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: AppTheme.primary),
                  ),
                ),
              )
            : (_results == null || _results!.isEmpty)
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.search_off, size: 64, color: AppTheme.greyText),
                        const SizedBox(height: 16),
                        const Text(
                          'Không có sản phẩm phù hợp',
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.greyText),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Thử chụp lại một bức ảnh rõ ràng hơn nhé.',
                          style: TextStyle(color: AppTheme.greyText),
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: _results!.length,
                    itemBuilder: (context, i) => ProductCard(
                      product: _results![i],
                    ),
                  ),
      ),
    );
  }
}

class _Corner extends StatelessWidget {
  final double? top, bottom, left, right;
  final GestureDragUpdateCallback? onPanUpdate;
  const _Corner({this.top, this.bottom, this.left, this.right, this.onPanUpdate});

  @override
  Widget build(BuildContext context) {
    Alignment alignment = Alignment.center;
    if (top != null && left != null) alignment = Alignment.bottomRight;
    if (top != null && right != null) alignment = Alignment.bottomLeft;
    if (bottom != null && left != null) alignment = Alignment.topRight;
    if (bottom != null && right != null) alignment = Alignment.topLeft;

    return Positioned(
      top: top != null ? -15 : null,
      bottom: bottom != null ? -15 : null,
      left: left != null ? -15 : null,
      right: right != null ? -15 : null,
      child: GestureDetector(
        onPanUpdate: onPanUpdate,
        child: Container(
          width: 40,
          height: 40,
          color: Colors.transparent,
          alignment: alignment,
          child: Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              border: Border(
                top: top != null ? const BorderSide(color: Colors.white, width: 3) : BorderSide.none,
                bottom: bottom != null ? const BorderSide(color: Colors.white, width: 3) : BorderSide.none,
                left: left != null ? const BorderSide(color: Colors.white, width: 3) : BorderSide.none,
                right: right != null ? const BorderSide(color: Colors.white, width: 3) : BorderSide.none,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

