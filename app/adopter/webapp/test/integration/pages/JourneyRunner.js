sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ns/adopter/test/integration/pages/AnimalsList",
	"ns/adopter/test/integration/pages/AnimalsObjectPage"
], function (JourneyRunner, AnimalsList, AnimalsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ns/adopter') + '/test/flp.html#app-preview',
        pages: {
			onTheAnimalsList: AnimalsList,
			onTheAnimalsObjectPage: AnimalsObjectPage
        },
        async: true
    });

    return runner;
});

