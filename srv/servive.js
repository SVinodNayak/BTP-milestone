const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
  const { SalesOrderApproval } = this.entities;

this.on('approveSalesOrder',SalesOrderApproval, async (req) =>{
    const { ID } =req.params[0];
    if (!req.user.is('Manager') && netValue < 100000) {
      req.reject(403, 'Only managers can accept orders');
    }
     const SalesOrderApproval = await SELECT.one.from(SalesOrderApproval).where({ ID });
    if (!order) {
      req.reject(404, 'Order not found');
    }

    if (order.status === 'Approved') {
      req.reject(400, 'Order is already accepted');
    }
})

 this.on('rejectSalesOrder', SalesOrderApproval, async (req) => {
    const { ID } = req.params[0];
    if (!req.user.is('Manager') && netValue < 100000) {
      req.reject(403, 'Only managers can reject orders');
    }
    const SalesOrderApproval = await SELECT.one.from(SalesOrderApproval).where({ ID });
    
    if (!order) {
      req.reject(404, 'Order not found');
    }

    if (order.status === 'REJECTED') {
      req.reject(400, 'Order is already rejected');
    }
})

})    