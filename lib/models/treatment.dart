class Treatment {
  final String id;
  final String title;
  final String description; // 간단 설명 (ex: 처진 살 리프팅)
  final int price; // 원화 기준
  final String imageUrl; // 썸네일
  final String? model3dUrl; // 3D 모델 파일 경로 (.glb)

  Treatment({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    this.model3dUrl,
  });
}

// 더미 데이터 (Supabase 연동 전 테스트용)
final List<Treatment> dummyTreatments = [
  Treatment(
    id: '1',
    title: 'Ulthera 300 Shots',
    description: 'Deep tissue lifting without surgery',
    price: 1200000,
    imageUrl: 'https://placehold.co/600x400/png',
    model3dUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb', // 테스트용 우주인 모델 (실제론 두개골 모델 넣기)
  ),
  Treatment(
    id: '2',
    title: 'Rejuran Healer',
    description: 'Skin booster for regeneration',
    price: 350000,
    imageUrl: 'https://placehold.co/600x400/png',
  ),
];