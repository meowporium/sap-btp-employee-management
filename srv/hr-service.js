const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
    const { Employees, LeaveRequests } = this.entities;

    // ── Validation: Employees ────────────────────────────────────────────────
    this.before('CREATE', Employees, async (req) => {
        const { email } = req.data;
        // Check duplicate email
        const existing = await SELECT.one.from(Employees).where({ email });
        if (existing) {
            return req.error(409, `An employee with email "${email}" already exists.`);
        }
    });

    // ── Validation: LeaveRequests ───────────────────────────────────────────
    this.before('CREATE', LeaveRequests, async (req) => {
        const { startDate, endDate } = req.data;
        if (new Date(startDate) > new Date(endDate)) {
            return req.error(400, 'Leave start date cannot be after end date.');
        }
    });

    // ── Bound Action: Approve Leave ──────────────────────────────────────────
    this.on('approve', LeaveRequests, async (req) => {
        const { decision } = req.data;
        const leaveId = req.params[0].ID;

        const leave = await SELECT.one.from(LeaveRequests).where({ ID: leaveId });
        if (!leave) return req.error(404, 'Leave request not found.');
        if (leave.status !== 'Pending') return req.error(400, 'Only pending leaves can be approved.');

        await UPDATE(LeaveRequests)
            .set({ status: 'Approved', approvedBy: decision || 'Manager' })
            .where({ ID: leaveId });

        return await SELECT.one.from(LeaveRequests).where({ ID: leaveId });
    });

    // ── Bound Action: Reject Leave ───────────────────────────────────────────
    this.on('reject', LeaveRequests, async (req) => {
        const { reason } = req.data;
        const leaveId = req.params[0].ID;

        const leave = await SELECT.one.from(LeaveRequests).where({ ID: leaveId });
        if (!leave) return req.error(404, 'Leave request not found.');
        if (leave.status !== 'Pending') return req.error(400, 'Only pending leaves can be rejected.');

        await UPDATE(LeaveRequests)
            .set({ status: 'Rejected', approvedBy: reason || 'Rejected by Manager' })
            .where({ ID: leaveId });

        return await SELECT.one.from(LeaveRequests).where({ ID: leaveId });
    });

    // ── After READ Employees: Role-based masking ────────────────────────────
    this.after('READ', Employees, (each, req) => {
        // If user is not Admin, hide/mask the salary
        if (!req.user.is('Admin')) {
            each.salary = null; 
        }
    });
});

