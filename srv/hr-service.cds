using com.hr.employeemgmt as db from '../db/schema';

service HRService @(path: '/hr') {

    // Departments - Admin only can manage, others view
    entity Departments as projection on db.Departments;
    annotate Departments with @(restrict: [
        { grant: ['READ'], to: 'Viewer' },
        { grant: ['*'], to: 'Admin' }
    ]);

    // Employees - Sensitive info restricted
    entity Employees as projection on db.Employees;
    annotate Employees with @(restrict: [
        { grant: ['READ'], to: 'Viewer' },
        { grant: ['*'], to: 'Admin' }
    ]);

    // Leave Requests - Employees can view their own (simplified as all view for now), Admin manages
    entity LeaveRequests as projection on db.LeaveRequests actions {
        @sap.applicable: status = 'Pending'
        action approve(decision: String) returns LeaveRequests;
        
        @sap.applicable: status = 'Pending'
        action reject(reason: String)   returns LeaveRequests;
    };
    annotate LeaveRequests with @(restrict: [
        { grant: ['READ'], to: 'Viewer' },
        { grant: ['*'], to: 'Admin' }
    ]);

    // Attendance
    entity Attendance as projection on db.Attendance;
    annotate Attendance with @(restrict: [
        { grant: ['READ'], to: 'Viewer' },
        { grant: ['*'], to: 'Admin' }
    ]);
}

