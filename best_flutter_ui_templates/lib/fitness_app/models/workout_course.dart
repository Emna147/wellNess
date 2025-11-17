class WorkoutCourse {
  final String id;
  final String title;
  final String description;
  final String duration;
  final String distance;
  final String thumbnailUrl;
  final String? videoUrl;
  final String difficulty;

  WorkoutCourse({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.distance,
    required this.thumbnailUrl,
    this.videoUrl,
    required this.difficulty,
  });

  static List<WorkoutCourse> popularCourses = [
    WorkoutCourse(
      id: '1',
      title: '35-minute 3km\nfat-burning run',
      description: 'Novices can easily break t...',
      duration: '35 min',
      distance: '3 km',
      thumbnailUrl: 'https://img.youtube.com/vi/gC_L9qAHVJ8/maxresdefault.jpg',
      videoUrl: 'https://www.youtube.com/watch?v=gC_L9qAHVJ8',
      difficulty: 'Beginner',
    ),
    WorkoutCourse(
      id: '2',
      title: '35 minutes 3.5km fat\nburning run',
      description: 'Efficiently burn excess fat',
      duration: '35 min',
      distance: '3.5 km',
      thumbnailUrl: 'https://img.youtube.com/vi/8RbqTEzj5fM/maxresdefault.jpg',
      videoUrl: 'https://www.youtube.com/watch?v=8RbqTEzj5fM',
      difficulty: 'Intermediate',
    ),
    WorkoutCourse(
      id: '3',
      title: '35 minutes 4km fat\nburning run',
      description: 'Twice a week to stabilize f...',
      duration: '35 min',
      distance: '4 km',
      thumbnailUrl: 'https://img.youtube.com/vi/CBfy0CRb4jg/maxresdefault.jpg',
      videoUrl: 'https://www.youtube.com/watch?v=CBfy0CRb4jg',
      difficulty: 'Advanced',
    ),
    WorkoutCourse(
      id: '4',
      title: '30 minutes cardio\nworkout',
      description: 'Build endurance and strength',
      duration: '30 min',
      distance: '2.5 km',
      thumbnailUrl: 'https://img.youtube.com/vi/ml6cT4AZdqI/maxresdefault.jpg',
      videoUrl: 'https://www.youtube.com/watch?v=ml6cT4AZdqI',
      difficulty: 'Intermediate',
    ),
    WorkoutCourse(
      id: '5',
      title: '40 minutes intensive\ntraining',
      description: 'High intensity interval training',
      duration: '40 min',
      distance: '5 km',
      thumbnailUrl: 'https://img.youtube.com/vi/87Qe7yWM0Go/maxresdefault.jpg',
      videoUrl: 'https://www.youtube.com/watch?v=87Qe7yWM0Go',
      difficulty: 'Advanced',
    ),
    WorkoutCourse(
      id: '6',
      title: '25 minutes beginner\njog',
      description: 'Perfect for getting started',
      duration: '25 min',
      distance: '2 km',
      thumbnailUrl: 'https://img.youtube.com/vi/EHhSINT1NaI/maxresdefault.jpg',
      videoUrl: 'https://www.youtube.com/watch?v=EHhSINT1NaI',
      difficulty: 'Beginner',
    ),
  ];
}
