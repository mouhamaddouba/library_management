int findCommonCharacters(String str, String str2) {
  Set<String> uniqueList = {};
  for (int i = 0; i < str.length; i++) {
    if (str2.contains(str[i])) {
      uniqueList.add(str[i]);
    }
  }

  return uniqueList.length;
}
