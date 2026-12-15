Account a = new Account(Name='Prairie Parts Distribution (DEMO)');
insert a;
List<Contact> cs = new List<Contact>();
for (Integer i=0;i<20;i++){ cs.add(new Contact(AccountId=a.Id, FirstName='Demo', LastName='Duplicate'+i, Email='dup'+i+'@prairieparts.example')); cs.add(new Contact(AccountId=a.Id, FirstName='Demo', LastName='Duplicate'+i, Email='dup'+i+'@prairieparts.example')); }
insert cs;
List<Opportunity> os = new List<Opportunity>();
for (Integer i=0;i<15;i++){ os.add(new Opportunity(AccountId=a.Id, Name='DEMO stale opp '+i, StageName='Qualification', CloseDate=Date.today().addDays(-90-i), Amount=5000+i*100)); }
insert os;
List<Case> ks = new List<Case>();
for (Integer i=0;i<8;i++){ ks.add(new Case(AccountId=a.Id, Subject='DEMO aging unassigned case '+i, Status='New', Origin='Phone')); }
insert ks;
System.debug('SEEDED');
