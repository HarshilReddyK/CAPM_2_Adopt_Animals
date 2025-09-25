using {sap.capire.animal as my} from '../db/Schema';

service AdopterService {

    type adopterInput : {
        Adopting           : String @Core.Immutable;
        name               : String @mandatory;
        email              : String @assert.format: '^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$' @mandatory;
        phone              : String @assert.format: '^\d{10}$' @mandatory;
        address            : String @mandatory;
        applicationSummary : String(50);
        update             : Boolean;
    };

    entity Animals as projection on my.Animals
    actions{

        @cds.odata.bindingparameter.name : '_currentRow'
        @Common.SideEffects : { TargetEntities : [_currentRow] }
        action Adopt(
            @UI.ParameterDefaultValue : _currentRow.displayName
            Adopting : adopterInput:Adopting,
            name : adopterInput:name,
            phone : adopterInput:phone,
            email : adopterInput:email,
            @UI.MultiLineText:true
            address : adopterInput:address,
            @UI.MultiLineText:true
            applicationSummary : adopterInput:applicationSummary
        );

        @cds.odata.bindingparameter.name : '_currentRow'
        @Common.SideEffects : { TargetEntities : [_currentRow] }
        action Update(
            @UI.ParameterDefaultValue : _currentRow.adopter.name
            name : adopterInput:name,
            @UI.MultiLineText
            @UI.ParameterDefaultValue : _currentRow.adopter.address
            address : adopterInput:address,
            @UI.ParameterDefaultValue : _currentRow.adopter.phone
            phone : adopterInput:phone,
            @UI.ParameterDefaultValue : _currentRow.adopter.email
            email : adopterInput:email
        );
    };

    entity Adopter as projection on my.Adopters;

}

annotate AdopterService with @(requires : 'Adopter');

service AdminService {

    entity Animals              as projection on my.Animals;
}

annotate AdminService with @(requires: 'Admin');