table 81000 "Codexspell Setup"
{
    Caption = 'Codexspell Setup';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PK"; Code[30])
        {

            DataClassification = ToBeClassified;
            // NotBlank = true;
            // TableRelation = "Codexspell Users";
        }

        field(2; "Approval Status"; Option)
        {
            Caption = 'Purchase Approval Status';
            DataClassification = ToBeClassified;
            OptionMembers = "",Active,Inactive;
        }
        field(3; "Start Date"; Date)
        {
            Caption = 'Start Date';
            DataClassification = ToBeClassified;
        }
        field(4; "End Date"; Date)
        {
            Caption = 'End Date';
            DataClassification = ToBeClassified;
        }
        field(5; "Purchase Order Type"; Option)
        {
            Caption = 'Purchase Order Type';
            DataClassification = ToBeClassified;
            OptionMembers = "","Receive Only","Receive&Invoice";
        }
        field(6; "Enabled"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "PK")
        {
            Clustered = true;
        }
    }
}
