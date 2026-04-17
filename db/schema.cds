namespace com.hr.employeemgmt;

using { cuid, managed } from '@sap/cds/common';

type Status : String(20) enum {
    Active = 'Active';
    Inactive = 'Inactive';
    OnLeave = 'On Leave';
}

type LeaveStatus : String(20) enum {
    Pending = 'Pending';
    Approved = 'Approved';
    Rejected = 'Rejected';
}

type LeaveType : String(50) enum {
    Sick = 'Sick';
    Casual = 'Casual';
    Annual = 'Annual';
}

type AttendanceStatus : String(20) enum {
    Present = 'Present';
    Absent = 'Absent';
    HalfDay = 'Half-Day';
}

entity Departments : cuid, managed {
    name        : String(100) not null;
    location    : String(100);
    employees   : Association to many Employees on employees.department = $self;
}

entity Employees : cuid, managed {
    firstName   : String(50)  not null;
    lastName    : String(50)  not null;
    email       : String(100) not null;
    phone       : String(20);
    role        : String(100);
    salary      : Decimal(10,2);
    joiningDate : Date;
    status      : Status default 'Active';
    department  : Association to Departments;
    leaves      : Composition of many LeaveRequests on leaves.employee = $self;
    attendance  : Composition of many Attendance on attendance.employee = $self;
}

entity LeaveRequests : cuid, managed {
    employee    : Association to Employees not null;
    leaveType   : LeaveType;
    startDate   : Date not null;
    endDate     : Date not null;
    reason      : String(500);
    status      : LeaveStatus default 'Pending';
    approvedBy  : String(100);
}

entity Attendance : cuid, managed {
    employee    : Association to Employees not null;
    date        : Date not null;
    checkIn     : Time;
    checkOut    : Time;
    status      : AttendanceStatus default 'Present';
}

