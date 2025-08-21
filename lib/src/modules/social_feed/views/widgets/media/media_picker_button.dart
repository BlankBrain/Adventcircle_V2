import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import '../../../../../core/app_export.dart';

/// MediaPickerButton - Media selection widget with camera and gallery options
/// 
/// Features:
/// - Options for camera, gallery, video
/// - Recent media preview
/// - Multiple selection support
/// - File size validation
/// - Permission handling
/// - Accessibility support
/// 
/// Example usage:
/// ```dart
/// MediaPickerButton(
///   onMediaSelected: (files) => handleSelectedMedia(files),
///   maxFiles: 5,
///   maxFileSize: 10 * 1024 * 1024, // 10MB
///   allowedTypes: [MediaType.image, MediaType.video],
/// )
/// ```

enum MediaType {
  image,
  video,
  camera,
}

class MediaPickerButton extends StatefulWidget {
  /// Callback when media is selected
  final Function(List<File> files) onMediaSelected;
  
  /// Maximum number of files that can be selected
  final int maxFiles;
  
  /// Maximum file size in bytes
  final int maxFileSize;
  
  /// Allowed media types
  final List<MediaType> allowedTypes;
  
  /// Whether to allow multiple selection
  final bool allowMultiple;
  
  /// Whether to show recent media preview
  final bool showRecentMedia;
  
  /// Button style variant
  final MediaPickerStyle style;
  
  /// Custom icon widget
  final Widget? customIcon;
  
  /// Custom label text
  final String? labelText;
  
  /// Whether button is enabled
  final bool enabled;

  const MediaPickerButton({
    super.key,
    required this.onMediaSelected,
    this.maxFiles = 10,
    this.maxFileSize = 50 * 1024 * 1024, // 50MB default
    this.allowedTypes = const [MediaType.image, MediaType.video],
    this.allowMultiple = true,
    this.showRecentMedia = true,
    this.style = MediaPickerStyle.elevated,
    this.customIcon,
    this.labelText,
    this.enabled = true,
  });

  @override
  State<MediaPickerButton> createState() => _MediaPickerButtonState();
}

enum MediaPickerStyle {
  elevated,
  outlined,
  text,
  icon,
}

