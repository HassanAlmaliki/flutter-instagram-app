
import '../models/post_model.dart';
import '../models/stories_model.dart';

final List<StoryModel> stories = [
  StoryModel(
    profilePic: 'assets/images/p1.jpg',
    userName: '1k._73',
    isVerified: false,
  ),
  StoryModel(
    profilePic: 'assets/images/p1.jpg',
    userName: 'james',
    isVerified: false,
  ),
  StoryModel(
    profilePic: 'assets/images/p1.jpg',
    userName: '0_x2m',
    isVerified: true,
  ),
  StoryModel(
    profilePic: 'assets/images/p1.jpg',
    userName: '0_x3r',
    isVerified: true,
  ),
];

final List<PostModel> posts = [
  PostModel(
    userName: '0_x1k',
    profilePic: 'assets/images/profile.jpg',
    likes: 230,
    comments: 40,
    postUrl: 'assets/images/post1.jpg',
    postDesc: 'Gaza!',
    uploadedOn: '12 minutes',
    isVerified: true,
  ),
  PostModel(
    userName: '1k._73',
    profilePic: 'assets/images/p1.jpg',
    likes: 30,
    comments: 10,
    postUrl: 'assets/images/post2.jpg',
    postDesc: 'Awesomeness!',
    uploadedOn: '27 minutes',
    isVerified: false,
  ),
  PostModel(
    userName: '0_x2m',
    profilePic: 'assets/images/p3.jpg',
    likes: 230,
    comments: 40,
    postUrl: 'assets/images/post3.jpg',
    postDesc: 'No Comments!!',
    uploadedOn: '45 minutes',
    isVerified: true,
  ),
  PostModel(
    userName: '0_x3r',
    profilePic: 'assets/images/p1.jpg',
    likes: 23000,
    comments: 400,
    postUrl: 'assets/images/post5.jpg',
    postDesc: '#TeamSeas',
    uploadedOn: '2 minutes',
    isVerified: true,
  ),
];
