using AdopterService as service from '../../srv/service';

annotate service.adopterInput with {
    Adopting @Common.Label: 'You are adopting';
    name @Common.Label: 'Name';
    address @Common.Label: 'Address';
    phone @Common.Label: 'Phone';
    email @Common.Label: 'Email';
    update @Common.Label: 'Update';
    applicationSummary @Common.Label: 'Summary'
};
annotate service.Animals with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'name',
                Value : name,
            },
            {
                $Type : 'UI.DataField',
                Label : 'species_code',
                Value : species_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'breed',
                Value : breed,
            },
            {
                $Type : 'UI.DataField',
                Label : 'age',
                Value : age,
            },
            {
                $Type : 'UI.DataField',
                Label : 'healthStatus_code',
                Value : healthStatus_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'adoptionStatus_code',
                Value : adoptionStatus_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'displayName',
                Value : displayName,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>Details}',
            ID : 'i18nDetails',
            Target : '@UI.FieldGroup#i18nDetails',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : '{i18n>AdopterDetails}',
            ID : 'i18nAdopterDetails',
            Target : '@UI.FieldGroup#i18nAdopterDetails',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : displayName,
            Label : '{i18n>Name}',
        },
        {
            $Type : 'UI.DataField',
            Value : healthStatus.name,
            Label : '{i18n>HealthStatus}',
            Criticality : healthStatus.criticality,
            CriticalityRepresentation : #WithIcon,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Breed}',
            Value : breed,
        },
        {
            $Type : 'UI.DataField',
            Label : '{i18n>Age}',
            Value : age,
        },
        {
            $Type : 'UI.DataField',
            Value : adoptionStatus.name,
            Label : '{i18n>AdoptionStatus}',
        },
        {
            $Type : 'UI.DataFieldForAction',
            Action : 'AdopterService.Adopt',
            Label : 'Adopt',
            Inline : true,
            Criticality : #Positive,
            @UI.Hidden : {$edmJson: {$Ne: [
                {$Path: 'adoptionStatus_code'},
                'A'
            ]}}
        },
    ],
    UI.SelectionFields : [
        adoptionStatus_code,
        healthStatus_code,
        species_code,
    ],
    UI.HeaderInfo : {
        Title : {
            $Type : 'UI.DataField',
            Value : displayName,
        },
        TypeName : '',
        TypeNamePlural : '',
        Description : {
            $Type : 'UI.DataField',
            Value : breed,
        },
    },
    UI.FieldGroup #i18nDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : healthStatus.name,
                Label : '{i18n>HealthStatus}',
                Criticality : healthStatus.criticality,
                CriticalityRepresentation : #WithIcon,
            },
            {
                $Type : 'UI.DataField',
                Value : age,
                Label : '{i18n>Age}',
            },
            {
                $Type : 'UI.DataField',
                Value : adoptionStatus.name,
                Label : '{i18n>AdoptionStatus}',
            },
            {
                $Type : 'UI.DataField',
                Value : species.name,
                Label : '{i18n>Species}',
            },
        ],
    },
    UI.FieldGroup #i18nAdopterDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : adopter.name,
                Label : '{i18n>Name}',
            },
            {
                $Type : 'UI.DataField',
                Value : adopter.address,
                Label : '{i18n>Address}',
            },
            {
                $Type : 'UI.DataField',
                Value : adopter.email,
                Label : '{i18n>Email}',
            },
            {
                $Type : 'UI.DataField',
                Value : adopter.phone,
                Label : '{i18n>Phone}',
            },
            {
                $Type : 'UI.DataFieldForAction',
                Action : 'AdopterService.Update',
                Label : 'Update',
            },
            {
                $Type : 'UI.DataField',
                Value : displayName,
                Label : '{i18n>Adopting}',
            },
        ],
    },
);

annotate service.Animals with {
    adoptionStatus @(
        Common.Label : '{i18n>AdoptionStatus}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'AdoptionStatuses',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : adoptionStatus_code,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Animals with {
    healthStatus @(
        Common.Label : '{i18n>HealthStatus}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'HealthStatus',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : healthStatus_code,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

annotate service.Animals with {
    species @(
        Common.Label : '{i18n>Species}',
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'Species',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : species_code,
                    ValueListProperty : 'name',
                },
            ],
        },
        Common.ValueListWithFixedValues : true,
    )
};