class _MediaPickerButtonState extends State<MediaPickerButton> {
  final ImagePicker _picker = ImagePicker();
  List<File> _selectedFiles = [];
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.labelText ?? 'Select media',
      button: true,
      enabled: widget.enabled,
      child: _buildButton(context),
    );
  }

  Widget _buildButton(BuildContext context) {
    switch (widget.style) {
      case MediaPickerStyle.elevated:
        return _buildElevatedButton(context);
      case MediaPickerStyle.outlined:
        return _buildOutlinedButton(context);
      case MediaPickerStyle.text:
        return _buildTextButton(context);
      case MediaPickerStyle.icon:
        return _buildIconButton(context);
    }
  }

  Widget _buildElevatedButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: widget.enabled && !_isLoading ? () => _showMediaOptions(context) : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      icon: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
              ),
            )
          : widget.customIcon ?? const Icon(Icons.add_photo_alternate),
      label: Text(widget.labelText ?? 'Add Media'),
    );
  }

  Widget _buildOutlinedButton(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: widget.enabled && !_isLoading ? () => _showMediaOptions(context) : null,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      icon: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            )
          : widget.customIcon ?? const Icon(Icons.add_photo_alternate),
      label: Text(widget.labelText ?? 'Add Media'),
    );
  }

  Widget _buildTextButton(BuildContext context) {
    return TextButton.icon(
      onPressed: widget.enabled && !_isLoading ? () => _showMediaOptions(context) : null,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      icon: _isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            )
          : widget.customIcon ?? const Icon(Icons.add_photo_alternate),
      label: Text(widget.labelText ?? 'Add Media'),
    );
  }

  Widget _buildIconButton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        onPressed: widget.enabled && !_isLoading ? () => _showMediaOptions(context) : null,
        icon: _isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              )
            : widget.customIcon ?? 
                const Icon(
                  Icons.add_photo_alternate,
                  color: AppColors.primary,
                ),
        tooltip: widget.labelText ?? 'Add Media',
        iconSize: 28,
      ),
    );
  }

  void _showMediaOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.greyLight,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Title
                const Text(
                  'Select Media',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Options
                if (widget.allowedTypes.contains(MediaType.camera))
                  _buildOptionTile(
                    context: context,
                    icon: Icons.camera_alt,
                    title: 'Camera',
                    subtitle: 'Take a photo or video',
                    onTap: () {
                      Navigator.pop(context);
                      _pickFromCamera();
                    },
                  ),
                
                if (widget.allowedTypes.contains(MediaType.image))
                  _buildOptionTile(
                    context: context,
                    icon: Icons.photo_library,
                    title: 'Gallery',
                    subtitle: widget.allowMultiple 
                        ? 'Select up to ${widget.maxFiles} images'
                        : 'Select an image',
                    onTap: () {
                      Navigator.pop(context);
                      _pickFromGallery(MediaType.image);
                    },
                  ),
                
                if (widget.allowedTypes.contains(MediaType.video))
                  _buildOptionTile(
                    context: context,
                    icon: Icons.videocam,
                    title: 'Video',
                    subtitle: widget.allowMultiple 
                        ? 'Select up to ${widget.maxFiles} videos'
                        : 'Select a video',
                    onTap: () {
                      Navigator.pop(context);
                      _pickFromGallery(MediaType.video);
                    },
                  ),
                
                const SizedBox(height: 8),
                
                // Cancel button
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptionTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: AppColors.primary,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.textSecondary,
        ),
      ),
      onTap: onTap,
    );
  }

  Future<void> _pickFromCamera() async {
    try {
      // Check camera permission
      final cameraStatus = await Permission.camera.request();
      if (!cameraStatus.isGranted) {
        _showError('Camera permission is required');
        return;
      }

      setState(() {
        _isLoading = true;
      });

      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );

      if (photo != null) {
        final file = File(photo.path);
        await _processSelectedFiles([file]);
      }
    } catch (e) {
      _showError('Failed to capture image');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _pickFromGallery(MediaType type) async {
    try {
      // Check storage permission
      final storageStatus = await Permission.storage.request();
      if (!storageStatus.isGranted && !Platform.isIOS) {
        _showError('Storage permission is required');
        return;
      }

      setState(() {
        _isLoading = true;
      });

      if (type == MediaType.image) {
        if (widget.allowMultiple) {
          final List<XFile> images = await _picker.pickMultiImage(
            imageQuality: 85,
          );
          
          if (images.isNotEmpty) {
            final files = images.map((image) => File(image.path)).toList();
            await _processSelectedFiles(files);
          }
        } else {
          final XFile? image = await _picker.pickImage(
            source: ImageSource.gallery,
            imageQuality: 85,
          );
          
          if (image != null) {
            final file = File(image.path);
            await _processSelectedFiles([file]);
          }
        }
      } else if (type == MediaType.video) {
        final XFile? video = await _picker.pickVideo(
          source: ImageSource.gallery,
          maxDuration: const Duration(minutes: 5),
        );
        
        if (video != null) {
          final file = File(video.path);
          await _processSelectedFiles([file]);
        }
      }
    } catch (e) {
      _showError('Failed to select media');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _processSelectedFiles(List<File> files) async {
    // Validate file count
    if (files.length > widget.maxFiles) {
      _showError('You can only select up to ${widget.maxFiles} files');
      return;
    }

    // Validate file sizes
    List<File> validFiles = [];
    for (final file in files) {
      final fileSize = await file.length();
      if (fileSize > widget.maxFileSize) {
        final maxSizeMB = widget.maxFileSize / (1024 * 1024);
        _showError('File size must be less than ${maxSizeMB.toStringAsFixed(1)}MB');
        continue;
      }
      validFiles.add(file);
    }

    if (validFiles.isNotEmpty) {
      setState(() {
        _selectedFiles = validFiles;
      });
      widget.onMediaSelected(validFiles);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}