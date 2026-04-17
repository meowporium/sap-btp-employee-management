using HRService from './hr-service';

annotate HRService.Employees with @(
    UI.LineItem: [
        { Value: firstName, Label: '{i18n>FirstName}' },
        { Value: lastName, Label: '{i18n>LastName}' },
        { Value: email, Label: '{i18n>Email}' },
        { Value: role, Label: '{i18n>Role}' },
        { Value: status, Criticality: #Positive },
        { Value: department.name, Label: '{i18n>Department}' }
    ],
    UI.HeaderInfo: {
        TypeName: 'Employee',
        TypeNamePlural: 'Employees',
        Title: { Value: lastName },
        Description: { Value: firstName }
    },
    UI.SelectionFields: [ lastName, department_ID, status ],
    UI.Facets: [
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'General Information',
            Target: '@UI.FieldGroup#General'
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Employment Details',
            Target: '@UI.FieldGroup#Employment'
        },
        {
            $Type: 'UI.ReferenceFacet',
            Label: 'Leave History',
            Target: 'leaves/@UI.LineItem'
        }
    ],
    UI.FieldGroup #General: {
        Data: [
            { Value: firstName },
            { Value: lastName },
            { Value: email },
            { Value: phone }
        ]
    },
    UI.FieldGroup #Employment: {
        Data: [
            { Value: role },
            { Value: salary },
            { Value: joiningDate },
            { Value: status },
            { Value: department_ID }
        ]
    }
);

annotate HRService.LeaveRequests with @(
    UI.LineItem: [
        { Value: leaveType },
        { Value: startDate },
        { Value: endDate },
        { Value: status, Criticality: #Critical },
        {
            $Type: 'UI.DataFieldForAction',
            Label: 'Approve',
            Action: 'HRService.EntityContainer/LeaveRequests_approve'
        },
        {
            $Type: 'UI.DataFieldForAction',
            Label: 'Reject',
            Action: 'HRService.EntityContainer/LeaveRequests_reject'
        }
    ],
     UI.HeaderInfo: {
        TypeName: 'Leave Request',
        TypeNamePlural: 'Leave Requests',
        Title: { Value: leaveType }
    }
);

// Department value help
annotate HRService.Employees with {
    department @Common.ValueList: {
        CollectionPath: 'Departments',
        Label: 'Departments',
        Parameters: [
            { $Type: 'Common.ValueListParameterInOut', LocalDataProperty: department_ID, ValueListProperty: 'ID' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'name' },
            { $Type: 'Common.ValueListParameterDisplayOnly', ValueListProperty: 'location' }
        ]
    };
}
