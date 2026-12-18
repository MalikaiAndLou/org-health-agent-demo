Group q = [SELECT Id, Name, DeveloperName FROM Group WHERE DeveloperName = 'Org_Health_Review' AND Type = 'Queue' LIMIT 1];
User me = [SELECT Id, Name FROM User WHERE Id = :UserInfo.getUserId()];
System.debug('Queue: ' + q.Name + ' / ' + q.Id);
System.debug('You: ' + me.Name + ' / ' + me.Id);
List<GroupMember> gm = [SELECT Id FROM GroupMember WHERE GroupId = :q.Id AND UserOrGroupId = :me.Id];
if (gm.isEmpty()) {
    insert new GroupMember(GroupId = q.Id, UserOrGroupId = me.Id);
    System.debug('RESULT: membership ADDED - you are now a member of this queue.');
} else {
    System.debug('RESULT: you are ALREADY a member of this queue - nothing changed.');
}
