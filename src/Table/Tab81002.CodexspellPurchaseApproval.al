table 81002 "Codexspell Purchase Approval"
{
    Caption = 'Codexspell Purchase Approval';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Line No"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "User Id"; Code[30])
        {
            Caption = 'User Id';
            TableRelation = "Codexspell Users";
            NotBlank = true;
        }
        field(3; Sequence; Integer)
        {
            Caption = 'Sequence';
            // AutoIncrement = true;
        }

    }
    keys
    {
        key(PK; "Line No")
        {
            Clustered = true;
        }
    }
    
}
