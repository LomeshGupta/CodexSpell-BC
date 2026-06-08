table 81001 "Codexspell Users"
{
    Caption = 'Codexspell Users';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "User Name"; Code[50])
        {
            Caption = 'User Name';
            DataClassification = ToBeClassified;
        }
        field(3; "Full Name"; Text[100])
        {
            Caption = 'Full Name';
            DataClassification = ToBeClassified;
        }
        field(4; Phone; Code[20])
        {
            Caption = 'Phone';
            DataClassification = ToBeClassified;
        }
        field(5; Email; Text[100])
        {
            Caption = 'Email';
            DataClassification = ToBeClassified;
        }
        field(6; Password; Text[100])
        {
            Caption = 'Password';
            DataClassification = ToBeClassified;
        }
        field(7; "Default location"; Code[50])
        {
            Caption = 'Default location';
            DataClassification = ToBeClassified;
            TableRelation = Location;
        }
        field(8; Status; Option)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            OptionMembers = "","Active","Inactive";
        }
        field(9; "Purchase Order Access"; Option)
        {
            Caption = 'Purchase Order Access';
            DataClassification = ToBeClassified;
            OptionMembers = "","Receive Only","Receive&Invoice",View,Create,Edit,Admin;
        }

    }
    keys
    {
        key(PK; "User Name")
        {
            Clustered = true;
        }
    }
}
