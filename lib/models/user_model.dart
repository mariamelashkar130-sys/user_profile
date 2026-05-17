class UserModel {
  final String name;
  final String username;
  final String title;
  final String bio;
  final String avatarInitials;
  final int followers;
  final int following;
  final int projects;
  final int likes;
  final String location;
  final String website;

  const UserModel({
    required this.name,
    required this.username,
    required this.title,
    required this.bio,
    required this.avatarInitials,
    required this.followers,
    required this.following,
    required this.projects,
    required this.likes,
    required this.location,
    required this.website,
  });

  static const UserModel mock = UserModel(
    name: 'Ahmed El-Sayed',
    username: '@ahmed.design',
    title: 'Senior UI/UX Designer',
    bio: 'Crafting beautiful digital experiences. Passionate about clean design, motion, and building products that matter.',
    avatarInitials: 'AE',
    followers: 12400,
    following: 348,
    projects: 94,
    likes: 5200,
    location: 'Cairo, Egypt',
    website: 'ahmed.design',
  );
}
