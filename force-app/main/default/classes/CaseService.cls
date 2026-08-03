public without sharing class CaseService {
 
   public static List<Case> getCases() {
        return [SELECT CaseNumber, Subject FROM Case];
    }
}