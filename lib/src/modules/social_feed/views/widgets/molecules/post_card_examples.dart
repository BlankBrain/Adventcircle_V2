import 'package:flutter/material.dart';
import '../../../../../core/app_export.dart';
import '../../../../../models/remote_response/post_model.dart';
import '../../../../../models/remote_response/user_model.dart';
import 'post_card.dart';

/// Example usage and demonstration of PostCard widgets
/// 
/// This file demonstrates how to use the enhanced PostCard widget with various
/// content types including job postings, testimonials, events, and more.
/// 
/// Usage Examples:
/// - Regular PostCard with manual properties
/// - PostCard.fromModel with PostModel (recommended)
/// - Various post types (jobs, events, testimonials, prayers)

class PostCardExamples extends StatelessWidget {
  const PostCardExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Card Examples'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: AppSpacings.paddingMd,
        children: [
          // Example 1: Job Posting
          _buildSectionHeader('Job Posting Example'),
          PostCard.fromModel(
            post: _createJobPostExample(),
            onLike: () => _showSnackbar('Liked job posting'),
            onComment: () => _showSnackbar('Opening comments'),
            onShare: () => _showSnackbar('Sharing job posting'),
            onMenuTap: () => _showSnackbar('Opening job menu'),
          ),

          const SizedBox(height: AppSpacings.xl),

          // Example 2: Testimony
          _buildSectionHeader('Testimony Example'),
          PostCard.fromModel(
            post: _createTestimonyExample(),
            onLike: () => _showSnackbar('Liked testimony'),
            onComment: () => _showSnackbar('Opening comments'),
            onShare: () => _showSnackbar('Sharing testimony'),
          ),

          const SizedBox(height: AppSpacings.xl),

          // Example 3: Event Announcement
          _buildSectionHeader('Event Example'),
          PostCard.fromModel(
            post: _createEventExample(),
            onLike: () => _showSnackbar('Liked event'),
            onComment: () => _showSnackbar('Opening comments'),
            onShare: () => _showSnackbar('Sharing event'),
          ),

          const SizedBox(height: AppSpacings.xl),

          // Example 4: Prayer Request
          _buildSectionHeader('Prayer Request Example'),
          PostCard.fromModel(
            post: _createPrayerExample(),
            onLike: () => _showSnackbar('Liked prayer request'),
            onComment: () => _showSnackbar('Opening comments'),
            onPrayer: () => _showSnackbar('Added to prayer list'),
          ),

          const SizedBox(height: AppSpacings.xl),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacings.md),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
        ),
      ),
    );
  }

  PostModel _createJobPostExample() {
    return PostModel(
      id: 'job_example_1',
      content: '''🔍 We're looking for a skilled Computer Operator to join our team!

📍 Position: Computer Operator
🏢 Location: Central SDA Church Office
⏰ Type: Full-time

📋 Responsibilities:
• Manage data entry and system monitoring
• Handle basic office tasks and administration
• Support IT operations and troubleshooting
• Maintain church database records

✅ Requirements:
• 2+ years experience in computer operations
• Proficient in MS Office Suite
• Strong attention to detail
• Excellent communication skills
• SDA church member preferred

💰 Competitive salary package + benefits

Interested candidates, please send your resume to hr@centralsda.org or contact Elder Johnson directly.

#JobOpening #AdventistJobs #ComputerOperator #ChurchFamily''',
      type: PostType.job,
      user: UserModel(
        id: 'hr_manager',
        email: 'hr@centralsda.org',
        firstName: 'Sarah',
        lastName: 'Johnson',
        username: 'sarah_johnson',
        role: UserRole.leader,
        churchName: 'Central SDA Church',
        profileImage: 'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
      ),
      images: ['https://images.unsplash.com/photo-1560472354-b33ff0c44a43?w=600&h=400&fit=crop'],
      likesCount: 42,
      commentsCount: 8,
      sharesCount: 15,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      metadata: {
        'jobType': 'full-time',
        'location': 'Central SDA Church Office',
        'department': 'Administration',
        'salary': 'Competitive',
        'contactEmail': 'hr@centralsda.org'
      },
    );
  }

  PostModel _createTestimonyExample() {
    return PostModel(
      id: 'testimony_example_1',
      content: '''🙏 Grateful Heart Update 💕

I just wanted to share how God has been working in my life these past few months. After losing my job last year, I was really struggling with doubt and worry about the future.

But this community... YOU all... have been such a blessing. From the prayer support to the practical help with groceries and job referrals, I've experienced God's love through each of you.

Today I'm excited to share that I start my new position as a medical assistant at Valley Health Center next Monday! God's timing is always perfect, even when we can't see it.

Thank you for being the hands and feet of Jesus. I'm forever grateful for this church family. 💕

"And we know that in all things God works for the good of those who love him, who have been called according to his purpose." - Romans 8:28

#Grateful #GodsFaithfulness #ChurchFamily #Testimony''',
      type: PostType.testimony,
      user: UserModel(
        id: 'member_dianne',
        email: 'dianne.russell@email.com',
        firstName: 'Dianne',
        lastName: 'Russell',
        username: 'dianne_russell',
        role: UserRole.member,
        churchName: 'Central SDA Church',
        profileImage: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150&h=150&fit=crop&crop=face',
      ),
      likesCount: 89,
      commentsCount: 31,
      sharesCount: 4,
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
    );
  }

  PostModel _createEventExample() {
    return PostModel(
      id: 'event_example_1',
      content: '''🎵 Community Concert: "Songs of Hope" 🎼

Our church choir, along with special guest musicians, will be presenting an evening of inspirational music this Sabbath!

📅 When: Sabbath, March 9th at 6:00 PM
📍 Where: Central SDA Church Sanctuary
🎫 Admission: Free (love offering accepted)

Featured Performances:
• "How Great Thou Art" - Combined Choir
• "Amazing Grace" - Julia Martinez (solo)
• "Blessed Assurance" - Youth Ensemble
• "10,000 Reasons" - Contemporary Worship Team

Come and be blessed by an evening of worship through music. Invite your friends and family - all are welcome!

Light refreshments will be served in the fellowship hall following the concert.

#CommunityChoir #SongsOfHope #SabbathEvening #WorshipThroughMusic''',
      type: PostType.event,
      user: UserModel(
        id: 'music_director',
        email: 'music@centralsda.org',
        firstName: 'Emma',
        lastName: 'Williams',
        username: 'emma_music',
        role: UserRole.volunteer,
        churchName: 'Central SDA Church',
        profileImage: 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=150&h=150&fit=crop&crop=face',
      ),
      images: ['https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=600&h=400&fit=crop'],
      likesCount: 67,
      commentsCount: 18,
      sharesCount: 12,
      createdAt: DateTime.now().subtract(const Duration(hours: 16)),
      metadata: {
        'eventDate': '2024-03-09',
        'eventTime': '18:00',
        'venue': 'Central SDA Church Sanctuary',
        'admission': 'Free'
      },
    );
  }

  PostModel _createPrayerExample() {
    return PostModel(
      id: 'prayer_example_1',
      content: '''🙏 Prayer Request for the Thompson Family

Dear church family, I'm reaching out to ask for your prayers for our beloved Thompson family during this difficult time.

Mr. David Thompson, a longtime member of our congregation, was recently diagnosed with cancer and will be starting treatment next week. The family is facing this challenge with faith, but they could really use our support and prayers.

Please pray for:
• Successful treatment and healing for David
• Strength and peace for Linda and the children
• Wisdom for the medical team
• God's provision for their needs during this time

If you'd like to help practically, Elder Martinez is coordinating meal deliveries and other support. Please reach out to him directly.

"The prayer of a righteous person is powerful and effective." - James 5:16

Let's surround this precious family with our love and prayers.

#PrayerRequest #ThompsonFamily #ChurchFamily #Faith''',
      type: PostType.prayer,
      user: UserModel(
        id: 'prayer_coordinator',
        email: 'prayer@centralsda.org',
        firstName: 'Grace',
        lastName: 'Martinez',
        username: 'grace_prayer',
        role: UserRole.leader,
        churchName: 'Central SDA Church',
        profileImage: 'https://images.unsplash.com/photo-1489424731084-a5d8b219a5bb?w=150&h=150&fit=crop&crop=face',
      ),
      likesCount: 156,
      commentsCount: 43,
      sharesCount: 2,
      createdAt: DateTime.now().subtract(const Duration(hours: 20)),
      isPinned: true,
    );
  }

  void _showSnackbar(String message) {
    Get.snackbar(
      'Action',
      message,
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
      backgroundColor: AppColors.primary.withOpacity(0.1),
      colorText: AppColors.primary,
    );
  }
}