sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"home/test/integration/pages/SalesOrderApprovalList",
	"home/test/integration/pages/SalesOrderApprovalObjectPage"
], function (JourneyRunner, SalesOrderApprovalList, SalesOrderApprovalObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('home') + '/test/flp.html#app-preview',
        pages: {
			onTheSalesOrderApprovalList: SalesOrderApprovalList,
			onTheSalesOrderApprovalObjectPage: SalesOrderApprovalObjectPage
        },
        async: true
    });

    return runner;
});

