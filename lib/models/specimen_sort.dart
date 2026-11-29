enum SpecimenSort {
  newest('Newest first'),
  oldest('Oldest first'),
  nameAscending('Name A–Z'),
  nameDescending('Name Z–A');

  const SpecimenSort(this.label);

  final String label;
}
