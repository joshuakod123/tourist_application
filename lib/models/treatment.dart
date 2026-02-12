class Treatment {
  final String id;
  final String title;
  final String description; // 간단 설명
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

// 테스트용 더미 데이터
final List<Treatment> dummyTreatments = [
  Treatment(
    id: '1',
    title: '울쎄라 300샷',
    description: '수술 없이 만드는 V라인 리프팅',
    price: 1200000,
    imageUrl: 'https://images.unsplash.com/photo-1616394584738-fc6e612e71b9?w=800',
    model3dUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb', // 테스트용 모델
  ),
  Treatment(
    id: '2',
    title: '리쥬란 힐러',
    description: '피부 속부터 채워주는 재생 힐러',
    price: 350000,
    imageUrl: 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?w=800',
  ),
  Treatment(
    id: '3',
    title: '인모드 리프팅',
    description: '불필요한 지방 제거와 탄력을 동시에',
    price: 150000,
    imageUrl: 'https://images.unsplash.com/photo-1512290923902-8a9f81dc236c?w=800',
  ),
];