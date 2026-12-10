@isTest
public with sharing class FullmaktServiceTest {
    @IsTest
    static void testGetFullmaktsgiver() {
        ApiMock.setTestMock(FullmaktService.services.GET_FULLMAKTSGIVER.name(), 200, 'OK');
        String identNr = '123456790';

        Test.startTest();
        HttpResponse resp = FullmaktService.getFullmaktsgiver(identNr);
        Test.stopTest();

        Assert.areEqual(resp.getStatusCode(), 200);
    }

    @IsTest
    static void testGetFullmaktsgiverHistorikk() {
        ApiMock.setTestMock(FullmaktService.services.GET_FULLMAKTSGIVER_HISTORIKK.name(), 200, 'OK');
        String identNr = '123456790';

        Test.startTest();
        HttpResponse resp = FullmaktService.getFullmaktsgiverHistorikk(identNr);
        Test.stopTest();

        Assert.areEqual(resp.getStatusCode(), 200);
    }

    @IsTest
    static void testGetAllFullmakter() {
        ApiMock.setTestMock(FullmaktService.services.GET_ALL_FULLMAKTSGIVER.name(), 200, 'OK');
        String identNr = '123456790';

        Test.startTest();
        HttpResponse resp = FullmaktService.getAllFullmakter(identNr);
        Test.stopTest();

        Assert.areEqual(resp.getStatusCode(), 200);
    }

    @IsTest
    static void shouldReturnSuccessfulResponse_WhenVergemaalLookupSucceeds() {
        ApiMock.setTestMock(FullmaktService.services.GET_VERGEMAAL.name(), 200, 'OK');
        String identNr = '123456790';
        Profile minimumAccessProfile = [
            SELECT Id
            FROM Profile
            WHERE Name = 'Minimum Access - Salesforce'
            LIMIT 1
        ];
        String uniqueSuffix = String.valueOf(DateTime.now().getTime()) + String.valueOf(Crypto.getRandomInteger());
        String username = 'fullmakt-' + uniqueSuffix + '@example.invalid';
        User minimumAccessUser = new User(
            Alias = 'fullmkt',
            Email = username,
            EmailEncodingKey = 'UTF-8',
            LastName = 'Fullmakt Test',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            ProfileId = minimumAccessProfile.Id,
            TimeZoneSidKey = 'Europe/Oslo',
            Username = username
        );
        insert minimumAccessUser;

        System.runAs(minimumAccessUser) {
            System.Test.startTest();
            HttpResponse resp = FullmaktService.getVergemaal(identNr);
            System.Test.stopTest();

            System.Assert.areEqual(200, resp.getStatusCode());
        }
    }
}
